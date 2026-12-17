# TactileText

Flutter app that converts typed text, speech, or photographed print into Braille and audio, with Bluetooth support for a companion tactile display. Aimed at making digital Braille more affordable.

The home screen title in the app is **Brailled**. The pubspec package name is `tactile_text`.

## What is in this repository

This repository is the Flutter application:

- `lib/` — Dart UI and conversion code
- `android/` — Android runner
- `ios/` — iOS runner

There is no firmware directory. Arduino sketches and other companion-display hardware files are not in this tree. [ARCHITECTURE.md](ARCHITECTURE.md) and [INSTALLATION.md](INSTALLATION.md) discuss a possible companion display; treat those hardware sections as design notes, not as files you can build from here.

`lib/texttobraille` is currently an empty file. Braille lookup tables (`brailles`, `asciicodes`, and `dotcodes`) are inline in `lib/home.dart`, `lib/bluetoothsettings.dart`, and `lib/ocr.dart`.

## Features in the Dart sources

- **Text input** on the home screen text tab (`lib/home.dart`)
- **OCR** of a camera or gallery image through Azure Computer Vision (`lib/home.dart`, `lib/ocr.dart`, `lib/bluetoothsettings.dart`)
- **Recorder and speech**: `lib/recorder.dart` records a WAV file; `lib/home.dart` sends that audio to Azure speech recognition and plays Azure text-to-speech audio through `lib/azure_tts.dart` (`lib/ocr.dart` also uses `TTSAzure` from `lib/azure_tts.dart`)
- **File open and save**: name a text file, pick a saved name, and store entries with Hive (`lib/SaveTextFile.dart`, `lib/openTextFile.dart`, `lib/selectAndOpen.dart`, `lib/home.dart`)
- **Bluetooth settings**: enable Bluetooth, list bonded devices, connect, and write a line over `flutter_bluetooth_serial_plus` (`lib/home.dart`, `lib/bluetoothsettings.dart`)
- **Home UI**: three tabs (camera, text, microphone) with Braille / Text / Speech toggles (`lib/home.dart`)

When the Braille toggle is selected, the app maps characters through those tables and sends an 8-character string of `0` and `1`, plus a newline, over the open Bluetooth connection (`_sendBinary` in `lib/home.dart`).

The Dart code is null-safe and targets Dart 3.13+ / Flutter 3.47+ (`flutter analyze` is clean). The Android and iOS project folders still date from Flutter 1.x and need regenerating before a device build.

Azure subscription keys are not stored in source. `lib/azure_env.dart` reads `AZURE_VISION_KEY` (Computer Vision OCR), `AZURE_SPEECH_KEY` (speech-to-text), and `AZURE_TTS_KEY` (text-to-speech) from `--dart-define`. Setup is in [INSTALLATION.md](INSTALLATION.md).

## Getting started

```bash
git clone https://github.com/Aarush2099/Tactile-Text.git
cd Tactile-Text
flutter pub get
flutter run \
  --dart-define=AZURE_VISION_KEY=your-computer-vision-key \
  --dart-define=AZURE_SPEECH_KEY=your-speech-to-text-key \
  --dart-define=AZURE_TTS_KEY=your-text-to-speech-key
```

Setup notes: [INSTALLATION.md](INSTALLATION.md). Design write-up: [ARCHITECTURE.md](ARCHITECTURE.md). Planning notes: [ROADMAP.md](ROADMAP.md). Dates, user counts, accuracy figures, and compliance claims in the roadmap are not measurements from this repository.

## Project layout

```
Tactile-Text/
├── lib/
│   ├── main.dart
│   ├── azure_env.dart
│   ├── home.dart
│   ├── bluetoothsettings.dart
│   ├── ocr.dart
│   ├── recorder.dart
│   ├── openTextFile.dart
│   ├── selectAndOpen.dart
│   ├── SaveTextFile.dart
│   ├── texttobraille          # empty file
│   └── assets/text.jpg
├── android/
├── ios/
├── pubspec.yaml
├── ARCHITECTURE.md
├── INSTALLATION.md
├── ROADMAP.md
├── CONTRIBUTING.md
├── CODE_OF_CONDUCT.md
└── LICENSE
```

## Goals

Make digital Braille more affordable by turning typed text, photographed print, and speech into Braille patterns and audio, and by speaking Bluetooth to a companion tactile display. Cost, recognition accuracy, WCAG conformance, and user-study results are not measured in this repository.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) and [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).

Issues: https://github.com/Aarush2099/Tactile-Text/issues

## License

[MIT License](LICENSE). Copyright (c) 2026 TactileText Project.

## Disclaimer

This project is aimed at assistive use. People who deploy it are responsible for testing it in their own setting before relying on it for education or other critical access.
