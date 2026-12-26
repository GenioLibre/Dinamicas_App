# ⚙️ Configuración Requerida para App Store

## 🔴 CAMBIO CRÍTICO NECESARIO

Tu Bundle ID actual es: **com.dinamicascristianas.app**

Este NO PUEDE usarse en App Store. Necesitas cambiarlo a un identificador único.

---

## 1️⃣ PASO 1: Crear identificador único

Elige un nombre de dominio que controles o crea uno único:

**Opciones recomendadas:**
- `com.dinamicascristianas.app` (si controlas dinamicascristianas.com)
- `com.iglesia.cartascristianas` (si es de una iglesia)
- `io.github.usuario.cartascristianas` (si usas GitHub)
- `com.tuempresa.cartascristianas` (si tienes empresa)

**Ejemplo que usaremos:**
```
com.dinamicascristianas.app
```

---

## 2️⃣ PASO 2: Actualizar Bundle ID en proyecto

### Opción A: Usando Xcode (Recomendado - DESDE MAC)
1. Abre `ios/Runner.xcworkspace` en Xcode
2. En el panel izquierdo, selecciona "Runner"
3. Tab "Build Settings"
4. Busca "Bundle Identifier" o "PRODUCT_BUNDLE_IDENTIFIER"
5. Cambia a tu nuevo Bundle ID en Debug y Release
6. Guarda (Cmd+S)

### Opción B: Editar manualmente
Necesitas cambiar en `ios/Runner.xcodeproj/project.pbxproj`:

**Línea 371:** 
```
PRODUCT_BUNDLE_IDENTIFIER = com.dinamicascristianas.app;
```
**Cambiar a:**
```
PRODUCT_BUNDLE_IDENTIFIER = com.dinamicascristianas.app;
```

**Línea 550 y 572:** (Cambiar igual)
```
PRODUCT_BUNDLE_IDENTIFIER = com.dinamicascristianas.app;
```

---

## 3️⃣ PASO 3: Registrar Bundle ID en Apple Developer

### IMPORTANTE: Necesitas una cuenta Apple Developer ($99/año)

1. Ve a [Apple Developer Account](https://developer.apple.com/account/)
2. Inicia sesión
3. Vé a: **Certificates, Identifiers & Profiles**
4. Click **"Identifiers"** → Click el **"+"** azul
5. Selecciona **"App IDs"** → Click **"Continue"**
6. Elige **"App"** → Click **"Continue"**
7. Rellena:
   - **Description:** Cartas Cristianas
   - **Bundle ID:** `com.dinamicascristianas.app` (Explicit)
8. **Capabilities:**
   - ✅ Game Center (opcional)
   - ✅ In-App Purchase (si tienes compras)
   - ✅ Push Notifications (si necesitas)
   - Por ahora: selecciona solo lo que necesites
9. Click **"Register"** → **"Done"**

---

## 4️⃣ PASO 4: Crear certificados y provisioning profiles

### 4.1 Distribution Certificate (necesario para publicar)

1. En Developer Account → **Certificates**
2. Click el **"+"** azul
3. Selecciona **"Apple Distribution"** → **"Continue"**
4. Sigue instrucciones para crear Certificate Signing Request (CSR)
   - En Mac: Abre **Keychain Access**
   - **Keychain Access → Certificate Assistant → Request a Certificate from a Certificate Authority**
   - Guarda el archivo
5. Carga el CSR → Click **"Choose File"**
6. Click **"Continue"** → **"Download"**
7. Abre el archivo descargado para agregarlo a Keychain

### 4.2 Provisioning Profile para App Store

1. En Developer Account → **Provisioning Profiles**
2. Click el **"+"** azul
3. Elige **"App Store"** → **"Continue"**
4. Selecciona tu **Bundle ID** → **"Continue"**
5. Selecciona tu **Certificate** → **"Continue"**
6. Dale un nombre: `Cartas Cristianas App Store`
7. Click **"Generate"** → **"Download"**
8. Abre el archivo para agregarlo a Xcode

---

## 5️⃣ PASO 5: Configurar Signing en Xcode

### Desde Xcode (EN TU MAC):

1. Open `ios/Runner.xcworkspace`
2. Selecciona **Runner** (proyecto)
3. Target **Runner** → Tab **Signing & Capabilities**
4. En **Team**, selecciona tu equipo Apple Developer
5. Verifica que **Automatically manage signing** esté activado
6. Bundle ID debe mostrar: `com.dinamicascristianas.app`

---

## 6️⃣ PASO 6: Crear la App en App Store Connect

1. Ve a [App Store Connect](https://appstoreconnect.apple.com)
2. Click **"Apps"** → Click el **"+"** azul → **"New App"**
3. **Create a new app:**
   - **Platform:** iOS
   - **Name:** Cartas Cristianas
   - **Bundle ID:** com.dinamicascristianas.app
   - **SKU:** CARTASCRISTIANAS2026 (o único)
   - **User Access:** Selecciona acceso
4. Click **"Create"**

---

## 7️⃣ PASO 7: Información requerida para App Store

Completa en App Store Connect:

- [ ] **1.1 App Information**
  - Nombre: Cartas Cristianas
  - Subtítulo: (opcional, máx 30 caracteres)
  - Categoría: Games > Card (o la que aplique)
  - Clasificación contenido

- [ ] **1.2 Descripción**
  - Máximo 4000 caracteres
  - Ejemplo:
    > "Juega Bingo Cristiano con amigos. Una nueva forma divertida de aprender sobre la fe."

- [ ] **1.3 Palabras clave**
  - bingo, juego, cristiano, fe (máximo 100 caracteres totales)

- [ ] **1.4 Soporte**
  - URL: (tu website o email)
  - Email: soporte@cartascristianas.app (o tu email)

- [ ] **1.5 Política de privacidad**
  - URL obligatoria: (crea una página con tu política)
  - Ejemplo: https://cartascristianas.app/privacy

---

## 8️⃣ PASO 8: Capturas y Más

- [ ] **Screenshots** (5 máximo)
  - Resolución: 1170x2532 px
  - Formato: PNG/JPG
  - Mostrar principales funciones
  
- [ ] **App Preview** (video opcional)
  - 15-30 segundos
  - Resolución: 1080x1920
  - Demostración visual del juego

---

## ✅ Checklist antes de publicar

```
CONFIGURACIÓN:
- [ ] Bundle ID cambiado de com.example a com.dinamicascristianas.app
- [ ] Bundle ID registrado en Apple Developer
- [ ] Distribution Certificate creado
- [ ] Provisioning Profile para App Store descargado
- [ ] Xcode configurado con equipo y signing
- [ ] flutter clean & flutter pub get ejecutado

APP STORE CONNECT:
- [ ] App creada en App Store Connect
- [ ] Nombre y categoría ingresados
- [ ] Descripción completa
- [ ] URLs de soporte y privacidad
- [ ] Capturas de pantalla (5)
- [ ] Información de contacto
- [ ] Precio: Gratuita o de pago

BUILD:
- [ ] Version actualizada en pubspec.yaml
- [ ] Build generado sin errores: flutter build ipa --release
- [ ] Build subido via Xcode Organizer o Apple Transporter
- [ ] Validación exitosa en App Store Connect

REVIEW:
- [ ] Información de revisión completada
- [ ] Notes for reviewer (si es necesario)
- [ ] Enviado a revisión
```

---

## 📝 Ejemplo de Bundle ID para diferentes casos:

| Caso | Bundle ID |
|------|-----------|
| Personal | `com.nombreapellido.cartascristianas` |
| Iglesia | `com.iglesia.nombre.cartascristianas` |
| Empresa | `com.miempresa.cartascristianas` |
| Dominio | `com.dinamicascristianas.app` |
| GitHub | `io.github.usuario.cartascristianas` |

---

## 🚨 ERRORES COMUNES

**Error:** "Provisioning profile doesn't include the entitlements required"
**Solución:** Recrear el provisioning profile desde Apple Developer

**Error:** "The app bundle cannot be processed"
**Solución:** Verifica que el Bundle ID en proyecto = registrado en Apple Developer

**Error:** "Invalid Provisioning Profile"  
**Solución:** Descargar nuevamente desde Xcode → Preferences → Accounts

---

## 📞 PRÓXIMOS PASOS

1. **Primero:** Obtén cuenta Apple Developer (si no la tienes)
2. **Segundo:** Haz todos estos cambios de configuración
3. **Tercero:** En tu Mac, abre Xcode y completa Signing
4. **Cuarto:** Ejecuta `flutter build ipa --release`
5. **Quinto:** Sube el build a App Store Connect
6. **Sexto:** Rellena información requerida y envía a revisión

¿Tienes cuenta Apple Developer ya? Si no, ve a https://developer.apple.com/programs/
