import 'dart:async';
import 'dart:math';
import 'dart:typed_data';
import 'package:pitch_detector_dart/pitch_detector.dart';
import 'package:pitch_detector_dart/pitch_detector_result.dart';
import 'package:record/record.dart';

// Listens to the microphone and finds the frequency of the note being
// played or sung, about 8 times a second.
//
// Two packages do the hard work:
//   record              gives the microphone's sound as it comes in
//   pitch_detector_dart finds the frequency in a piece of that sound
class PitchListener {
  // The microphone gives 16000 sound values every second.
  static const int sampleRate = 16000;

  // Each time, 2048 values (0.128 seconds) are looked at together.
  static const int frameSize = 2048;

  // Sound quieter than this counts as silence, so the room's background
  // noise is not taken for a note.
  static const double minVolume = 0.01;

  final AudioRecorder recorder = AudioRecorder();
  final PitchDetector detector = PitchDetector(
    audioSampleRate: sampleRate.toDouble(),
    bufferSize: frameSize,
  );

  // The connection to the microphone's sound, while listening.
  StreamSubscription<Uint8List>? subscription;

  // Sound that came in but has not been looked at yet.
  List<int> waiting = [];

  // Starts listening. Every frequency found is given to onFrequency.
  // Returns false if the user did not allow the microphone.
  Future<bool> start(void Function(double frequency) onFrequency) async {
    // Asks the user for the microphone the first time.
    if (!await recorder.hasPermission()) {
      return false;
    }

    Stream<Uint8List> sound = await recorder.startStream(
      RecordConfig(
        encoder: AudioEncoder.pcm16bits,
        sampleRate: sampleRate,
        numChannels: 1,
      ),
    );

    // Runs every time a new piece of sound arrives.
    subscription = sound.listen((bytes) async {
      waiting.addAll(bytes);

      // Each sound value takes 2 bytes. Look at the sound one frame at a
      // time, as soon as a whole frame has arrived.
      while (waiting.length >= frameSize * 2) {
        Uint8List frame = Uint8List.fromList(waiting.sublist(0, frameSize * 2));
        waiting.removeRange(0, frameSize * 2);

        double? frequency = await findFrequency(frame);
        if (frequency != null) {
          onFrequency(frequency);
        }
      }
    });
    return true;
  }

  // The frequency in one frame of sound, or null if there is no note in it.
  Future<double?> findFrequency(Uint8List frame) async {
    // Turn every 2 bytes into one sound value between -1 and 1, and
    // measure how loud the frame is at the same time.
    ByteData data = ByteData.sublistView(frame);
    List<double> samples = [];
    double sumOfSquares = 0;
    for (int i = 0; i < frame.length; i += 2) {
      double sample = data.getInt16(i, Endian.little) / 32768;
      samples.add(sample);
      sumOfSquares += sample * sample;
    }

    // Too quiet: nothing is being played.
    double volume = sqrt(sumOfSquares / samples.length);
    if (volume < minVolume) {
      return null;
    }

    PitchDetectorResult result = await detector.getPitchFromFloatBuffer(
      samples,
    );
    if (!result.pitched) {
      return null;
    }
    return result.pitch;
  }

  // Stops listening and lets the microphone go.
  Future<void> stop() async {
    await subscription?.cancel();
    subscription = null;
    waiting.clear();
    await recorder.stop();
  }

  // Call when the screen closes.
  Future<void> dispose() async {
    await stop();
    await recorder.dispose();
  }
}
