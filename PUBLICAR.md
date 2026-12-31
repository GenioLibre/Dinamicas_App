# Publicar Dinámicas Cristianas

Esta guía reemplaza a las anteriores (`APPSTORE_*`, `PLAYSTORE_*`, `LISTO_PARA_PLAYSTORE` y `GENERAR_KEYSTORE`).

Todo lo que se sube a las tiendas está en `tienda/`: textos en tres idiomas, capturas, ícono y gráfico.

## 1. Para las dos tiendas

### Página de privacidad

1. En GitHub: **Settings > Pages**.
2. En **Source** elige *Deploy from a branch*; rama `main`, carpeta `/docs`. Guarda.
3. En unos minutos abre:
   - Privacidad: `https://geniolibre.github.io/Dinamicas_App/privacidad.html`
   - Soporte: `https://geniolibre.github.io/Dinamicas_App/`

Lee la política completa antes de publicarla. Las preguntas llegan a la pestaña **Issues** del repositorio, que es pública.

### Publicidad (AdMob)

1. Crea la cuenta en [admob.google.com](https://admob.google.com).
2. Agrega dos apps, Android y iPhone. En cada una crea un bloque de tipo **Banner**.
3. Copia los ID en estos lugares:

| ID | Archivo | Se ve así |
|---|---|---|
| App de Android | `android/app/src/main/AndroidManifest.xml` | `ca-app-pub-…~…` |
| App de iPhone | `ios/Runner/Info.plist` | `ca-app-pub-…~…` |
| Banner de Android | `lib/ads.dart`, `_bannerAndroid` | `ca-app-pub-…/…` |
| Banner de iPhone | `lib/ads.dart`, `_bannerIos` | `ca-app-pub-…/…` |

4. En **Privacidad y mensajes** crea el mensaje para Europa. La app ya lo muestra.
5. En **Controles de bloqueo** bloquea apuestas, citas, alcohol y lo que no vaya con la iglesia.

Los ID de Android ya están puestos; faltan los de iPhone. Con `flutter run` salen anuncios de prueba, y con `--release` o desde la tienda salen los reales. **Nunca toques tus propios anuncios reales:** AdMob cierra cuentas por eso.

## 2. App Store (iPhone)

Hace falta una Mac para compilar. Desde Windows se usa una en la nube: Codemagic.

1. Inscríbete en el [Apple Developer Program](https://developer.apple.com/programs/). Cuesta 99 USD al año.
2. En [Identifiers](https://developer.apple.com/account/resources/identifiers/list) registra el App ID `com.dinamicascristianas.app`.
3. En [App Store Connect](https://appstoreconnect.apple.com) crea la app: **Apps > + > Nueva app**, con ese ID e idioma español.
4. En **Usuarios y acceso > Integraciones** crea una clave de API con permiso *App Manager*. El archivo `.p8` se descarga una sola vez: guárdalo y no lo subas a GitHub.
5. En [codemagic.io](https://codemagic.io) entra con GitHub y agrega el repositorio.
6. En **Team settings > Integrations > Developer Portal** agrega la clave con el nombre `dinamicas`.
7. En **Team settings > Code signing identities** genera un certificado *Apple Distribution* y trae el perfil *App Store* de la app. Si no hay perfil, créalo en la página de Apple Developer.
8. Inicia el flujo **iPhone a TestFlight**. Usa `codemagic.yaml`, que ya está listo.
9. Instala **TestFlight** en un iPhone y prueba la app.
10. En App Store Connect llena la ficha y pulsa **Enviar a revisión**.

### Qué responder

| Pregunta | Respuesta |
|---|---|
| Categoría | Juegos > Palabras o Familia |
| Precio | Gratis |
| Categoría "Niños" | **No.** Tiene reglas estrictas para anuncios |
| Clasificación por edad | Contiene publicidad. El bingo no tiene apuestas ni premios |
| Datos que se recogen (por AdMob) | Identificadores, ubicación aproximada, uso, diagnósticos |
| Datos (detalle) | IP, identificador del dispositivo, anuncios vistos, interacciones, rendimiento y errores |
| ¿Rastrea a los usuarios? | **Por confirmar.** Lee la nota de abajo |
| Cuenta de prueba | No hace falta: no hay registro |

**Rastreo:** la app pide anuncios no personalizados y no pide permiso de rastreo. Aun así, hay desarrolladores que avisan de que el SDK de AdMob declara el identificador del dispositivo como rastreo. Si Apple lo considera rastreo, exige mostrar un permiso (App Tracking Transparency), que esta app no tiene. Hay dos salidas: agregar ese permiso, o publicar la primera versión de iPhone sin anuncios.

Compara los datos con la [página de Google para AdMob](https://developers.google.com/admob/ios/privacy/data-disclosure) antes de enviar, porque puede cambiar.

## 3. Google Play (Android)

1. Crea la cuenta en [Play Console](https://play.google.com/console). Cuesta 25 USD, una vez.
2. Crea tu firma, **una sola vez**, desde la carpeta del proyecto:

   ```bash
   keytool -genkey -v -keystore android/key.jks -keyalg RSA -keysize 2048 -validity 10950 -alias cartas_key
   ```

3. Crea `android/key.properties` con tu contraseña:

   ```
   storePassword=TU_CONTRASEÑA
   keyPassword=TU_CONTRASEÑA
   keyAlias=cartas_key
   storeFile=key.jks
   ```

   Guarda una copia de `key.jks` y la contraseña fuera de la computadora. Git ya los ignora.

4. Compila:

   ```bash
   flutter build appbundle --release
   ```

   El archivo queda en `build/app/outputs/bundle/release/app-release.aab`.

5. Crea la app en Play Console y sube ese archivo a **Prueba cerrada**.
6. Si tu cuenta es personal y creada después del 13 de noviembre de 2023, necesitas **12 personas durante 14 días seguidos**. Luego pides pasar a producción.

### Qué responder

| Pregunta | Respuesta |
|---|---|
| ¿Contiene anuncios? | Sí |
| ¿Usa el ID de publicidad? | Sí, para publicidad |
| Edad del público | 13 años o más |
| ¿Apuestas? | No: el bingo no tiene apuestas ni premios |
| Seguridad de los datos | Lo mismo que en la tabla de iPhone |

## 4. Cada versión nueva

Sube el número en `pubspec.yaml`: de `1.0.0+1` a `1.0.1+2`. El número después del `+` nunca se repite.
