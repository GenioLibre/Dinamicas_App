# ✅ CHECKLIST - PUBLICAR EN PLAYSTORE

## 📋 RESUMEN RÁPIDO

Tu Application ID ha sido cambiado a: **`com.dinamicascristianas.app`** ✅

```
ESTADO ACTUAL:
✅ Application ID actualizado en build.gradle.kts
✅ Signing configurado en build.gradle.kts
✅ key.properties creado (plantilla)
✅ GENERAR_KEYSTORE.md listo
✅ Script build_playstore.ps1 listo
⏳ TODO LO DEMÁS
```

---

## 🚀 PASOS A SEGUIR (EN ORDEN)

### ✅ PASO 1: GENERAR CERTIFICADO DE FIRMA
**Archivo:** [GENERAR_KEYSTORE.md](../GENERAR_KEYSTORE.md)

```powershell
# Abre PowerShell como ADMINISTRADOR y ejecuta:
cd "d:\Trabajos\Sistemas\Bingo Cristiano\Flutter App\cartas_cristianas"

keytool -genkey -v -keystore android/key.jks -keyalg RSA -keysize 2048 -validity 10950 -alias cartas_key
```

**Qué necesitas:**
- Una contraseña segura (mínimo 6 caracteres) - **GUÁRDALA**
- Información personal (nombre, ciudad, país, etc.)

**Resultado:** Archivo `android/key.jks` ✅

---

### ✅ PASO 2: CONFIGURAR CONTRASEÑA EN key.properties

**Archivo:** `android/key.properties`

```properties
storePassword=TU_CONTRASEÑA_DEL_KEYSTORE  ← Reemplaza
keyPassword=TU_CONTRASEÑA_DEL_KEYSTORE    ← Reemplaza
keyAlias=cartas_key
storeFile=key.jks
```

**Guarda el archivo** (Ctrl+S)

---

### ✅ PASO 3: GENERAR BUILD (OPCIÓN AUTOMÁTICA)

**Ejecuta el script** (PowerShell como ADMINISTRADOR):

```powershell
cd "d:\Trabajos\Sistemas\Bingo Cristiano\Flutter App\cartas_cristianas"

# PowerShell puede bloquear scripts, si pasa:
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

# Ahora ejecuta:
.\build_playstore.ps1
```

**O MANUALMENTE:**

```powershell
flutter clean
flutter pub get
flutter build appbundle --release
```

**Resultado:** Archivo `build/app/outputs/bundle/release/app-release.aab` ✅

⏱️ **Tiempo:** 2-5 minutos

---

### 📱 PASO 4: CREAR APP EN GOOGLE PLAY CONSOLE

1. Ve a: https://play.google.com/console
2. Inicia sesión con tu cuenta Google
3. **Paga $25 USD** (pago único, acceso permanente)
4. Click **"Create app"**
5. Rellena:
   - **App name:** Cartas Cristianas
   - **Default language:** Spanish (Español)
   - **App or game:** Game
   - **Free or paid:** Free

**Resultado:** App creada en PlayStore ✅

---

### 📋 PASO 5: COMPLETAR INFORMACIÓN DE LA APP

**Campos requeridos:**
- [ ] **Title:** Cartas Cristianas
- [ ] **Description:** Descripción clara del juego
- [ ] **Screenshots:** Mínimo 2 imágenes (1080x1920)
- [ ] **Icon:** 512x512 PNG
- [ ] **Feature Graphic:** 1024x500 PNG (opcional pero recomendado)
- [ ] **Privacy Policy URL:** (Puedes crear una simple en Google Docs)
- [ ] **Email de soporte:** Tu email
- [ ] **Categoría:** Games > Card

✅ **Nota:** Consulta [PLAYSTORE_PUBLISH.md](./PLAYSTORE_PUBLISH.md) para más detalles

---

### 📤 PASO 6: SUBIR APP BUNDLE

1. En Google Play Console, ve a **"Releases"** → **"Production"**
2. Click **"Create new release"**
3. Click **"Browse files"**
4. Selecciona: `build/app/outputs/bundle/release/app-release.aab`
5. Espera a que suba (puede tardar 1-2 minutos)
6. Rellena **Release notes:** "Versión inicial" (o descripción de cambios)
7. Click **"Save"**

**Resultado:** Build subido a PlayStore ✅

---

### 🎯 PASO 7: VALIDACIÓN Y PUBLICACIÓN

1. Click **"Review release"**
2. Verifica que no hay errores (❌ rojo = error, ⚠️ amarillo = advertencia)
3. Si todo está ✅ verde, click **"Submit"**

**Tiempos:**
- ⚡ 30 min - 2 horas: Validación automática de Google
- 📋 24-48 horas: Revisión manual (si es necesaria)
- 🎊 Si aprueba: **¡Tu app está en PlayStore!**

---

## 📝 INFORMACIÓN ÚTIL

### Versión de tu app
**Archivo:** `pubspec.yaml`
```yaml
version: 1.0.0+1
```
- **1.0.0** = Version visible a usuarios
- **+1** = Build number interno (incrementar con cada build)

**Ejemplo de progresión:**
```
1.0.0+1  → Primera release
1.0.1+2  → Bug fix (1.0.1) y nuevo build (2)
1.1.0+3  → Nuevas features (1.1.0) y nuevo build (3)
2.0.0+4  → Actualización mayor (2.0.0) y nuevo build (4)
```

### Bundle ID de tu app
**Archivo:** `android/app/build.gradle.kts`
```kotlin
applicationId = "com.dinamicascristianas.app"
```

⚠️ **IMPORTANTE:** No puedes cambiar esto después de publicar

---

## 🚫 PROBLEMAS COMUNES

| Problema | Solución |
|----------|----------|
| **"keytool: command not found"** | Java no está instalado. Descarga desde https://www.oracle.com/java/technologies/downloads/ |
| **"Invalid keystore format"** | Contraseña incorrecta en key.properties |
| **"Build failed"** | Ejecuta `flutter clean` y `flutter pub get` |
| **"App icon rejected"** | Icon debe ser 512x512 PNG sin bordes redondeados |
| **"Privacy policy required"** | Añade URL en Google Play Console |

---

## 💾 ARCHIVOS IMPORTANTES

```
📂 Tu Proyecto
├── 📄 pubspec.yaml (versión de la app)
├── 📄 PLAYSTORE_PUBLISH.md (guía detallada)
├── 📄 GENERAR_KEYSTORE.md (instrucciones de certificado)
├── 📄 build_playstore.ps1 (script automático)
├── 📂 android/
│   ├── 📄 app/build.gradle.kts (configuración Android)
│   ├── 🔐 key.jks (certificado - NO COMPARTIR)
│   └── 🔐 key.properties (contraseñas - NO COMPARTIR)
└── 📂 build/
    └── 📂 app/outputs/bundle/release/
        └── 📄 app-release.aab (tu app lista para PlayStore)
```

---

## ✅ CHECKLIST FINAL

Antes de publicar, verifica:

```
DESARROLLO:
- [ ] Version en pubspec.yaml actualizada
- [ ] La app se abre sin errores
- [ ] Has probado las funciones principales
- [ ] No hay warnings en la consola

CERTIFICADO:
- [ ] key.jks existe en android/
- [ ] key.properties tiene contraseña correcta
- [ ] Ambos archivos están en .gitignore

BUILD:
- [ ] flutter clean ejecutado
- [ ] flutter pub get ejecutado
- [ ] flutter build appbundle --release exitoso
- [ ] app-release.aab existe

PLAYSTORE:
- [ ] Cuenta Google y $25 USD pagado
- [ ] App creada en Google Play Console
- [ ] Título y descripción completos
- [ ] Screenshots subidas (2+ imágenes)
- [ ] App icon y feature graphic
- [ ] Privacy policy URL añadida
- [ ] Email de soporte ingresado
- [ ] Categoría seleccionada
- [ ] AAB subido exitosamente
- [ ] Version number en PlayStore = versión en pubspec.yaml

PUBLICACIÓN:
- [ ] Release notes completados
- [ ] Ningún error rojo en validación
- [ ] Enviado a revisión de Google
```

---

## 🎉 LISTO PARA EMPEZAR

¿Cuál es tu próximo paso?

1. **Generar certificado:** Ejecuta instrucciones en [GENERAR_KEYSTORE.md](../GENERAR_KEYSTORE.md)
2. **Build automático:** Ejecuta `build_playstore.ps1`
3. **Subir a PlayStore:** Consulta [PLAYSTORE_PUBLISH.md](./PLAYSTORE_PUBLISH.md)

---

## 📞 RECURSOS

- 📚 [Flutter Docs - Android](https://flutter.dev/docs/deployment/android)
- 🏪 [Google Play Console](https://play.google.com/console)
- 📋 [Política PlayStore](https://play.google.com/about/android-app-quality-requirements.html)
- 🔑 [Keytool Documentation](https://docs.oracle.com/javase/tutorial/security/toolfilex/)

¡Buena suerte! 🚀
