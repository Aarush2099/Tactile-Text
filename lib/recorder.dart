import 'dart:io';

import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';

class record extends StatefulWidget {
  const record({super.key});

  @override
  State<record> createState() => _recordState();
}

class _recordState extends State<record> {
  bool isRecord = false;
  final AudioRecorder recorder = AudioRecorder();

  Future<void> startRecording() async {
    if (!await recorder.hasPermission()) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Microphone permission is needed')),
      );
      return;
    }
    final String formattedDate = DateFormat('yyyy-MM-dd_HH-mm-ss')
        .format(DateTime.now());
    final Directory audioDir = await getApplicationSupportDirectory();
    // Azure short-audio speech recognition expects 16 kHz mono PCM WAV.
    await recorder.start(
      const RecordConfig(
        encoder: AudioEncoder.wav,
        sampleRate: 16000,
        numChannels: 1,
      ),
      path: '${audioDir.path}/$formattedDate.wav',
    );
    setState(() => isRecord = true);
  }

  Future<void> stopRecording() async {
    final String? path = await recorder.stop();
    if (!mounted) return;
    Navigator.pop(context, path == null ? null : File(path));
  }

  @override
  void dispose() {
    recorder.dispose();
    super.dispose();
  }

  Widget _bigButton(String label, VoidCallback onPressed) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: SizedBox(
        width: MediaQuery.of(context).size.width * 0.5,
        height: MediaQuery.of(context).size.height * 0.3,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(elevation: 30.0),
          onPressed: onPressed,
          child: Text(label, textScaler: const TextScaler.linear(3)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Record Audio"), centerTitle: true),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              isRecord
                  ? _bigButton("Stop", stopRecording)
                  : _bigButton("Record", startRecording),
            ],
          ),
        ],
      ),
    );
  }
}
