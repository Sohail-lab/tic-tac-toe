import 'package:audioplayers/audioplayers.dart';
import 'package:rxdart/rxdart.dart';

class SoundService {
  final BehaviorSubject<bool> _enableSound$;
  BehaviorSubject<bool> get enableSound$ => _enableSound$;

  final AudioPlayer _audioPlayer;

  SoundService()
      : _enableSound$ = BehaviorSubject<bool>.seeded(true),
        _audioPlayer = AudioPlayer() {
    _preloadSounds();
  }

  void _preloadSounds() async {
    await _audioPlayer.setSource(AssetSource('sounds/x.mp3'));
    await _audioPlayer.setSource(AssetSource('sounds/o.mp3'));
    await _audioPlayer.setSource(AssetSource('sounds/click.mp3'));
    await _audioPlayer.setSource(AssetSource('sounds/confetti.mp3'));
  }

  Future<void> playSound(String sound) async {
    if (_enableSound$.value) {
      await _audioPlayer.play(AssetSource("sounds/$sound.mp3"));
    }
  }
}
