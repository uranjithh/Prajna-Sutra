import 'package:flutter_tts/flutter_tts.dart';

class TTSService {
  static final FlutterTts _tts = FlutterTts();
  static bool _playing = false;
  static Function? onDone;

  static Future<void> init() async {
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(1.0);
    await _tts.setVolume(1.0);
    await _tts.setPitch(1.0);

    _tts.setCompletionHandler(() {
      _playing = false;
      onDone?.call();
    });

    _tts.setErrorHandler((msg) {
      _playing = false;
    });
  }

  static bool get isPlaying => _playing;

  static Future<void> speak(String text, {double speed = 1.0}) async {
    await stop();
    await _tts.setSpeechRate(speed);
    // Clean HTML tags
    final clean = text.replaceAll(RegExp(r'<[^>]*>'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    _playing = true;
    await _tts.speak(clean);
  }

  static Future<void> pause() async {
    await _tts.pause();
    _playing = false;
  }

  static Future<void> resume() async {
    await _tts.speak('');
    _playing = true;
  }

  static Future<void> stop() async {
    await _tts.stop();
    _playing = false;
  }

  static Future<void> setSpeed(double speed) async {
    await _tts.setSpeechRate(speed);
  }
}
