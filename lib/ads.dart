import 'package:flutter/foundation.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

/// Bloques de banner de AdMob. Vacíos: se ven anuncios de prueba de Google.
/// Los ID de la app van aparte: AndroidManifest.xml e Info.plist.
const _bannerAndroid = '';
const _bannerIos = '';

const _testAndroid = 'ca-app-pub-3940256099942544/6300978111';
const _testIos = 'ca-app-pub-3940256099942544/2934735716';

abstract final class Ads {
  /// Ya se pueden pedir anuncios. Sin internet o sin permiso, queda en false.
  static final ready = ValueNotifier(false);

  /// En algunos países hay que dejar cambiar el consentimiento.
  static final canChangeConsent = ValueNotifier(false);

  static bool get _supported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  static String get bannerId => defaultTargetPlatform == TargetPlatform.iOS
      ? (_bannerIos.isEmpty ? _testIos : _bannerIos)
      : (_bannerAndroid.isEmpty ? _testAndroid : _bannerAndroid);

  /// Pide el consentimiento donde la ley lo exige y prepara los anuncios.
  static void start() {
    if (!_supported) return;
    ConsentInformation.instance.requestConsentInfoUpdate(
      ConsentRequestParameters(),
      () => _guard(() async {
        await ConsentForm.loadAndShowConsentFormIfRequired((error) {
          if (error != null) debugPrint('Consentimiento: ${error.message}');
        });
        await _prepare();
      }),
      (error) {
        debugPrint('Consentimiento: ${error.message}');
        // Puede valer el permiso que dio en otra ocasión.
        _guard(_prepare);
      },
    );
  }

  static Future<void> _prepare() async {
    final info = ConsentInformation.instance;
    canChangeConsent.value =
        await info.getPrivacyOptionsRequirementStatus() ==
        PrivacyOptionsRequirementStatus.required;
    if (ready.value || !await info.canRequestAds()) return;
    await MobileAds.instance.updateRequestConfiguration(
      // Solo anuncios aptos para todo público.
      RequestConfiguration(maxAdContentRating: MaxAdContentRating.g),
    );
    await MobileAds.instance.initialize();
    ready.value = true;
  }

  static void changeConsent() => _guard(
    () => ConsentForm.showPrivacyOptionsForm((error) {
      if (error != null) debugPrint('Consentimiento: ${error.message}');
    }),
  );

  /// Los anuncios nunca deben impedir jugar.
  static Future<void> _guard(Future<void> Function() action) async {
    try {
      await action();
    } catch (error) {
      debugPrint('Anuncios: $error');
    }
  }
}
