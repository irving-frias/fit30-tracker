import type { Metadata } from 'next';
import './globals.css';
export const metadata: Metadata = { title: 'Fit30 · Fuerza y progreso', description: 'Registro personal de fuerza, actividad y bienestar durante 30 días.' };
export default function RootLayout({ children }: Readonly<{ children: React.ReactNode }>) {
  return <html lang="es"><body>{children}</body></html>;
}
