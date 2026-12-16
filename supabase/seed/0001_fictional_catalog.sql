-- Parallel World Delivery: initial fictional catalog seed
-- Safe to run repeatedly: deterministic UUIDs + ON CONFLICT updates.
-- All locations are fictional labels; coordinates are intentionally unset.
begin;

insert into public.stores (
  id, slug, name, cuisine, description, story, address_label, cover_image_url,
  rating, review_count, delivery_fee, minimum_order, estimated_prep_minutes,
  opening_hours, is_open, is_published
) values
  (md5('pwd-store:tsukimi-diner')::uuid, 'tsukimi-diner', '月見食堂', '日式料理', '把日常，好好盛進一碗裡。', '月見食堂藏在草屯街角，主廚相信一份熱騰騰的定食，就能替忙碌的一天留一點溫柔。招牌月見牛丼以半熟蛋黃作結，像夜裡的一輪月亮。', '草屯鎮太平路周邊（虛構位置）', 'https://images.unsplash.com/photo-1569058242253-92a9c755a0ec?w=1000&q=85', 4.8, 328, 0, 0, 25, jsonb_build_object('display', '11:00–21:00'), true, true),
  (md5('pwd-store:alley-charcoal')::uuid, 'alley-charcoal', '巷口炭火', '美式漢堡', '炭火香，是最直接的邀請。', '巷口炭火從一台小烤爐開始，堅持漢堡肉現點現煎。帶點煙燻氣息的招牌醬，是這間小店不想公開的秘密。', '和平街周邊（虛構位置）', 'https://images.unsplash.com/photo-1550547660-d9450f859349?w=1000&q=85', 4.7, 216, 15, 0, 25, jsonb_build_object('display', '11:30–22:00'), true, true),
  (md5('pwd-store:shanlan-ramen')::uuid, 'shanlan-ramen', '山嵐拉麵', '日式拉麵', '一碗湯，收藏山裡的霧氣。', '山嵐拉麵的湯頭靈感來自南投清晨的山霧。長時間熬煮的豚骨湯濃而不膩，搭配每日熬製的醬油返し，讓人想起山城慢下來的步調。', '草屯圓環周邊（虛構位置）', 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=1000&q=85', 4.9, 412, 0, 0, 25, jsonb_build_object('display', '11:30–14:00・17:00–21:30'), true, true),
  (md5('pwd-store:米町-rice')::uuid, '米町-rice', '米町飯糰', '台式早餐', '清晨的第一口，從好米開始。', '米町每天清晨煮米、備料，讓傳統飯糰有更多剛剛好的變化。從古早味菜脯到香煎櫻花蝦，每一口都是熟悉的早餐記憶。', '中興路周邊（虛構位置）', 'https://images.unsplash.com/photo-1533920379810-6bedac961555?w=1000&q=85', 4.6, 184, 10, 0, 25, jsonb_build_object('display', '06:00–13:00'), true, true),
  (md5('pwd-store:cloud-coffee')::uuid, 'cloud-coffee', '雲朵咖啡', '咖啡輕食', '留一朵雲的時間給自己。', '雲朵咖啡是一間想讓時間變慢的小店。店主挑選中焙咖啡豆，搭配簡單的鹹派與甜點，讓午後有一個柔軟的停靠點。', '工藝文化園區周邊（虛構位置）', 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085?w=1000&q=85', 4.8, 267, 10, 0, 25, jsonb_build_object('display', '09:00–19:00'), true, true),
  (md5('pwd-store:caoqiu-tea')::uuid, 'caoqiu-tea', '草丘茶研', '手搖飲品', '把茶香，調成剛好的日常。', '草丘茶研從南投茶香出發，研究不同茶葉的焙火與萃取時間。每杯飲品都能調整冰量與甜度，讓茶本身成為主角。', '合興商圈周邊（虛構位置）', 'https://images.unsplash.com/photo-1556679343-c7306c1976bc?w=1000&q=85', 4.7, 301, 10, 0, 25, jsonb_build_object('display', '10:00–21:30'), true, true),
  (md5('pwd-store:dusk-pizza')::uuid, 'dusk-pizza', '暮光披薩', '義式料理', '讓晚餐多一點旅行的味道。', '暮光披薩用高含水麵糰慢慢發酵，烤出帶有氣泡焦香的餅皮。菜單融合經典義式口味與在地食材，是朋友聚會的好選擇。', '碧山路周邊（虛構位置）', 'https://images.unsplash.com/photo-1579751626657-72bc17010498?w=1000&q=85', 4.6, 153, 20, 0, 25, jsonb_build_object('display', '17:00–22:00'), true, true),
  (md5('pwd-store:little-full-dessert')::uuid, 'little-full-dessert', '小滿甜室', '甜點冰品', '甜一點，日子就圓滿一點。', '小滿甜室相信甜點不必太盛大。每天少量製作戚風蛋糕、鬆餅與季節水果冰，保留剛剛好的甜度和手作溫度。', '老街巷弄周邊（虛構位置）', 'https://images.unsplash.com/photo-1488477181946-6428a0291777?w=1000&q=85', 4.9, 205, 10, 0, 25, jsonb_build_object('display', '12:00–20:00'), true, true),
  (md5('pwd-store:iron-plate-daily')::uuid, 'iron-plate-daily', '鐵板日常', '台式鐵板', '滋滋作響，就是回家的味道。', '鐵板日常把熟悉的台式鐵板料理做得更細緻。主廚用高溫鐵板鎖住肉汁，搭配洋蔥、季節蔬菜與現煎蛋，熱度直送到餐桌。', '太平路商圈周邊（虛構位置）', 'https://images.unsplash.com/photo-1544025162-d76694265947?w=1000&q=85', 4.5, 176, 15, 0, 25, jsonb_build_object('display', '11:00–14:00・17:00–21:00'), true, true),
  (md5('pwd-store:night-owl-fried')::uuid, 'night-owl-fried', '夜貓鹽酥', '台式宵夜', '夜深了，香氣才正要開始。', '夜貓鹽酥是留給晚睡的人一盞燈。從九層塔到蒜頭，每份鹽酥都在起鍋前加入香氣，替夜晚補上最後一點滿足。', '中正路周邊（虛構位置）', 'https://images.unsplash.com/photo-1626082927389-6cd097cdc6ec?w=1000&q=85', 4.7, 289, 15, 0, 25, jsonb_build_object('display', '18:00–01:30'), true, true)
on conflict (id) do update set
  slug=excluded.slug, name=excluded.name, cuisine=excluded.cuisine,
  description=excluded.description, story=excluded.story,
  address_label=excluded.address_label, cover_image_url=excluded.cover_image_url,
  rating=excluded.rating, review_count=excluded.review_count,
  delivery_fee=excluded.delivery_fee, opening_hours=excluded.opening_hours,
  is_open=excluded.is_open, is_published=excluded.is_published,
  updated_at=now();

insert into public.products (
  id, store_id, category, name, description, image_url, price, is_available, sort_order
) values
  (md5('pwd-product:tsukimi-diner:月見牛丼')::uuid, (select id from public.stores where slug = 'tsukimi-diner'), '丼飯', '月見牛丼', '甘醬牛肉、洋蔥與半熟蛋黃', null, 180, true, 1),
  (md5('pwd-product:tsukimi-diner:炙燒雞腿丼')::uuid, (select id from public.stores where slug = 'tsukimi-diner'), '丼飯', '炙燒雞腿丼', '炙香雞腿排與日式醬汁', null, 170, true, 2),
  (md5('pwd-product:tsukimi-diner:唐揚雞定食')::uuid, (select id from public.stores where slug = 'tsukimi-diner'), '定食', '唐揚雞定食', '酥脆唐揚雞、白飯與小菜', null, 210, true, 3),
  (md5('pwd-product:tsukimi-diner:日式咖哩豬排')::uuid, (select id from public.stores where slug = 'tsukimi-diner'), '咖哩', '日式咖哩豬排', '濃郁咖哩搭配厚切炸豬排', null, 220, true, 4),
  (md5('pwd-product:tsukimi-diner:鮭魚親子丼')::uuid, (select id from public.stores where slug = 'tsukimi-diner'), '丼飯', '鮭魚親子丼', '鮭魚丁、鮭魚卵與醋飯', null, 260, true, 5),
  (md5('pwd-product:tsukimi-diner:玉子燒')::uuid, (select id from public.stores where slug = 'tsukimi-diner'), '小菜', '玉子燒', '每日現做的柔軟玉子燒', null, 80, true, 6),
  (md5('pwd-product:tsukimi-diner:胡麻時蔬')::uuid, (select id from public.stores where slug = 'tsukimi-diner'), '小菜', '胡麻時蔬', '季節蔬菜佐自製胡麻醬', null, 65, true, 7),
  (md5('pwd-product:tsukimi-diner:味噌湯')::uuid, (select id from public.stores where slug = 'tsukimi-diner'), '湯品', '味噌湯', '昆布與赤味噌熬煮', null, 35, true, 8),
  (md5('pwd-product:alley-charcoal:巷口經典牛肉堡')::uuid, (select id from public.stores where slug = 'alley-charcoal'), '漢堡', '巷口經典牛肉堡', '炭烤牛肉、切達起司與酸黃瓜', null, 185, true, 1),
  (md5('pwd-product:alley-charcoal:雙層起司堡')::uuid, (select id from public.stores where slug = 'alley-charcoal'), '漢堡', '雙層起司堡', '雙層牛肉與雙倍起司', null, 245, true, 2),
  (md5('pwd-product:alley-charcoal:煙燻 BBQ 豬肉堡')::uuid, (select id from public.stores where slug = 'alley-charcoal'), '漢堡', '煙燻 BBQ 豬肉堡', '手撕豬肉與煙燻 BBQ 醬', null, 195, true, 3),
  (md5('pwd-product:alley-charcoal:酥炸雞腿堡')::uuid, (select id from public.stores where slug = 'alley-charcoal'), '漢堡', '酥炸雞腿堡', '酥脆雞腿排與蜂蜜芥末', null, 175, true, 4),
  (md5('pwd-product:alley-charcoal:松露薯條')::uuid, (select id from public.stores where slug = 'alley-charcoal'), '點心', '松露薯條', '松露油、帕瑪森起司', null, 110, true, 5),
  (md5('pwd-product:alley-charcoal:脆薯大份')::uuid, (select id from public.stores where slug = 'alley-charcoal'), '點心', '脆薯大份', '外酥內綿的厚切薯條', null, 75, true, 6),
  (md5('pwd-product:alley-charcoal:洋蔥圈')::uuid, (select id from public.stores where slug = 'alley-charcoal'), '點心', '洋蔥圈', '啤酒麵衣風味的酥炸洋蔥圈', null, 85, true, 7),
  (md5('pwd-product:alley-charcoal:焦糖奶昔')::uuid, (select id from public.stores where slug = 'alley-charcoal'), '飲品', '焦糖奶昔', '香草冰淇淋與手熬焦糖', null, 120, true, 8),
  (md5('pwd-product:shanlan-ramen:濃厚豚骨拉麵')::uuid, (select id from public.stores where slug = 'shanlan-ramen'), '拉麵', '濃厚豚骨拉麵', '乳白豚骨湯、叉燒與木耳', null, 220, true, 1),
  (md5('pwd-product:shanlan-ramen:黑蒜豚骨拉麵')::uuid, (select id from public.stores where slug = 'shanlan-ramen'), '拉麵', '黑蒜豚骨拉麵', '焦香黑蒜油與濃厚豚骨', null, 245, true, 2),
  (md5('pwd-product:shanlan-ramen:醬油雞白湯')::uuid, (select id from public.stores where slug = 'shanlan-ramen'), '拉麵', '醬油雞白湯', '雞骨白湯與熟成醬油', null, 210, true, 3),
  (md5('pwd-product:shanlan-ramen:辛味噌拉麵')::uuid, (select id from public.stores where slug = 'shanlan-ramen'), '拉麵', '辛味噌拉麵', '自製辛味噌與豚骨湯', null, 230, true, 4),
  (md5('pwd-product:shanlan-ramen:叉燒飯')::uuid, (select id from public.stores where slug = 'shanlan-ramen'), '飯類', '叉燒飯', '炙燒叉燒、溫泉蛋與白飯', null, 95, true, 5),
  (md5('pwd-product:shanlan-ramen:日式煎餃')::uuid, (select id from public.stores where slug = 'shanlan-ramen'), '小菜', '日式煎餃', '六顆手工煎餃', null, 85, true, 6),
  (md5('pwd-product:shanlan-ramen:溏心蛋')::uuid, (select id from public.stores where slug = 'shanlan-ramen'), '小菜', '溏心蛋', '醬香入味的半熟蛋', null, 35, true, 7),
  (md5('pwd-product:shanlan-ramen:唐揚雞')::uuid, (select id from public.stores where slug = 'shanlan-ramen'), '小菜', '唐揚雞', '日式醃料酥炸雞塊', null, 100, true, 8),
  (md5('pwd-product:米町-rice:古早味飯糰')::uuid, (select id from public.stores where slug = '米町-rice'), '飯糰', '古早味飯糰', '油條、菜脯、肉鬆與酸菜', null, 55, true, 1),
  (md5('pwd-product:米町-rice:紫米鮪魚飯糰')::uuid, (select id from public.stores where slug = '米町-rice'), '飯糰', '紫米鮪魚飯糰', '紫米、鮪魚與玉米', null, 65, true, 2),
  (md5('pwd-product:米町-rice:櫻花蝦飯糰')::uuid, (select id from public.stores where slug = '米町-rice'), '飯糰', '櫻花蝦飯糰', '香煎櫻花蝦與脆蘿蔔', null, 75, true, 3),
  (md5('pwd-product:米町-rice:九層塔蛋餅')::uuid, (select id from public.stores where slug = '米町-rice'), '蛋餅', '九層塔蛋餅', '現煎蛋餅皮與九層塔', null, 45, true, 4),
  (md5('pwd-product:米町-rice:起司玉米蛋餅')::uuid, (select id from public.stores where slug = '米町-rice'), '蛋餅', '起司玉米蛋餅', '濃郁起司與甜玉米', null, 55, true, 5),
  (md5('pwd-product:米町-rice:蘿蔔糕')::uuid, (select id from public.stores where slug = '米町-rice'), '點心', '蘿蔔糕', '外酥內嫩，附特製醬油膏', null, 45, true, 6),
  (md5('pwd-product:米町-rice:古早味豆漿')::uuid, (select id from public.stores where slug = '米町-rice'), '飲品', '古早味豆漿', '每日現磨，甜度可選', null, 30, true, 7),
  (md5('pwd-product:米町-rice:米漿')::uuid, (select id from public.stores where slug = '米町-rice'), '飲品', '米漿', '花生與米香的溫潤口感', null, 30, true, 8),
  (md5('pwd-product:cloud-coffee:雲朵拿鐵')::uuid, (select id from public.stores where slug = 'cloud-coffee'), '咖啡', '雲朵拿鐵', '中焙濃縮與綿密鮮奶', null, 130, true, 1),
  (md5('pwd-product:cloud-coffee:蜂蜜美式')::uuid, (select id from public.stores where slug = 'cloud-coffee'), '咖啡', '蜂蜜美式', '清爽美式與天然蜂蜜', null, 105, true, 2),
  (md5('pwd-product:cloud-coffee:焦糖海鹽拿鐵')::uuid, (select id from public.stores where slug = 'cloud-coffee'), '咖啡', '焦糖海鹽拿鐵', '自熬焦糖與海鹽奶泡', null, 145, true, 3),
  (md5('pwd-product:cloud-coffee:冰滴咖啡')::uuid, (select id from public.stores where slug = 'cloud-coffee'), '咖啡', '冰滴咖啡', '低溫長時間萃取', null, 150, true, 4),
  (md5('pwd-product:cloud-coffee:香草奶茶')::uuid, (select id from public.stores where slug = 'cloud-coffee'), '茶飲', '香草奶茶', '錫蘭紅茶與香草鮮奶', null, 120, true, 5),
  (md5('pwd-product:cloud-coffee:菠菜起司鹹派')::uuid, (select id from public.stores where slug = 'cloud-coffee'), '輕食', '菠菜起司鹹派', '菠菜、洋蔥與雙種起司', null, 145, true, 6),
  (md5('pwd-product:cloud-coffee:煙燻雞肉三明治')::uuid, (select id from public.stores where slug = 'cloud-coffee'), '輕食', '煙燻雞肉三明治', '煙燻雞肉、生菜與酸種麵包', null, 160, true, 7),
  (md5('pwd-product:cloud-coffee:檸檬磅蛋糕')::uuid, (select id from public.stores where slug = 'cloud-coffee'), '甜點', '檸檬磅蛋糕', '新鮮檸檬糖霜與奶油蛋糕', null, 85, true, 8),
  (md5('pwd-product:caoqiu-tea:四季春青茶')::uuid, (select id from public.stores where slug = 'caoqiu-tea'), '純茶', '四季春青茶', '清花香與回甘茶韻', null, 40, true, 1),
  (md5('pwd-product:caoqiu-tea:焙香烏龍拿鐵')::uuid, (select id from public.stores where slug = 'caoqiu-tea'), '鮮奶茶', '焙香烏龍拿鐵', '炭焙烏龍與鮮奶', null, 70, true, 2),
  (md5('pwd-product:caoqiu-tea:珍珠鮮奶茶')::uuid, (select id from public.stores where slug = 'caoqiu-tea'), '鮮奶茶', '珍珠鮮奶茶', '黑糖珍珠與醇厚鮮奶', null, 65, true, 3),
  (md5('pwd-product:caoqiu-tea:百香雙響炮')::uuid, (select id from public.stores where slug = 'caoqiu-tea'), '果茶', '百香雙響炮', '百香果、椰果與珍珠', null, 65, true, 4),
  (md5('pwd-product:caoqiu-tea:葡萄柚綠茶')::uuid, (select id from public.stores where slug = 'caoqiu-tea'), '果茶', '葡萄柚綠茶', '葡萄柚果粒與茉莉綠茶', null, 70, true, 5),
  (md5('pwd-product:caoqiu-tea:冬瓜檸檬')::uuid, (select id from public.stores where slug = 'caoqiu-tea'), '果茶', '冬瓜檸檬', '古早冬瓜茶與新鮮檸檬', null, 50, true, 6),
  (md5('pwd-product:caoqiu-tea:桂花烏龍')::uuid, (select id from public.stores where slug = 'caoqiu-tea'), '純茶', '桂花烏龍', '桂花香氣與清焙烏龍', null, 55, true, 7),
  (md5('pwd-product:caoqiu-tea:奶蓋金萱')::uuid, (select id from public.stores where slug = 'caoqiu-tea'), '奶蓋', '奶蓋金萱', '金萱茶與鹹甜奶蓋', null, 70, true, 8),
  (md5('pwd-product:dusk-pizza:瑪格麗特披薩')::uuid, (select id from public.stores where slug = 'dusk-pizza'), '披薩', '瑪格麗特披薩', '番茄、莫札瑞拉與羅勒', null, 260, true, 1),
  (md5('pwd-product:dusk-pizza:松露野菇披薩')::uuid, (select id from public.stores where slug = 'dusk-pizza'), '披薩', '松露野菇披薩', '綜合野菇、松露醬與起司', null, 320, true, 2),
  (md5('pwd-product:dusk-pizza:義式臘腸披薩')::uuid, (select id from public.stores where slug = 'dusk-pizza'), '披薩', '義式臘腸披薩', '辣味臘腸與雙色起司', null, 310, true, 3),
  (md5('pwd-product:dusk-pizza:四種起司披薩')::uuid, (select id from public.stores where slug = 'dusk-pizza'), '披薩', '四種起司披薩', '藍紋、帕瑪森與莫札瑞拉', null, 330, true, 4),
  (md5('pwd-product:dusk-pizza:奶油培根義大利麵')::uuid, (select id from public.stores where slug = 'dusk-pizza'), '義大利麵', '奶油培根義大利麵', '培根、蛋黃與帕瑪森', null, 220, true, 5),
  (md5('pwd-product:dusk-pizza:番茄海鮮義大利麵')::uuid, (select id from public.stores where slug = 'dusk-pizza'), '義大利麵', '番茄海鮮義大利麵', '鮮蝦、蛤蜊與番茄醬', null, 260, true, 6),
  (md5('pwd-product:dusk-pizza:蒜香麵包')::uuid, (select id from public.stores where slug = 'dusk-pizza'), '前菜', '蒜香麵包', '橄欖油、大蒜與香草', null, 65, true, 7),
  (md5('pwd-product:dusk-pizza:提拉米蘇')::uuid, (select id from public.stores where slug = 'dusk-pizza'), '甜點', '提拉米蘇', '咖啡酒香與馬斯卡彭', null, 110, true, 8),
  (md5('pwd-product:little-full-dessert:小山園抹茶戚風')::uuid, (select id from public.stores where slug = 'little-full-dessert'), '蛋糕', '小山園抹茶戚風', '抹茶鮮奶油與柔軟戚風', null, 150, true, 1),
  (md5('pwd-product:little-full-dessert:香草焦糖布丁')::uuid, (select id from public.stores where slug = 'little-full-dessert'), '甜點', '香草焦糖布丁', '滑嫩布丁與手熬焦糖', null, 75, true, 2),
  (md5('pwd-product:little-full-dessert:莓果奶油鬆餅')::uuid, (select id from public.stores where slug = 'little-full-dessert'), '鬆餅', '莓果奶油鬆餅', '季節莓果與香草鮮奶油', null, 180, true, 3),
  (md5('pwd-product:little-full-dessert:珍珠奶茶冰淇淋')::uuid, (select id from public.stores where slug = 'little-full-dessert'), '冰品', '珍珠奶茶冰淇淋', '紅茶冰淇淋與黑糖珍珠', null, 130, true, 4),
  (md5('pwd-product:little-full-dessert:芒果雪花冰')::uuid, (select id from public.stores where slug = 'little-full-dessert'), '冰品', '芒果雪花冰', '新鮮芒果與奶香雪花冰', null, 170, true, 5),
  (md5('pwd-product:little-full-dessert:檸檬塔')::uuid, (select id from public.stores where slug = 'little-full-dessert'), '甜點', '檸檬塔', '酸香檸檬餡與奶油塔皮', null, 95, true, 6),
  (md5('pwd-product:little-full-dessert:巴斯克乳酪蛋糕')::uuid, (select id from public.stores where slug = 'little-full-dessert'), '蛋糕', '巴斯克乳酪蛋糕', '焦香表層與濃郁乳酪', null, 130, true, 7),
  (md5('pwd-product:little-full-dessert:草莓生乳捲')::uuid, (select id from public.stores where slug = 'little-full-dessert'), '蛋糕', '草莓生乳捲', '草莓果肉與北海道鮮奶油', null, 145, true, 8),
  (md5('pwd-product:iron-plate-daily:經典沙朗牛排')::uuid, (select id from public.stores where slug = 'iron-plate-daily'), '排餐', '經典沙朗牛排', '沙朗牛排、鐵板蛋與季節蔬菜', null, 280, true, 1),
  (md5('pwd-product:iron-plate-daily:黑胡椒牛柳')::uuid, (select id from public.stores where slug = 'iron-plate-daily'), '鐵板麵', '黑胡椒牛柳', '嫩牛柳與自製黑胡椒醬', null, 190, true, 2),
  (md5('pwd-product:iron-plate-daily:蘑菇豬排')::uuid, (select id from public.stores where slug = 'iron-plate-daily'), '排餐', '蘑菇豬排', '厚切豬排與蘑菇醬', null, 180, true, 3),
  (md5('pwd-product:iron-plate-daily:香煎雞腿排')::uuid, (select id from public.stores where slug = 'iron-plate-daily'), '排餐', '香煎雞腿排', '去骨雞腿排與蒜香醬汁', null, 190, true, 4),
  (md5('pwd-product:iron-plate-daily:雙醬鐵板麵')::uuid, (select id from public.stores where slug = 'iron-plate-daily'), '麵食', '雙醬鐵板麵', '黑胡椒與蘑菇雙醬', null, 100, true, 5),
  (md5('pwd-product:iron-plate-daily:鐵板豆腐')::uuid, (select id from public.stores where slug = 'iron-plate-daily'), '小食', '鐵板豆腐', '嫩豆腐、蛋與蔬菜', null, 120, true, 6),
  (md5('pwd-product:iron-plate-daily:奶油玉米')::uuid, (select id from public.stores where slug = 'iron-plate-daily'), '小食', '奶油玉米', '奶油香甜玉米粒', null, 55, true, 7),
  (md5('pwd-product:iron-plate-daily:紅茶')::uuid, (select id from public.stores where slug = 'iron-plate-daily'), '飲品', '紅茶', '古早味冰紅茶', null, 25, true, 8),
  (md5('pwd-product:night-owl-fried:招牌無骨鹽酥雞')::uuid, (select id from public.stores where slug = 'night-owl-fried'), '炸物', '招牌無骨鹽酥雞', '蒜香醃製、九層塔酥炸', null, 75, true, 1),
  (md5('pwd-product:night-owl-fried:酥炸魷魚圈')::uuid, (select id from public.stores where slug = 'night-owl-fried'), '炸物', '酥炸魷魚圈', '鮮甜魷魚與椒鹽粉', null, 80, true, 2),
  (md5('pwd-product:night-owl-fried:甘梅地瓜')::uuid, (select id from public.stores where slug = 'night-owl-fried'), '炸物', '甘梅地瓜', '台農地瓜與甘梅粉', null, 55, true, 3),
  (md5('pwd-product:night-owl-fried:脆皮米血糕')::uuid, (select id from public.stores where slug = 'night-owl-fried'), '炸物', '脆皮米血糕', '外酥內Q，撒上花生粉', null, 40, true, 4),
  (md5('pwd-product:night-owl-fried:香酥甜不辣')::uuid, (select id from public.stores where slug = 'night-owl-fried'), '炸物', '香酥甜不辣', '魚漿甜不辣酥炸', null, 45, true, 5),
  (md5('pwd-product:night-owl-fried:炸杏鮑菇')::uuid, (select id from public.stores where slug = 'night-owl-fried'), '炸物', '炸杏鮑菇', '多汁杏鮑菇與胡椒鹽', null, 60, true, 6),
  (md5('pwd-product:night-owl-fried:百頁豆腐')::uuid, (select id from public.stores where slug = 'night-owl-fried'), '炸物', '百頁豆腐', '外層酥脆的百頁豆腐', null, 40, true, 7),
  (md5('pwd-product:night-owl-fried:酥炸雞皮')::uuid, (select id from public.stores where slug = 'night-owl-fried'), '炸物', '酥炸雞皮', '薄脆雞皮與特製椒鹽', null, 60, true, 8)
on conflict (id) do update set
  store_id=excluded.store_id, category=excluded.category, name=excluded.name,
  description=excluded.description, price=excluded.price,
  is_available=excluded.is_available, sort_order=excluded.sort_order,
  updated_at=now();

commit;

-- Expected result: 10 published stores and 80 available products.
select
  (select count(*) from public.stores where is_published = true) as published_stores,
  (select count(*) from public.products where is_available = true) as available_products;
