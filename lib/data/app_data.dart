import '../models/music_note.dart';

// The fixed data the screens show. In later milestones the tuner will
// fill these in from what the microphone hears.

// The 17 notes of the lowest octave (Karar), at the 440 Hz reference.
// Each octave up doubles the frequency.
final List<MusicNote> kararNotes = [
  MusicNote(arabicName: 'فا', latinName: 'Fa', frequency: 87.47),
  MusicNote(arabicName: 'صول بمول', latinName: 'Sol bmol', frequency: 92.61),
  MusicNote(
    arabicName: 'صول نصف بمول',
    latinName: 'Sol nos bmol',
    frequency: 95.42,
  ),
  MusicNote(arabicName: 'صول', latinName: 'Sol', frequency: 97.81),
  MusicNote(arabicName: 'لا بمول', latinName: 'La bmol', frequency: 103.90),
  MusicNote(
    arabicName: 'لا نصف بمول',
    latinName: 'La nos bmol',
    frequency: 106.87,
  ),
  MusicNote(arabicName: 'لا', latinName: 'La', frequency: 109.73),
  MusicNote(arabicName: 'سي بمول', latinName: 'Si bmol', frequency: 116.63),
  MusicNote(
    arabicName: 'سي نصف بمول',
    latinName: 'Si nos bmol',
    frequency: 119.81,
  ),
  MusicNote(arabicName: 'سي', latinName: 'Si', frequency: 123.41),
  MusicNote(arabicName: 'دو', latinName: 'Do', frequency: 130.83),
  MusicNote(arabicName: 'ري بمول', latinName: 'Re bmol', frequency: 138.73),
  MusicNote(
    arabicName: 'ري نصف بمول',
    latinName: 'Re nos bmol',
    frequency: 142.66,
  ),
  MusicNote(arabicName: 'ري', latinName: 'Re', frequency: 146.84),
  MusicNote(arabicName: 'مي بمول', latinName: 'Mi bmol', frequency: 155.43),
  MusicNote(
    arabicName: 'مي نصف بمول',
    latinName: 'Mi nos bmol',
    frequency: 160.31,
  ),
  MusicNote(arabicName: 'مي', latinName: 'Mi', frequency: 164.97),
];

// The four octaves, low to high: in Latin letters, and in Arabic.
final List<String> octaveNames = [
  'Karar',
  'Jawab',
  'Jawab al-Jawab',
  'Jawab Jawab al-Jawab',
];

final List<String> arabicOctaveNames = [
  'قرار',
  'جواب',
  'جواب الجواب',
  'جواب جواب الجواب',
];
