import 'music_note.dart';

// What the microphone heard at one moment: the closest note, its octave
// (0 = Karar, 1 = Jawab, 2 = Jawab al-Jawab, 3 = Jawab Jawab al-Jawab),
// the frequency heard, and how far from the note it is in cents
// (minus = flat, plus = sharp).
class NoteReading {
  final MusicNote note;
  final int octave;
  final double frequency;
  final double cents;

  NoteReading({
    required this.note,
    required this.octave,
    required this.frequency,
    required this.cents,
  });
}
