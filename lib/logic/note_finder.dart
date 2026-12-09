import 'dart:math';
import '../data/app_data.dart';
import '../data/app_state.dart';
import '../models/music_note.dart';
import '../models/note_reading.dart';

// Finds the note closest to a frequency the microphone heard, and how far
// from it the sound is, in cents. Returns null when the frequency is
// below or above every note the app knows.
NoteReading? findNote(double frequency) {
  NoteReading? best;

  // Try every note, in all four octaves, and keep the closest one.
  for (int octave = 0; octave < 4; octave++) {
    for (MusicNote note in kararNotes) {
      // The notes in app_data.dart are written for 440 Hz: move them to
      // the reference in use. Each octave up doubles the frequency.
      double target = note.frequency * referenceHz / 440 * pow(2, octave);

      // Cents: 100 cents = one semitone. 0 means exactly on the note.
      double cents = 1200 * log(frequency / target) / ln2;

      if (best == null || cents.abs() < best.cents.abs()) {
        best = NoteReading(
          note: note,
          octave: octave,
          frequency: frequency,
          cents: cents,
        );
      }
    }
  }

  // More than half a semitone from every note: outside the app's notes.
  if (best == null || best.cents.abs() > 50) {
    return null;
  }
  return best;
}
