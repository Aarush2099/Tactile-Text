import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

/// Minimal Azure text-to-speech client (replaces the abandoned tts_azure
/// package, which never supported null safety).
///
/// Sends SSML to the regional REST endpoint and plays the returned WAV.
class TTSAzure {
  TTSAzure(this._subscriptionKey, this._region);

  final String _subscriptionKey;
  final String _region;
  final AudioPlayer _audioPlayer = AudioPlayer();

  static String _escape(String s) => s
      .replaceAll('&', '&amp;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;')
      .replaceAll('"', '&quot;')
      .replaceAll("'", '&apos;');

  Future<void> speak(String text, String lang, String voiceName) async {
    if (text.trim().isEmpty || _subscriptionKey.isEmpty) return;
    final ssml =
        "<speak version='1.0' xml:lang='${_escape(lang)}'>"
        "<voice xml:lang='${_escape(lang)}' name='${_escape(voiceName)}'>"
        '${_escape(text)}</voice></speak>';
    final response = await http.post(
      Uri.parse(
        'https://$_region.tts.speech.microsoft.com/cognitiveservices/v1',
      ),
      headers: {
        'Ocp-Apim-Subscription-Key': _subscriptionKey,
        'Content-Type': 'application/ssml+xml',
        'X-Microsoft-OutputFormat': 'riff-24khz-16bit-mono-pcm',
        'User-Agent': 'TactileText',
      },
      body: ssml,
    );
    if (response.statusCode != 200) {
      throw HttpException('Azure TTS failed: HTTP ${response.statusCode}');
    }
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/tts.wav');
    await file.writeAsBytes(response.bodyBytes);
    await _audioPlayer.play(DeviceFileSource(file.path));
  }

  Future<void> stop() => _audioPlayer.stop();
}
