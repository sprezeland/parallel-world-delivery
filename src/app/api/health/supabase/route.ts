import { NextResponse } from "next/server";
import { createSupabaseServerClient } from "@/lib/supabase/server";

export const dynamic = "force-dynamic";

export async function GET() {
  try {
    const supabase = createSupabaseServerClient();
    const { count, error } = await supabase
      .from("stores")
      .select("id", { count: "exact", head: true });

    if (error) {
      return NextResponse.json(
        { connected: false, message: "Supabase responded, but the stores table could not be read.", error: error.message },
        { status: 502 },
      );
    }

    return NextResponse.json({ connected: true, storesCount: count ?? 0 });
  } catch (error) {
    const message = error instanceof Error ? error.message : "Unknown connection error.";
    return NextResponse.json({ connected: false, message }, { status: 503 });
  }
}
