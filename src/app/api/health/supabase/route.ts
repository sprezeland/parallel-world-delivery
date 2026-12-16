import { NextResponse } from "next/server";
import { createSupabaseServerClient } from "@/lib/supabase/server";

export const dynamic = "force-dynamic";

export async function GET() {
  try {
    const supabase = createSupabaseServerClient();
    const [storesResult, productsResult] = await Promise.all([
      supabase.from("stores").select("id", { count: "exact", head: true }),
      supabase.from("products").select("id", { count: "exact", head: true }),
    ]);

    if (storesResult.error || productsResult.error) {
      const error = storesResult.error ?? productsResult.error;
      return NextResponse.json(
        {
          connected: false,
          message: "Supabase responded, but catalog tables could not be read.",
          error: error?.message,
        },
        { status: 502 },
      );
    }

    return NextResponse.json({
      connected: true,
      storesCount: storesResult.count ?? 0,
      productsCount: productsResult.count ?? 0,
    });
  } catch (error) {
    const message = error instanceof Error ? error.message : "Unknown connection error.";
    return NextResponse.json({ connected: false, message }, { status: 503 });
  }
}
