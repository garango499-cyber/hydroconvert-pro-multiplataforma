# HydroConvert Pro v1.02 — Paquete Multiplataforma (Android + iPhone + Windows)

- **Versión:** 1.02
- **Fecha de creación:** 17 de diciembre de 2026
- **Creado por:** GUSTAVO PANESSO
- **Anotaciones, fallas o mejoras:** garango499@hotmail.com

Un solo código fuente (`ui/index.html`) genera las 3 versiones sin instalar herramientas pesadas en tu PC:
1. **PWA instalable (Android + iPhone + Web 100% Offline)** vía GitHub Pages.
2. **APK nativo de Android (`HydroConvertPro-v1.02-Android.apk`)** compilado en la nube vía GitHub Actions + Capacitor 7.
3. **Ejecutable Windows (`.exe`)** en modo rápido local (`1_crear_exe_rapido.bat`) o portable único de ~4 MB vía Tauri 2.

---

## Guía rápida: subir a GitHub y obtener Celular (PWA + APK) y Windows (.exe)

### Paso 1: Crear repositorio en GitHub y subir esta carpeta
1. Descomprime este `.zip` en una carpeta limpia (por ejemplo `C:\HydroConvertPro`).
2. Crea un repositorio nuevo en GitHub (por ejemplo `hydroconvert-pro`, **Público** si quieres usar GitHub Pages gratis).
3. Sube todo el contenido de la carpeta (incluyendo `.github/`, `ui/`, `assets/`, `src-tauri/`, `package.json`, `capacitor.config.json`).

### Paso 2: Activar la App para Android y iPhone (PWA Offline)
1. En tu repositorio de GitHub entra a **Settings → Pages**.
2. En **Build and deployment → Source**, elige **GitHub Actions**.
3. Ve a la pestaña **Actions → Publicar PWA (Android + iPhone + Web) → Run workflow**.
4. Al terminar (~30 segundos), abre el enlace `https://TU_USUARIO.github.io/hydroconvert-pro/` en tu celular:
   - **Android (Chrome):** toca el botón **📲 Instalar** arriba a la derecha (o menú `⋮` → *Instalar aplicación*).
   - **iPhone (Safari):** toca el botón **Compartir** → **Añadir a pantalla de inicio**.
5. Listo: funciona **100% sin internet** y guarda tus presets de forma persistente.

### Paso 3: Descargar el instalador `.apk` para Android (opcional / sin internet)
1. En GitHub entra a la pestaña **Actions**.
2. Selecciona **Compilar APK Android (Capacitor)** → **Run workflow**.
3. Espera ~2 a 4 minutos y descarga el archivo **`HydroConvertPro-v1.02-Android-APK`** en la sección *Artifacts* al final de la ejecución.
4. Descomprime y pasa `HydroConvertPro-v1.02-Android.apk` a tu celular (por USB o WhatsApp) e instálalo (acepta *Instalar apps desconocidas* la primera vez).

### Paso 4: Versión Windows (`.exe`)
- **Prueba rápida local (5 seg):** doble clic en `1_crear_exe_rapido.bat`.
- **Portable único `.exe` en la nube:** pestaña **Actions → Compilar HydroConvert Pro (.exe Windows x64) → Run workflow** y descarga el artifact.
