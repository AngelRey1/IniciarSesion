# 🎨 Configuración de Icono y Splash Screen

## 📁 Carpetas Creadas

Ya están listas estas carpetas para tus imágenes:
```
assets/
  ├── icon/
  │   └── [pon aquí tu icono]
  └── splash/
      └── [pon aquí tu imagen de splash]
```

---

## 🖼️ PASO 1: Preparar tus Imágenes

### Para el ICONO de la App:

**Ubicación:** `assets/icon/app_icon.png`

**Requisitos:**
- ✅ Tamaño: **1024x1024 píxeles** (mínimo recomendado)
- ✅ Formato: PNG con fondo transparente (si quieres)
- ✅ Forma: Cuadrada
- ✅ Nombre del archivo: `app_icon.png`

**Ejemplo de cómo debe verse:**
```
┌─────────────┐
│             │
│   [LOGO]    │  <- Tu icono/logo aquí
│             │
└─────────────┘
  1024x1024px
```

---

### Para el SPLASH SCREEN:

**Ubicación:** `assets/splash/splash_icon.png`

**Requisitos:**
- ✅ Tamaño: **1242x2688 píxeles** (o al menos 1080x1920)
- ✅ Formato: PNG
- ✅ Fondo: Transparente (el color de fondo se configura en pubspec.yaml)
- ✅ Nombre del archivo: `splash_icon.png`

**Ejemplo de cómo debe verse:**
```
      [IMAGEN/LOGO]    <- Solo la parte central
                          El fondo será de color #1a1a1a (gris oscuro)
```

**💡 Tip:** La imagen del splash debe ser solo tu logo/icono. El color de fondo ya está configurado.

---

## 📥 PASO 2: Colocar las Imágenes

1. **Copia tu icono** y pégalo en:
   ```
   c:\Users\plant\Escuela utm\supabase_quickstart\assets\icon\app_icon.png
   ```

2. **Copia tu splash** y pégalo en:
   ```
   c:\Users\plant\Escuela utm\supabase_quickstart\assets\splash\splash_icon.png
   ```

---

## ⚙️ PASO 3: Instalar Dependencias

Abre la terminal PowerShell y ejecuta:

```powershell
cd "c:\Users\plant\Escuela utm\supabase_quickstart"
flutter pub get
```

---

## 🚀 PASO 4: Generar los Iconos y Splash

Una vez que tengas las imágenes en su lugar, ejecuta estos comandos:

### Generar el icono de la app:
```powershell
flutter pub run flutter_launcher_icons
```

Esto creará automáticamente todos los tamaños de iconos para:
- Android (mipmap folders)
- iOS (Assets.xcassets)
- Web (icons folder)

### Generar el splash screen:
```powershell
flutter pub run flutter_native_splash:create
```

Esto configurará el splash screen en:
- Android (drawable folders + styles)
- iOS (LaunchScreen.storyboard)
- Web (index.html)

---

## 🎨 PASO 5: Personalizar (Opcional)

### Cambiar el color de fondo del splash:

Edita el archivo `pubspec.yaml`, busca la sección `flutter_native_splash` y cambia:

```yaml
flutter_native_splash:
  color: "#1a1a1a"  # 👈 Cambia este color
```

**Colores sugeridos:**
- `"#FFFFFF"` - Blanco
- `"#000000"` - Negro
- `"#1a1a1a"` - Gris oscuro (actual)
- `"#2196F3"` - Azul
- `"#4CAF50"` - Verde
- O cualquier color en formato hexadecimal

Después de cambiar, vuelve a ejecutar:
```powershell
flutter pub run flutter_native_splash:create
```

### Usar diferentes iconos para Android/iOS:

En `pubspec.yaml`, descomenta y configura:

```yaml
flutter_launcher_icons:
  android: true
  ios: true
  image_path_android: "assets/icon/icon_android.png"
  image_path_ios: "assets/icon/icon_ios.png"
```

---

## ✅ PASO 6: Probar los Cambios

### Para Android:
```powershell
flutter run
```

### Para Web:
```powershell
flutter run -d chrome
```

**Deberías ver:**
1. El splash screen con tu imagen al iniciar
2. Tu nuevo icono en el launcher/escritorio

---

## 🔍 Verificar que Funcionó

### Icono:
- **Android:** Mira en el launcher de apps
- **iOS:** Mira en la pantalla de inicio
- **Web:** Mira la pestaña del navegador (favicon)

### Splash:
- **Android/iOS:** Al abrir la app, deberías ver tu splash por 1-2 segundos
- **Web:** Aparece mientras carga la app

---

## 📋 Checklist

- [ ] Crear imagen del icono (1024x1024px PNG) → `assets/icon/app_icon.png`
- [ ] Crear imagen del splash (1242x2688px PNG) → `assets/splash/splash_icon.png`
- [ ] Ejecutar `flutter pub get`
- [ ] Ejecutar `flutter pub run flutter_launcher_icons`
- [ ] Ejecutar `flutter pub run flutter_native_splash:create`
- [ ] Probar la app con `flutter run`

---

## 🎨 Herramientas Útiles para Crear las Imágenes

Si necesitas crear o editar tus imágenes:

**Online:**
- [Canva](https://www.canva.com) - Diseño gráfico fácil
- [Remove.bg](https://remove.bg) - Quitar fondo de imágenes
- [Squoosh](https://squoosh.app) - Optimizar imágenes

**Software:**
- Photoshop / GIMP
- Figma
- Inkscape (para vectores)

---

## ⚠️ Troubleshooting

### Error: "Image not found"
→ Verifica que las imágenes estén exactamente en:
- `assets/icon/app_icon.png`
- `assets/splash/splash_icon.png`

### El icono no se ve:
→ Desinstala la app completamente y vuelve a instalar:
```powershell
flutter clean
flutter run
```

### El splash no aparece:
→ Vuelve a ejecutar:
```powershell
flutter pub run flutter_native_splash:create
flutter clean
flutter run
```

### Imagen del splash se ve estirada:
→ Tu imagen es muy pequeña. Usa una imagen de al menos 1080x1920px

---

## 📚 Recursos

- [Flutter Launcher Icons](https://pub.dev/packages/flutter_launcher_icons)
- [Flutter Native Splash](https://pub.dev/packages/flutter_native_splash)
- [Icon Generator](https://appicon.co/) - Genera todos los tamaños

---

**¿Listo?** 
1. Coloca tus dos imágenes en las carpetas
2. Ejecuta los comandos
3. ¡Disfruta tu app personalizada! 🎉
