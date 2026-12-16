import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "PWD — Parallel World Delivery",
  description: "走進平行世界，探索草屯的另一種日常。",
};

export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return <html lang="zh-Hant"><body>{children}</body></html>;
}
