# Alsamee (السميع)

A tuner for the oud and the voice, with Arabic note names, built with Flutter.

## The problem

Oud players and singers of Arabic music work with Arabic notes: quarter tones
such as Sol nos bmol (صول نصف بمول), and octaves named Karar (قرار) and Jawab
(جواب). Most tuner apps are made for Western music. They show C, D, E♭, know
only the twelve semitones, and on the oud's low strings they jump between
Karar and Jawab. They also tune to one reference pitch, while many oud players
tune to 415 or 392 Hz.

**Alsamee** listens to a played string or a sung note and shows the note in
its Arabic name, its octave, and how far the sound is from the note.

## Users

| User | Can do |
|---|---|
| Oud player | Play a string and see its note, its octave, and how sharp or flat it is, then tune it |
| Singer | Sing a note and see which Arabic note it is and how close they are to it |

## Main features

- **Account:** sign up, log in, profile with the user's settings, log out
- **Live note detection:** whatever note the user plays or sings, the app finds it through the microphone
- **Arabic note names:** 17 notes in each octave, quarter tones included, over four octaves (Karar, Jawab, Jawab al-Jawab, Jawab Jawab al-Jawab)
- **Tuning bar:** how many cents the sound is sharp ♯ or flat ♭; the name turns green when it is in tune
- **Tuning frequency:** 440, 415 or 392 Hz, or the user's own number (340–445 Hz)
- **Arabic and English:** in English the note names stay Arabic, written in Latin letters ("Sol nos bmol")
- **Help:** a "How to use" button beside each feature
- **Quiz:** started from the home screen with "Start quiz"

## Milestone 1: UI and foundation

Static screens with example data. There is no navigation yet.

| Screen | File | Shows |
|---|---|---|
| Welcome | `screens/welcome_screen.dart` | What the app does, language choice |
| Log in | `screens/login_screen.dart` | Email, password, link to Sign up |
| Sign up | `screens/sign_up_screen.dart` | Name, email, password, link to Log in |
| Home | `screens/tuner_screen.dart` | Octaves, tuning wheel, note, tuning bar, Start listening, Start quiz |
| Profile | `screens/profile_screen.dart` | Name, email, settings, log out |
| Tuning frequency | `screens/reference_screen.dart` | 392 / 415 / 440 Hz and the user's own |

To see a screen, change the number in `home: screens[...]` in `lib/main.dart`
(0 to 5, in the order above), then run `flutter run`.

### Folder structure

```
lib/
├── main.dart     starts the app; the list of screens
├── screens/      one file per screen
├── widgets/      small widgets the screens share
├── theme/        colours and theme
├── data/         example data: notes and octave names
└── models/       MusicNote: one note's names and frequency
```
