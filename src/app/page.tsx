"use client";

import { useEffect, useMemo, useState } from "react";
import { Search, MapPin, ShoppingBag, Heart, Clock3, Star, ChevronRight, SlidersHorizontal, Menu, X, Plus, Minus, ArrowRight, Sparkles, Compass, PackageCheck } from "lucide-react";
import { categories, stores as visualSeedStores, type Store, type MenuItem } from "@/data/seed";
import { createSupabaseBrowserClient } from "@/lib/supabase/client";

type CartLine = { storeId: string; item: MenuItem; quantity: number };

const money = (n: number) => `NT$${n.toLocaleString("zh-TW")}`;

export default function Home() {
  const [activeCategory, setActiveCategory] = useState("全部");
  const [query, setQuery] = useState("");
  const [selectedStore, setSelectedStore] = useState<Store | null>(null);
  const [cart, setCart] = useState<CartLine[]>([]);
  const [cartReady, setCartReady] = useState(false);
  const [cartOpen, setCartOpen] = useState(false);
  const [liked, setLiked] = useState<string[]>([]);
  const [tab, setTab] = useState<"home" | "explore" | "orders">("home");
  const [notice, setNotice] = useState("");
  const [liveStores, setLiveStores] = useState<Store[]>([]);
  const [catalogLoading, setCatalogLoading] = useState(true);
  const [catalogError, setCatalogError] = useState("");

  useEffect(() => {
    let cancelled = false;

    async function loadCatalog() {
      try {
        const supabase = createSupabaseBrowserClient();
        const [storesResult, productsResult] = await Promise.all([
          supabase
            .from("stores")
            .select("id, slug, name, cuisine, description, story, address_label, cover_image_url, rating, review_count, delivery_fee, estimated_prep_minutes, opening_hours, is_open")
            .eq("is_published", true)
            .order("name"),
          supabase
            .from("products")
            .select("id, store_id, category, name, description, price, is_available, sort_order")
            .eq("is_available", true)
            .order("sort_order"),
        ]);

        if (storesResult.error) throw storesResult.error;
        if (productsResult.error) throw productsResult.error;

        const productRows = productsResult.data ?? [];
        const mapped = (storesResult.data ?? []).map((row): Store => {
          const visual = visualSeedStores.find(item => item.slug === row.slug);
          const hours = row.opening_hours && typeof row.opening_hours === "object"
            ? String((row.opening_hours as { display?: string }).display ?? "")
            : "";
          const prepMinutes = Number(row.estimated_prep_minutes ?? 25);
          const menu: MenuItem[] = productRows
            .filter(product => product.store_id === row.id)
            .map(product => ({
              id: product.id,
              name: product.name,
              description: product.description ?? "",
              price: Number(product.price),
              category: product.category ?? "人氣推薦",
              popular: product.sort_order <= 2,
            }));

          return {
            id: row.id,
            slug: row.slug,
            name: row.name,
            cuisine: row.cuisine,
            tagline: row.description ?? "",
            story: row.story ?? "",
            area: (row.address_label ?? "").replace("（虛構位置）", "").replace("（虛構）", ""),
            addressHint: row.address_label ?? "草屯鎮（虛構位置）",
            eta: `${prepMinutes}–${prepMinutes + 10} 分`,
            fee: Number(row.delivery_fee ?? 0),
            rating: Number(row.rating ?? 0),
            reviewCount: Number(row.review_count ?? 0),
            priceLevel: visual?.priceLevel ?? "$",
            hours,
            open: Boolean(row.is_open),
            accent: visual?.accent ?? "#718078",
            cover: row.cover_image_url ?? visual?.cover ?? "",
            logo: visual?.logo ?? row.name.slice(0, 1),
            featured: visual?.featured ?? false,
            menu,
          };
        });

        if (!cancelled) {
          setLiveStores(mapped);
          setCatalogError("");
        }
      } catch (error) {
        if (!cancelled) {
          setCatalogError(error instanceof Error ? error.message : "讀取餐廳資料時發生錯誤。");
        }
      } finally {
        if (!cancelled) setCatalogLoading(false);
      }
    }

    loadCatalog();
    return () => { cancelled = true; };
  }, []);

  const filtered = useMemo(() => liveStores.filter(s => {
    const matchCategory = activeCategory === "全部" || s.cuisine === activeCategory;
    const q = query.trim().toLowerCase();
    const matchQuery = !q || [s.name, s.cuisine, s.tagline, s.area, ...s.menu.map(m => m.name)].join(" ").toLowerCase().includes(q);
    return matchCategory && matchQuery;
  }), [liveStores, activeCategory, query]);

  useEffect(() => {
    try {
      const saved = JSON.parse(localStorage.getItem("pwd-cart") || "[]");
      if (Array.isArray(saved)) {
        const validLines = saved.filter((line): line is CartLine =>
          line && typeof line.storeId === "string" && line.item &&
          typeof line.item.id === "string" && Number.isInteger(line.quantity) && line.quantity > 0
        );
        const firstStoreId = validLines[0]?.storeId;
        setCart(firstStoreId ? validLines.filter(line => line.storeId === firstStoreId) : []);
      }
    } catch {
      localStorage.removeItem("pwd-cart");
    } finally {
      setCartReady(true);
    }
  }, []);

  useEffect(() => {
    if (cartReady) localStorage.setItem("pwd-cart", JSON.stringify(cart));
  }, [cart, cartReady]);

  const cartCount = cart.reduce((n, line) => n + line.quantity, 0);
  const subtotal = cart.reduce((n, line) => n + line.item.price * line.quantity, 0);
  const delivery = cart.length ? (liveStores.find(s => s.id === cart[0].storeId)?.fee ?? 0) : 0;

  function addItem(store: Store, item: MenuItem) {
    if (cart.length > 0 && cart[0].storeId !== store.id) {
      setNotice(`購物袋目前屬於「${liveStores.find(s => s.id === cart[0].storeId)?.name ?? "其他店家"}」。請先清空購物袋，才能加入不同店家的商品。`);
      window.setTimeout(() => setNotice(""), 3500);
      return;
    }
    setCart(old => {
      const found = old.find(line => line.storeId === store.id && line.item.id === item.id);
      return found ? old.map(line => line.storeId === store.id && line.item.id === item.id ? { ...line, quantity: line.quantity + 1 } : line) : [...old, { storeId: store.id, item, quantity: 1 }];
    });
    setNotice(`已加入購物袋：${item.name}`);
    window.setTimeout(() => setNotice(""), 2200);
  }

  function changeQty(storeId: string, itemId: string, delta: number) {
    setCart(old => old.map(line => line.storeId === storeId && line.item.id === itemId ? { ...line, quantity: line.quantity + delta } : line).filter(line => line.quantity > 0));
  }

  function checkout() {
    if (!cart.length) return;
    const order = { id: `PWD-${Date.now().toString().slice(-7)}`, createdAt: new Date().toLocaleString("zh-TW"), lines: cart, total: subtotal + delivery, status: "模擬訂單已成立" };
    const existing = JSON.parse(localStorage.getItem("pwd-orders") || "[]");
    localStorage.setItem("pwd-orders", JSON.stringify([order, ...existing]));
    setCart([]);
    localStorage.removeItem("pwd-cart");
    setCartOpen(false);
    setTab("orders");
    setNotice("虛擬訂單已成立！這不會產生真實付款或配送。");
    window.setTimeout(() => setNotice(""), 4000);
  }

  const featured = liveStores.filter(s => s.featured);

  return <main>
    <div className="announcement"><Sparkles size={14}/> 平行世界已在草屯開張 · 目前為虛擬體驗，不提供實際餐點配送</div>
    <header className="topbar">
      <a className="brand" href="#" onClick={() => setTab("home")}><span className="brand-mark">P</span><span>PWD<small>PARALLEL WORLD DELIVERY</small></span></a>
      <nav className="desktop-nav">
        <button className={tab === "home" ? "nav-active" : ""} onClick={() => setTab("home")}>首頁</button>
        <button className={tab === "explore" ? "nav-active" : ""} onClick={() => setTab("explore")}>探索地圖</button>
        <button className={tab === "orders" ? "nav-active" : ""} onClick={() => setTab("orders")}>我的訂單</button>
      </nav>
      <div className="header-actions"><span className="location-chip"><MapPin size={15}/> 南投縣・草屯鎮 <ChevronRight size={14}/></span><button className="cart-button" onClick={() => setCartOpen(true)}><ShoppingBag size={17}/><span>購物袋</span>{cartCount > 0 && <b>{cartCount}</b>}</button></div>
    </header>

    <section className="hero">
      <div className="hero-copy"><div className="eyebrow"><span/> YOUR NEXT FAVORITE WORLD</div><h1>今天，想吃點<br/><em>不一樣的。</em></h1><p>穿過熟悉的街道，發現另一個世界的美味。<br/>草屯的 10 間平行世界餐廳，正在等你探索。</p>
        <div className="hero-search"><Search size={19}/><input value={query} onChange={e => setQuery(e.target.value)} placeholder="搜尋餐廳、料理或想吃的食物…"/><button onClick={() => document.getElementById("restaurants")?.scrollIntoView({behavior:"smooth"})}>開始尋味 <ArrowRight size={16}/></button></div>
        <div className="hero-meta"><span><MapPin size={14}/> 南投・草屯限定</span><span><PackageCheck size={14}/> 虛擬訂單體驗</span><span><Sparkles size={14}/> 10 間特色店家</span></div>
      </div>
      <div className="hero-art"><div className="hero-orbit orbit-one"/><div className="hero-orbit orbit-two"/><div className="hero-food"><div className="food-glow"/><span className="food-emoji">🍜</span><div className="floating-tag tag-one"><span>✦</span> 今日靈感 <b>山嵐拉麵</b></div><div className="floating-tag tag-two"><span>⌖</span> 草屯探索中</div></div><div className="hero-side-note">A LITTLE TASTE<br/>OF ANOTHER WORLD</div></div>
    </section>

    <div className="content-wrap">
      {tab === "home" && <>
        <section className="section-head"><div><div className="eyebrow dark">CURATED FOR YOU</div><h2>今天的美味提案</h2><p>從草屯街角出發，遇見值得收藏的味道。</p></div><button className="text-link" onClick={() => {setActiveCategory("全部");document.getElementById("restaurants")?.scrollIntoView({behavior:"smooth"});}}>探索全部店家 <ArrowRight size={16}/></button></section>
        <div className="featured-grid">{featured.map((s,i)=><button className={`feature-card feature-${i}`} key={s.id} onClick={() => setSelectedStore(s)} style={{backgroundImage:`linear-gradient(90deg,rgba(24,27,24,.82),rgba(24,27,24,.05)),url(${s.cover})`}}><span className="feature-label">EDITOR&apos;S PICK</span><strong>{s.name}</strong><span>{s.tagline}</span><small><Star size={13} fill="currentColor"/> {s.rating}　·　{s.cuisine}</small></button>)}</div>
      </>}

      {tab === "explore" && <section className="map-section"><div className="section-head"><div><div className="eyebrow dark">DISCOVER THE NEIGHBORHOOD</div><h2>探索草屯地圖</h2><p>虛構店家分布於真實生活圈，位置為體驗用示意點。</p></div></div><div className="map-placeholder"><div className="map-grid"/><div className="map-river"/><div className="map-road road-a"/><div className="map-road road-b"/><div className="map-road road-c"/><span className="map-town">草屯鎮 CAOTUN</span>{liveStores.map((s,i)=><button key={s.id} className="map-pin" style={{left:`${12+(i*23)%76}%`,top:`${18+(i*37)%65}%`}} onClick={()=>setSelectedStore(s)} title={s.name}><span>{s.logo}</span></button>)}<div className="map-legend"><b><span/> PWD 虛構店家</b><small>草屯生活圈示意地圖</small></div></div><div className="map-foot"><Compass size={17}/> 選擇地圖上的標記，查看店家與菜單。正式道路底圖及路線導航將於地圖整合階段接入。</div></section>}

      {tab === "orders" && <OrdersPanel/>}

      {tab !== "orders" && <>
        <section className="section-head restaurant-head" id="restaurants"><div><div className="eyebrow dark">THE NEIGHBORHOOD COLLECTION</div><h2>草屯人氣餐廳</h2><p>10 間虛構店家，各自有自己的故事與招牌料理。</p></div><span className="store-count">{filtered.length} STORES</span></section>
        <div className="filters"><div className="category-scroll">{categories.map(c=><button key={c} className={activeCategory===c?"category-active":""} onClick={()=>setActiveCategory(c)}>{c}</button>)}</div><button className="filter-button" onClick={()=>{setActiveCategory("全部");setQuery("");}}><SlidersHorizontal size={15}/> 清除篩選</button></div>
        {catalogLoading ? <div className="empty-state"><span>正在載入草屯的平行世界店家…</span></div> : catalogError ? <div className="empty-state"><b>暫時無法載入餐廳資料</b><span>{catalogError}</span><button onClick={() => window.location.reload()}>重新載入</button></div> : filtered.length ? <div className="store-grid">{filtered.map(s=><StoreCard key={s.id} store={s} liked={liked.includes(s.id)} onLike={()=>setLiked(old=>old.includes(s.id)?old.filter(x=>x!==s.id):[...old,s.id])} onOpen={()=>setSelectedStore(s)}/>)}</div> : <div className="empty-state"><Search size={30}/><b>沒有找到符合的店家</b><span>試試其他關鍵字或料理分類。</span></div>}
      </>}
    </div>

    <footer><div className="footer-brand"><span className="brand-mark">P</span><b>PWD</b></div><span>PARALLEL WORLD DELIVERY</span><p>這是一個虛構世界的美食探索體驗。所有店家、商品、評價與配送均為模擬內容。</p><small>© 2026 PWD · A parallel world, one order away.</small></footer>

    {notice && <div className="toast"><Sparkles size={16}/>{notice}</div>}

    {selectedStore && <div className="modal-backdrop" onClick={()=>setSelectedStore(null)}><section className="store-modal" onClick={e=>e.stopPropagation()}><button className="modal-close" onClick={()=>setSelectedStore(null)}><X size={20}/></button><div className="modal-cover" style={{backgroundImage:`linear-gradient(0deg,rgba(0,0,0,.55),transparent),url(${selectedStore.cover})`}}><span className="modal-logo">{selectedStore.logo}</span><div><span className="feature-label">{selectedStore.cuisine}</span><h2>{selectedStore.name}</h2></div></div><div className="modal-info"><p>{selectedStore.story}</p><div className="store-facts"><span><Star size={14} fill="currentColor"/> {selectedStore.rating} ({selectedStore.reviewCount})</span><span><Clock3 size={14}/> {selectedStore.eta}</span><span><MapPin size={14}/> {selectedStore.area}</span></div><div className="menu-title"><h3>本店菜單</h3><span>{selectedStore.menu.length} 道料理</span></div><div className="menu-list">{selectedStore.menu.map(item=><div className="menu-item" key={item.id}><div><b>{item.name} {item.popular&&<i>人氣</i>}</b><p>{item.description}</p><strong>{money(item.price)}</strong></div><button onClick={()=>addItem(selectedStore,item)}><Plus size={17}/></button></div>)}</div><div className="virtual-note">※ 虛擬體驗：加入購物袋與成立訂單不會產生真實付款或實際配送。</div></div></section></div>}

    {cartOpen && <div className="modal-backdrop cart-backdrop" onClick={()=>setCartOpen(false)}><section className="cart-panel" onClick={e=>e.stopPropagation()}><div className="cart-heading"><div><span className="eyebrow dark">YOUR BAG</span><h2>購物袋 <small>({cartCount})</small></h2></div><button className="modal-close" onClick={()=>setCartOpen(false)}><X size={20}/></button></div>{cart.length===0?<div className="empty-state"><ShoppingBag size={32}/><b>購物袋還是空的</b><span>去逛逛草屯的平行世界餐廳吧。</span></div>:<><div className="cart-lines">{cart.map(line=><div className="cart-line" key={line.storeId+line.item.id}><div><b>{line.item.name}</b><small>{liveStores.find(s=>s.id===line.storeId)?.name}</small><strong>{money(line.item.price*line.quantity)}</strong></div><div className="qty-control"><button onClick={()=>changeQty(line.storeId,line.item.id,-1)}><Minus size={14}/></button><b>{line.quantity}</b><button onClick={()=>changeQty(line.storeId,line.item.id,1)}><Plus size={14}/></button></div></div>)}</div><div className="cart-summary"><div><span>商品小計</span><b>{money(subtotal)}</b></div><div><span>模擬配送費</span><b>{money(delivery)}</b></div><div className="cart-total"><span>合計</span><b>{money(subtotal+delivery)}</b></div><button className="checkout-button" onClick={checkout}>成立虛擬訂單 <ArrowRight size={17}/></button><p>不收款、不配送，只在 PWD 世界中建立模擬訂單。</p></div></>}</section></div>}

    <nav className="mobile-nav"><button className={tab==="home"?"selected":""} onClick={()=>setTab("home")}><Menu size={19}/>首頁</button><button className={tab==="explore"?"selected":""} onClick={()=>setTab("explore")}><Compass size={19}/>探索</button><button onClick={()=>setCartOpen(true)}><ShoppingBag size={19}/>購物袋{cartCount>0&&<i>{cartCount}</i>}</button><button className={tab==="orders"?"selected":""} onClick={()=>setTab("orders")}><PackageCheck size={19}/>訂單</button></nav>
  </main>;
}

function StoreCard({store,liked,onLike,onOpen}:{store:Store;liked:boolean;onLike:()=>void;onOpen:()=>void}) {
  return <article className="store-card"><button className="store-image" onClick={onOpen} style={{backgroundImage:`url(${store.cover})`}}><span className="cuisine-pill">{store.cuisine}</span><span className="store-logo" style={{background:store.accent}}>{store.logo}</span><span className="virtual-badge">PWD WORLD</span></button><div className="store-card-body"><div className="store-title-row"><button className="store-name" onClick={onOpen}>{store.name}</button><button className={`like-button ${liked?"liked":""}`} onClick={onLike} aria-label="收藏店家"><Heart size={18} fill={liked?"currentColor":"none"}/></button></div><p className="store-tagline">{store.tagline}</p><div className="store-meta"><span><Star size={13} fill="currentColor"/> {store.rating} <small>({store.reviewCount})</small></span><span><Clock3 size={13}/> {store.eta}</span><span>{store.priceLevel}</span></div><div className="store-card-bottom"><span>{store.area}</span><button onClick={onOpen}>查看菜單 <ChevronRight size={15}/></button></div></div></article>;
}

function OrdersPanel() {
  const [orders, setOrders] = useState<Array<{id:string;createdAt:string;total:number;status:string;lines:CartLine[]}>>([]);
  useEffect(() => {
    try { setOrders(JSON.parse(localStorage.getItem("pwd-orders") || "[]")); } catch { setOrders([]); }
  }, []);
  return <section className="orders-panel"><div className="eyebrow dark">YOUR PWD JOURNEY</div><h2>我的虛擬訂單</h2><p>在平行世界裡留下的每一次點餐紀錄。</p>{orders.length===0?<div className="empty-state"><PackageCheck size={32}/><b>還沒有虛擬訂單</b><span>探索店家、選擇喜歡的料理，完成一次模擬點餐。</span></div>:orders.map(order=><article className="order-card" key={order.id}><div><b>{order.id}</b><small>{order.createdAt}</small></div><span className="order-status">{order.status}</span><div className="order-items">{order.lines.map(l=><span key={l.storeId+l.item.id}>{l.item.name} × {l.quantity}</span>)}</div><strong>{money(order.total)}</strong></article>)}</section>;
}
