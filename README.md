# Fit30 Tracking 2.0
Dashboard personal para el reto de fuerza de 30 días. Next.js + Supabase + Vercel.


## Incluye
- Dashboard con resumen de entrenamientos, días registrados y racha.
- Registro diario: peso, glucosa antes/después, hidratación, energía, RPE, revisión de pies, síntomas, notas y ejercicios.
- Calendario de 30 días.
- Gráficas de tendencia (peso y glucosa).
- Exportación de reporte diario vía ventana de impresión (Guardar como PDF).
- Acceso con magic link por correo vía Supabase Auth.
- Persistencia de datos cloud con Row Level Security (RLS).


## 1. Requisitos
- Node.js 20+
- Cuenta Supabase
- Cuenta Vercel


## 2. Crear proyecto Supabase
1. Crea un proyecto en https://supabase.com.
2. En **SQL Editor**, ejecuta todo el contenido de `supabase/schema.sql`.
3. Ve a **Project Settings → API** y copia Project URL y anon/public key.
4. En **Authentication → URL Configuration**, agrega tu URL local `http://localhost:3000` y luego la URL de producción de Vercel a Redirect URLs.


## 3. Ejecutar localmente
```bash
npm install
cp .env.example .env.local
# Edit .env.local y coloca URL y anon key del proyecto Supabase
npm run dev
```
Visita http://localhost:3000. Inicia sesión con el enlace mágico que recibas por email.


## 4. Desplegar en Vercel
1. Sube este proyecto a un repositorio GitHub (no subas `.env.local`).
2. Importa el repositorio en Vercel.
3. Agrega las variables de entorno:
   - `NEXT_PUBLIC_SUPABASE_URL`
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY`
4. Deploy.
5. Añade la URL de Vercel a Supabase Authentication Redirect URLs y Site URL.


## Exportar PDF
En el formulario pulsa **Generar PDF**. Se abre una hoja de reporte optimizada para impresión. Usa la opción **Guardar como PDF** del navegador. El PDF se genera en tu dispositivo; la app no almacena ese archivo.


## Seguridad / salud
- La clave `anon`/publishable es la única clave de Supabase que debe ir en el cliente; nunca uses `service_role` en el frontend.
- La tabla aplica RLS y limita cada operación al usuario autenticado (`auth.uid()`).
- Los datos de glucosa son información sensible. Usa una cuenta protegida y evita exportar/compartir reportes sin necesidad.
- Este tracker no diagnostica ni recomienda ajustes de tratamiento. Sigue las indicaciones de tu profesional de salud.


## Esquema de datos
`fit30_entries`: un registro por usuario y fecha. `exercise_data` almacena un JSON de ejercicios realizado ese día.
