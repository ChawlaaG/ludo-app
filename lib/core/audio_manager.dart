import 'package:audioplayers/audioplayers.dart';

class AudioManager {
  static final AudioPlayer _player = AudioPlayer();

  static Future<void> playRollDice() async {
    await _player.play(AssetSource('audio/dice_roll.wav'));
  }

  static Future<void> playMove() async {
    await _player.play(AssetSource('audio/move.wav'));
  }

  static Future<void> playWin() async {
    await _player.play(AssetSource('audio/win.wav'));
  }
  
  // Preload sounds
  static Future<void> init() async {
    await _player.setSource(AssetSource('audio/dice_roll.wav'));
  }
}
