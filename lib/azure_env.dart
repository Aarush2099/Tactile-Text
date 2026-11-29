/// Azure credentials read at build time.
///
/// `String.fromEnvironment` sees values passed with `--dart-define` (or
/// `--dart-define-from-file` on Flutter versions that support it). A shell
/// `export` is not visible here. Empty keys still compile; the matching
/// Azure call is unauthenticated until a define is set.
class AzureEnv {
  static const String visionKey = String.fromEnvironment('AZURE_VISION_KEY');
  static const String speechKey = String.fromEnvironment('AZURE_SPEECH_KEY');
  static const String ttsKey = String.fromEnvironment('AZURE_TTS_KEY');

  static const String speechRegion = String.fromEnvironment(
    'AZURE_SPEECH_REGION',
    defaultValue: 'eastus',
  );

  static const String visionEndpoint = String.fromEnvironment(
    'AZURE_VISION_ENDPOINT',
    defaultValue:
        'https://brailled.cognitiveservices.azure.com/vision/v3.1/ocr',
  );

  static const String speechEndpoint = String.fromEnvironment(
    'AZURE_SPEECH_ENDPOINT',
    defaultValue:
        'https://eastus.stt.speech.microsoft.com/speech/recognition/conversation/cognitiveservices/v1?language=en-IN',
  );
}
