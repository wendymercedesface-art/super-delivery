import type { Metadata } from 'next';
import './globals.css';

export const metadata: Metadata = {
  title: 'SUPER DELIVERY',
  description: 'Todo lo que necesitas, en una sola entrega.',
};

export default function RootLayout({
  children,
}: Readonly<{ children: React.ReactNode }>) {
  return (
    <html lang="es">
      <body>{children}</body>
    </html>
  );
}
