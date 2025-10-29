# ✅ Configuración Supabase Flutter - Estado Actual

## 🎉 Completado

### Código Flutter ✅
- ✅ `lib/main.dart` - Inicialización de Supabase con credenciales desde .env
- ✅ `lib/pages/login_page.dart` - Página de login con Magic Links
- ✅ `lib/pages/account_page.dart` - Página de perfil de usuario
- ✅ `lib/components/avatar.dart` - Componente para subir fotos
- ✅ `android/app/src/main/AndroidManifest.xml` - Deep links configurados
- ✅ `pubspec.yaml` - Todas las dependencias instaladas
- ✅ `.env` - Credenciales cargadas correctamente

### Credenciales ✅
```
URL: https://mtvkavjieagvylabhzgo.supabase.co
Anon Key: eyJhbGci... (configurado)
```

---

## ⚠️ PENDIENTE - Configurar en Supabase Dashboard

### 1. 🗄️ Esquema de Base de Datos (CRÍTICO)

**Necesitas crear la tabla `profiles`** para que la app funcione:

#### Opción A: Usar Quickstart (RECOMENDADO)
1. Ve a tu proyecto en [Supabase Dashboard](https://supabase.com/dashboard/project/mtvkavjieagvylabhzgo)
2. Ve a **SQL Editor**
3. En la barra lateral, busca **Community > Quickstarts**
4. Selecciona **"User Management Starter"**
5. Haz clic en **Run**

Esto creará automáticamente:
- Tabla `profiles` con columnas: `id`, `username`, `website`, `avatar_url`, `created_at`, `updated_at`
- Row Level Security (RLS) policies para proteger los datos
- Trigger para crear perfiles automáticamente al registrarse

#### Opción B: SQL Manual
Si prefieres hacerlo manual, copia y pega este SQL en el SQL Editor:

```sql
-- Crear tabla profiles
create table profiles (
  id uuid references auth.users on delete cascade not null primary key,
  username text,
  website text,
  avatar_url text,
  created_at timestamp with time zone default timezone('utc'::text, now()) not null,
  updated_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Habilitar Row Level Security
alter table profiles enable row level security;

-- Policy: Los usuarios pueden ver todos los perfiles
create policy "Public profiles are viewable by everyone."
  on profiles for select
  using ( true );

-- Policy: Los usuarios solo pueden actualizar su propio perfil
create policy "Users can insert their own profile."
  on profiles for insert
  with check ( auth.uid() = id );

create policy "Users can update own profile."
  on profiles for update
  using ( auth.uid() = id );

-- Función para crear perfil automáticamente
create function public.handle_new_user()
returns trigger
language plpgsql
security definer set search_path = public
as $$
begin
  insert into public.profiles (id, username, avatar_url)
  values (new.id, new.raw_user_meta_data->>'username', new.raw_user_meta_data->>'avatar_url');
  return new;
end;
$$;

-- Trigger para nuevos usuarios
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();
```

---

### 2. 🔐 Configurar Redirect URLs para Magic Links (CRÍTICO)

**¡Esto es lo que falta!** Por eso te lleva a un sitio sin nada.

#### Para PROBAR en desarrollo:
1. Ve a tu proyecto en [Supabase Dashboard](https://supabase.com/dashboard/project/mtvkavjieagvylabhzgo)
2. Ve a **Authentication → URL Configuration**
3. En la sección **Redirect URLs**, agrega ESTAS TRES URLs:

   ```
   io.supabase.flutterquickstart://login-callback/
   http://localhost:3000/**
   http://localhost:54321/**
   ```

4. Haz clic en **Save**

#### ¿Por qué necesitas múltiples URLs?
- `io.supabase.flutterquickstart://login-callback/` - Para la app Android/iOS
- `http://localhost:3000/**` - Para probar en Flutter Web
- `http://localhost:54321/**` - Para el emulador local de Supabase (si lo usas)

#### Configuración de Site URL (también importante):
Más abajo en la misma página, busca **Site URL** y asegúrate que sea:
```
http://localhost:3000
```
(o tu URL de producción cuando la tengas)

**Sin esto, los Magic Links te llevarán a una página en blanco o error 404.**

---

### 3. 📦 Crear Bucket de Storage para Avatares

Para que funcione la subida de fotos de perfil:

1. Ve a **Storage**
2. Haz clic en **Create a new bucket**
3. Nombre del bucket: `avatars`
4. **MUY IMPORTANTE**: Marca la opción **Public bucket** ✅
5. Haz clic en **Create bucket**

#### Configurar Políticas de Storage (Opcional pero recomendado)

Después de crear el bucket, agrega estas políticas en la pestaña **Policies**:

```sql
-- Permitir a todos ver las imágenes (el bucket ya es público)
create policy "Avatar images are publicly accessible."
  on storage.objects for select
  using ( bucket_id = 'avatars' );

-- Permitir a usuarios autenticados subir sus propios avatares
create policy "Anyone can upload an avatar."
  on storage.objects for insert
  with check ( bucket_id = 'avatars' AND auth.role() = 'authenticated' );

-- Permitir a usuarios actualizar sus propios avatares
create policy "Anyone can update their own avatar."
  on storage.objects for update
  using ( bucket_id = 'avatars' AND auth.role() = 'authenticated' );
```

---

## 🧪 Verificar Configuración

Una vez completados los pasos anteriores, ejecuta:

```powershell
# Para Android
flutter run

# Para Web (localhost:3000)
flutter run -d web-server --web-hostname localhost --web-port 3000
```

### Flujo de Prueba:
1. **Login**: Ingresa tu email → Recibirás un "magic link" por correo
2. **Click en el link**: Te redirigirá a la app
3. **Perfil**: Podrás editar username, website y subir foto de perfil
4. **Logout**: Cerrar sesión y volver al login

---

## 📋 Checklist Final

### En Supabase Dashboard:
- [ ] SQL Editor → Ejecutar "User Management Starter" (tabla `profiles`)
- [ ] Authentication → URL Configuration → Agregar redirect URL
- [ ] Storage → Crear bucket `avatars` (marcado como **Public**)

### En tu proyecto Flutter:
- [x] Dependencias instaladas (`flutter pub get`)
- [x] Credenciales en `.env`
- [x] Deep links configurados (Android)
- [x] Código implementado

---

## 🔍 Troubleshooting

### ⚠️ "El correo me lleva a un sitio sin nada / página en blanco"
**SOLUCIÓN INMEDIATA:**

1. Ve a tu [Supabase Dashboard](https://supabase.com/dashboard/project/mtvkavjieagvylabhzgo)
2. **Authentication → URL Configuration**
3. Agrega estas Redirect URLs:
   ```
   io.supabase.flutterquickstart://login-callback/
   http://localhost:3000/**
   http://localhost:54321/**
   ```
4. Guarda y vuelve a intentar el login

**¿Por qué pasa esto?**
Supabase necesita saber a dónde redirigir después del login. Sin las URLs configuradas, te envía a una página por defecto que no existe.

**Tip:** Después de agregar las URLs, solicita un nuevo magic link (no uses el del correo anterior).

---

### Error: "Table 'profiles' does not exist"
→ Falta ejecutar el quickstart o crear la tabla manualmente (paso 1)

### Error: "Invalid redirect URL"
→ Falta agregar el redirect URL en Authentication settings (paso 2)

### Error al subir imagen: "Bucket not found"
→ Falta crear el bucket 'avatars' en Storage (paso 3)

### Magic link no funciona
→ Verifica que el redirect URL esté exactamente como: `io.supabase.flutterquickstart://login-callback/`

---

## 🎯 Próximos Pasos

Una vez que funcione todo:

1. **Personalizar**: Cambia el esquema de colores en `lib/main.dart`
2. **Mejorar UX**: Agrega loading indicators, validaciones
3. **iOS**: Si quieres soporte iOS, agrega configuración de deep links en `ios/Runner/Info.plist`
4. **Producción**: Configura las políticas RLS más estrictas según tus necesidades

---

## 📚 Recursos

- [Supabase Flutter Docs](https://supabase.com/docs/guides/getting-started/quickstarts/flutter)
- [Tu Dashboard](https://supabase.com/dashboard/project/mtvkavjieagvylabhzgo)
- [Supabase Auth Docs](https://supabase.com/docs/guides/auth)
- [Row Level Security](https://supabase.com/docs/guides/auth/row-level-security)
