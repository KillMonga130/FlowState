import type { Metadata } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "FlowState - Invisible Crypto Payments",
  description: "Send crypto like Venmo - with usernames, not addresses",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="en">
      <body className="antialiased">
        {children}
      </body>
    </html>
  );
}
