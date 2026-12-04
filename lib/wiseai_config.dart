import 'package:flutter/foundation.dart';

/// Base configuration class for WiseAI SDK operations.
@immutable
abstract class WiseAIConfig {
  final String apiToken;
  final String apiURL;
  final String language;
  final Map<String, String>? extraParam;

  const WiseAIConfig({
    required this.apiToken,
    required this.apiURL,
    this.language = 'EN',
    this.extraParam,
  });
}

// ============================================================================
// MyKad eKYC Configurations
// ============================================================================

/// Base MyKad eKYC configuration.
@immutable
abstract class MyKadEkycConfig extends WiseAIConfig {
  const MyKadEkycConfig({
    required super.apiToken,
    required super.apiURL,
    super.language = 'EN',
    super.extraParam,
  });
}

/// MyKad eKYC configuration for Android.
@immutable
class AndroidMyKadEkycConfig extends MyKadEkycConfig {
  final bool isEncrypt;
  final bool isExportFace;
  final bool isExportDoc;
  final bool isActiveLiveness;

  /// Use the 2026 New MyKad flow (sends ID_TYPE = MYKAD_2026).
  final bool isMykad2026;

  const AndroidMyKadEkycConfig({
    required super.apiToken,
    required super.apiURL,
    super.language = 'EN',
    super.extraParam,
    this.isEncrypt = false,
    this.isExportFace = true,
    this.isExportDoc = false,
    this.isActiveLiveness = false,
    this.isMykad2026 = false,
  });

  AndroidMyKadEkycConfig copyWith({
    String? apiToken,
    String? apiURL,
    String? language,
    Map<String, String>? extraParam,
    bool? isEncrypt,
    bool? isExportFace,
    bool? isExportDoc,
    bool? isActiveLiveness,
    bool? isMykad2026,
  }) {
    return AndroidMyKadEkycConfig(
      apiToken: apiToken ?? this.apiToken,
      apiURL: apiURL ?? this.apiURL,
      language: language ?? this.language,
      extraParam: extraParam ?? this.extraParam,
      isEncrypt: isEncrypt ?? this.isEncrypt,
      isExportFace: isExportFace ?? this.isExportFace,
      isExportDoc: isExportDoc ?? this.isExportDoc,
      isActiveLiveness: isActiveLiveness ?? this.isActiveLiveness,
      isMykad2026: isMykad2026 ?? this.isMykad2026,
    );
  }
}

/// MyKad eKYC configuration for iOS.
@immutable
class IosMyKadEkycConfig extends MyKadEkycConfig {
  final bool isEncrypt;
  final bool isExportFace;
  final bool isExportDoc;
  final bool isActiveLiveness;

  /// Use the 2026 New MyKad flow (calls performNewMykadEkyc).
  final bool isMykad2026;

  const IosMyKadEkycConfig({
    required super.apiToken,
    required super.apiURL,
    super.language = 'EN',
    super.extraParam,
    this.isEncrypt = false,
    this.isExportFace = true,
    this.isExportDoc = false,
    this.isActiveLiveness = false,
    this.isMykad2026 = false,
  });

  IosMyKadEkycConfig copyWith({
    String? apiToken,
    String? apiURL,
    String? language,
    Map<String, String>? extraParam,
    bool? isEncrypt,
    bool? isExportFace,
    bool? isExportDoc,
    bool? isActiveLiveness,
    bool? isMykad2026,
  }) {
    return IosMyKadEkycConfig(
      apiToken: apiToken ?? this.apiToken,
      apiURL: apiURL ?? this.apiURL,
      language: language ?? this.language,
      extraParam: extraParam ?? this.extraParam,
      isEncrypt: isEncrypt ?? this.isEncrypt,
      isExportFace: isExportFace ?? this.isExportFace,
      isExportDoc: isExportDoc ?? this.isExportDoc,
      isActiveLiveness: isActiveLiveness ?? this.isActiveLiveness,
      isMykad2026: isMykad2026 ?? this.isMykad2026,
    );
  }
}

// ============================================================================
// Passport eKYC Configurations
// ============================================================================

/// Base Passport eKYC configuration.
@immutable
abstract class PassportEkycConfig extends WiseAIConfig {
  const PassportEkycConfig({
    required super.apiToken,
    required super.apiURL,
    super.language = 'EN',
    super.extraParam,
  });
}

/// Passport eKYC configuration for Android.
///
/// [isNFC] picks the SDK activity:
/// - `false` → `Ekyc` with `ID_TYPE = PASSPORT` (OCR + face).
/// - `true`  → `PassportNFCEkyc` (OCR + NFC chip read + face).
@immutable
class AndroidPassportEkycConfig extends PassportEkycConfig {
  final bool isNFC;

  /// Let the user skip the NFC step if the chip read fails or times out.
  /// Only used when [isNFC] is `true`.
  final bool isNFCSkippable;

  /// NFC chip-read timeout in seconds. Only used when [isNFC] is `true`.
  final int nfcTimeoutSeconds;

  final bool isEncrypt;
  final bool isExportFace;
  final bool isActiveLiveness;

  const AndroidPassportEkycConfig({
    required super.apiToken,
    required super.apiURL,
    super.language = 'EN',
    super.extraParam,
    this.isNFC = false,
    this.isNFCSkippable = false,
    this.nfcTimeoutSeconds = 15,
    this.isEncrypt = false,
    this.isExportFace = true,
    this.isActiveLiveness = false,
  });

  AndroidPassportEkycConfig copyWith({
    String? apiToken,
    String? apiURL,
    String? language,
    Map<String, String>? extraParam,
    bool? isNFC,
    bool? isNFCSkippable,
    int? nfcTimeoutSeconds,
    bool? isEncrypt,
    bool? isExportFace,
    bool? isActiveLiveness,
  }) {
    return AndroidPassportEkycConfig(
      apiToken: apiToken ?? this.apiToken,
      apiURL: apiURL ?? this.apiURL,
      language: language ?? this.language,
      extraParam: extraParam ?? this.extraParam,
      isNFC: isNFC ?? this.isNFC,
      isNFCSkippable: isNFCSkippable ?? this.isNFCSkippable,
      nfcTimeoutSeconds: nfcTimeoutSeconds ?? this.nfcTimeoutSeconds,
      isEncrypt: isEncrypt ?? this.isEncrypt,
      isExportFace: isExportFace ?? this.isExportFace,
      isActiveLiveness: isActiveLiveness ?? this.isActiveLiveness,
    );
  }
}

/// Passport eKYC configuration for iOS.
///
/// Maps to `WiseAiApp.performPassportEkyc(...)`; [isNFC] toggles the NFC
/// chip-read step.
@immutable
class IosPassportEkycConfig extends PassportEkycConfig {
  final bool isNFC;

  /// Let the user skip the NFC step. Only used when [isNFC] is `true`.
  final bool isNFCSkippable;

  final bool isEncrypt;
  final bool isExportDoc;
  final bool isExportFace;
  final bool isActiveLiveness;

  const IosPassportEkycConfig({
    required super.apiToken,
    required super.apiURL,
    super.language = 'EN',
    super.extraParam,
    this.isNFC = false,
    this.isNFCSkippable = false,
    this.isEncrypt = false,
    this.isExportDoc = false,
    this.isExportFace = true,
    this.isActiveLiveness = false,
  });

  IosPassportEkycConfig copyWith({
    String? apiToken,
    String? apiURL,
    String? language,
    Map<String, String>? extraParam,
    bool? isNFC,
    bool? isNFCSkippable,
    bool? isEncrypt,
    bool? isExportDoc,
    bool? isExportFace,
    bool? isActiveLiveness,
  }) {
    return IosPassportEkycConfig(
      apiToken: apiToken ?? this.apiToken,
      apiURL: apiURL ?? this.apiURL,
      language: language ?? this.language,
      extraParam: extraParam ?? this.extraParam,
      isNFC: isNFC ?? this.isNFC,
      isNFCSkippable: isNFCSkippable ?? this.isNFCSkippable,
      isEncrypt: isEncrypt ?? this.isEncrypt,
      isExportDoc: isExportDoc ?? this.isExportDoc,
      isExportFace: isExportFace ?? this.isExportFace,
      isActiveLiveness: isActiveLiveness ?? this.isActiveLiveness,
    );
  }
}

// ============================================================================
// Face Verify Configurations
// ============================================================================

/// Base Face Verify configuration.
@immutable
abstract class FaceVerifyConfig extends WiseAIConfig {
  final Uint8List faceImageBytes;

  const FaceVerifyConfig({
    required super.apiToken,
    required super.apiURL,
    required this.faceImageBytes,
    super.language = 'EN',
  });
}

/// Face Verify configuration for Android.
@immutable
class AndroidFaceVerifyConfig extends FaceVerifyConfig {
  final bool isExportFace;
  final bool isActiveLiveness;
  final bool isEncrypt;

  const AndroidFaceVerifyConfig({
    required super.apiToken,
    required super.apiURL,
    required super.faceImageBytes,
    super.language = 'EN',
    this.isExportFace = false,
    this.isActiveLiveness = false,
    this.isEncrypt = false,
  });

  AndroidFaceVerifyConfig copyWith({
    String? apiToken,
    String? apiURL,
    String? language,
    Uint8List? faceImageBytes,
    bool? isExportFace,
    bool? isActiveLiveness,
    bool? isEncrypt,
  }) {
    return AndroidFaceVerifyConfig(
      apiToken: apiToken ?? this.apiToken,
      apiURL: apiURL ?? this.apiURL,
      language: language ?? this.language,
      faceImageBytes: faceImageBytes ?? this.faceImageBytes,
      isExportFace: isExportFace ?? this.isExportFace,
      isActiveLiveness: isActiveLiveness ?? this.isActiveLiveness,
      isEncrypt: isEncrypt ?? this.isEncrypt,
    );
  }
}

/// Face Verify configuration for iOS.
@immutable
class IosFaceVerifyConfig extends FaceVerifyConfig {
  final bool isExportFace;
  final bool isActiveLiveness;
  final bool isEncrypt;

  const IosFaceVerifyConfig({
    required super.apiToken,
    required super.apiURL,
    required super.faceImageBytes,
    super.language = 'EN',
    this.isExportFace = false,
    this.isActiveLiveness = false,
    this.isEncrypt = false,
  });

  IosFaceVerifyConfig copyWith({
    String? apiToken,
    String? apiURL,
    String? language,
    Uint8List? faceImageBytes,
    bool? isExportFace,
    bool? isActiveLiveness,
    bool? isEncrypt,
  }) {
    return IosFaceVerifyConfig(
      apiToken: apiToken ?? this.apiToken,
      apiURL: apiURL ?? this.apiURL,
      language: language ?? this.language,
      faceImageBytes: faceImageBytes ?? this.faceImageBytes,
      isExportFace: isExportFace ?? this.isExportFace,
      isActiveLiveness: isActiveLiveness ?? this.isActiveLiveness,
      isEncrypt: isEncrypt ?? this.isEncrypt,
    );
  }
}
