# 🎮 PUBLICAR EN GOOGLE PLAY STORE - GUÍA COMPLETA

## ✅ REQUISITOS

- ✅ Cuenta Google
- ✅ Tarjeta de crédito ($25 USD pago único)
- ✅ Windows/Mac/Linux (puede hacerse desde cualquier lado)
- ✅ Certificado de firma autofirmado (lo generaremos)

---

## 📋 PASO 1: CAMBIAR APPLICATION ID

Tu ID actual: `com.example.cartas_cristianas` → Necesita cambiar a uno único

### Recomendaciones de Application ID:
- `com.cartascristianas.app` ✅ (si controlas el dominio)
- `com.tucompania.cartascristianas`
- `io.github.usuario.cartascristianas`
- Debe ser único en Google Play Store

**Nota:** No puede haber espacios ni caracteres especiales, solo puntos y letras.

### Dónde cambiar:

#### Archivo 1: `android/app/build.gradle.kts`
```kotlin
defaultConfig {
    applicationId = "com.cartascristianas.app"  // ← CAMBIAR AQUÍ
    minSdk = flutter.minSdkVersion
    targetSdk = flutter.targetSdkVersion
    versionCode = flutter.versionCode
    versionName = flutter.versionName
}
```

#### Archivo 2: `android/app/src/main/AndroidManifest.xml`
```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android"
    package="com.cartascristianas.app">  <!-- CAMBIAR AQUÍ -->
```

---

## 🔐 PASO 2: GENERAR CERTIFICADO DE FIRMA

### En Windows (PowerShell como Administrador):

```powershell
# Navega a tu carpeta del proyecto
cd "d:\Trabajos\Sistemas\Bingo Cristiano\Flutter App\cartas_cristianas"

# Genera el keystore (certificado)
keytool -genkey -v -keystore android/key.jks `
  -keyalg RSA `
  -keysize 2048 `
  -validity 10950 `
  -alias cartas_key

# Responde a las preguntas:
# - Contraseña keystore: [CREA UNA CONTRASEÑA SEGURA] *GUÁRDALA*
# - First and last name: Tu Nombre
# - Organizational unit: Tu Empresa/Iglesia
# - Organization: Nombre Organización
# - City: Ciudad
# - State/Province: Estado/Provincia
# - Country code: US (o tu país)
# - Alias password: [MISMA CONTRASEÑA]
```

**Resultado:** Archivo `android/key.jks` generado ✅

⚠️ **IMPORTANTE:**
- 🔒 Guarda tu contraseña en un lugar seguro
- 📂 NO borres el archivo `key.jks`
- 🚫 NO compartas este archivo o contraseña con nadie

---

## 📝 PASO 3: CONFIGURAR FIRMA EN GRADLE

Crea archivo: `android/key.properties`

```properties
storePassword=TU_CONTRASEÑA_DEL_KEYSTORE
keyPassword=TU_CONTRASEÑA_DEL_KEYSTORE
keyAlias=cartas_key
storeFile=key.jks
```

**IMPORTANTE:** .gitignore ya debe incluir `key.properties` y `key.jks` (NO compartir)

Verifica: `android/.gitignore`
```gitignore
gradle-wrapper.jar
/.gradle
/captures/
/gradlew
/gradlew.bat
!/gradle/wrapper/gradle-wrapper.jar
*.jks
*.p12
key.properties
local.properties
```

---

## 🔨 PASO 4: ACTUALIZAR build.gradle.kts

En `android/app/build.gradle.kts`, en la sección `android {}`, REEMPLAZA:

### ENCONTRAR:
```kotlin
buildTypes {
    release {
        // TODO: Add your own signing config for the release build.
        // Signing with the debug keys for now, so `flutter run --release` works.
        signingConfig = signingConfigs.getByName("debug")
    }
}
```

### CAMBIAR POR:
```kotlin
signingConfigs {
    release {
        keyAlias = System.getenv("KEY_ALIAS") ?: "cartas_key"
        keyPassword = System.getenv("KEY_PASSWORD") ?: ""
        storeFile = file(System.getenv("STORE_FILE") ?: "key.jks")
        storePassword = System.getenv("STORE_PASSWORD") ?: ""
    }
}

buildTypes {
    release {
        signingConfig = signingConfigs.getByName("release")
        
        minifyEnabled false // Cambiar a true si quieres minificar
        proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
    }
}
```

**Alternativa más segura - Carga de key.properties:**

```kotlin
def keystoreProperties = new Properties()
def keystorePropertiesFile = rootProject.file('key.properties')
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(new FileInputStream(keystorePropertiesFile))
}

signingConfigs {
    release {
        keyAlias keystoreProperties['keyAlias']
        keyPassword keystoreProperties['keyPassword']
        storeFile file(keystoreProperties['storeFile'])
        storePassword keystoreProperties['storePassword']
    }
}
```

---

## 🏗️ PASO 5: GENERAR BUILD

### Opción A: Generar AAB (RECOMENDADO para PlayStore)

```powershell
# Limpia compilaciones anteriores
flutter clean

# Obtiene dependencias
flutter pub get

# Genera el App Bundle
flutter build appbundle --release

# Resultado: build/app/outputs/bundle/release/app-release.aab
```

✅ **AAB es requerido para nuevas apps en PlayStore**

### Opción B: Generar APK (alternativa)

```powershell
flutter build apk --release --split-per-abi

# Resultado: build/app/outputs/apk/release/
#   - app-armeabi-v7a-release.apk
#   - app-arm64-v8a-release.apk
#   - app-x86_64-release.apk
```

---

## 📱 PASO 6: CREAR APP EN GOOGLE PLAY CONSOLE

### 6.1 Crear Cuenta en Google Play Console

1. Ve a https://play.google.com/console
2. Ingresa con tu cuenta Google
3. Acepta los términos
4. Paga los $25 USD (pago único)

### 6.2 Crear Nueva App

1. Click **"Create app"** (botón azul)
2. Rellena:
   - **App name:** Cartas Cristianas
   - **Default language:** Spanish (Español)
   - **App or game:** Game (o Application)
   - **Free or paid:** Free
   - Acepta términos y políticas
3. Click **"Create app"**

---

## 📋 PASO 7: INFORMACIÓN DE LA APP

### En Google Play Console, completa:

#### 1. **App Details**
- [ ] **Title:** Cartas Cristianas
- [ ] **Short description:** (80 caracteres máximo)
  - "Juega Bingo Cristiano con amigos"
- [ ] **Full description:** (4000 caracteres máximo)
  ```
  Juega Bingo Cristiano, una forma divertida de aprender sobre la fe.
  
  Características:
  - Juego multijugador
  - Cartas cristianas
  - Narrador automático
  - Interfaz intuativa
  - ¡Para toda la familia!
  
  Perfecto para grupos, iglesias y reuniones familiares.
  ```
- [ ] **Developer contact info:** Tu email
- [ ] **Support email:** Tu email
- [ ] **Support website:** (opcional)
- [ ] **Privacy policy URL:** Requerida si usas internet
  - Crea una página simple: https://tu-sitio.com/privacy

#### 2. **Graphics & Screenshots**
- [ ] **App icon:** 512x512 PNG (sin bordes redondeados)
- [ ] **Feature graphic:** 1024x500 PNG
- [ ] **Screenshots:** (mínimo 2, máximo 8)
  - Tamaño: 1080x1920 (o tu resolución)
  - Mostrar gameplay principal
  - Texto en las imágenes ayuda (títulos, funciones)
- [ ] **Video preview:** (opcional, 15-30 seg)

#### 3. **Content Rating**
- Completa el cuestionario de contenido
- Responde honestamente (violencia, lenguaje, etc.)
- Genera clasificación

#### 4. **Category & Contacts**
- **Category:** Games > Card
- **Contact type:** Developer
- **Nombre, email, teléfono**

---

## 🚀 PASO 8: CREAR RELEASE (SUBIR APP)

### En Google Play Console:

1. Izquierda → **"Releases"** (Testing)
2. Click **"Create new release"** bajo "Production"
3. Click **"Browse files"**
4. Selecciona: `build/app/outputs/bundle/release/app-release.aab`
5. Click **"Upload"** (espera a que suba)
6. Rellena:
   - **Version number:** 1.0.0 (debe coincidir con pubspec.yaml)
   - **Release notes:** "Versión inicial"
7. Click **"Save"**
8. Click **"Review release"**

---

## ✅ PASO 9: REVISIÓN ANTES DE PUBLICAR

Verifica que todas las secciones tengan ✅:

```
CHECKLIST PLAYSTORE:
- [ ] App name y descripción
- [ ] Screenshots (2-8)
- [ ] App icon (512x512)
- [ ] Feature graphic (1024x500)
- [ ] Privacy policy URL
- [ ] Content rating completado
- [ ] Categoría seleccionada
- [ ] Email de soporte
- [ ] Build (AAB) subido
- [ ] Version number correcto
- [ ] Release notes completados
- [ ] Ningún warning rojo ⚠️
```

**Si todo está ✅, verás el botón verde "Submit"**

---

## 🎉 PASO 10: PUBLICAR

1. Lee los términos de PlayStore
2. Click **"Submit"**
3. ¡Validación automática iniciada! ✅

### Tiempos de revisión:
- ⚡ 30 min - 2 horas: Validación automática
- 📋 24-48 horas: Si requiere revisión manual
- 🎊 Si todo OK → **Publicada en PlayStore**

---

## 📝 VERSIONAMIENTO FUTURO

Cada vez que actualices:

### 1. Aumenta la versión en `pubspec.yaml`:
```yaml
version: 1.0.1+2  # major.minor.patch+buildNumber
```

### 2. Genera nuevo build:
```powershell
flutter clean
flutter pub get
flutter build appbundle --release
```

### 3. En PlayStore:
- Nuevo Release
- Sube nuevo AAB
- Incrementa Version Number
- Escribe Release Notes
- Submit

---

## 🔍 POSIBLES PROBLEMAS

| Problema | Solución |
|----------|----------|
| Error al generar build | `flutter clean` + `flutter pub get` |
| Signature not valid | Verifica contraseña en key.properties |
| App icon rechazada | Redimensiona a exactamente 512x512 |
| Privacy policy requerida | Crea página HTML simple o usa privacypolicies.com |

---

## 💡 CONSEJOS

✅ **Haz:**
- Prueba el APK antes de subir
- Toma buenos screenshots
- Describe bien la app
- Incluye privacy policy
- Usa descripciones claras

❌ **Evita:**
- Cambiar el Application ID después de publicar
- Usar imágenes de baja calidad
- Prometer funciones que no tienes
- Violar políticas de PlayStore (spam, contenido adulto, etc.)

---

## 🔗 RECURSOS ÚTILES

- 📚 [Documentación Flutter Publishing](https://flutter.dev/docs/deployment/android)
- 📗 [Google Play Console Help](https://support.google.com/googleplay/android-developer)
- 🖼️ [Design Guidelines](https://play.google.com/console/about/gplaybestpractices)
- 📋 [Política PlayStore](https://play.google.com/about/storelisting-policies/)

---

## ⏭️ PRÓXIMOS PASOS

1. ✏️ Decide tu Application ID (ej: com.cartascristianas.app)
2. 🔐 Genera certificado y key.properties
3. 🔨 Actualiza build.gradle.kts con la firma
4. 🏗️ Genera build: `flutter build appbundle --release`
5. 📱 Crea app en PlayStore Console
6. 📋 Completa información requerida
7. 📤 Sube el AAB
8. ✅ Publica

¿Necesitas ayuda con algún paso específico?
