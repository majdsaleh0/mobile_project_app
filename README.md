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
- **Quiz:** the app listens for 10 seconds while the user sings or plays, then gives a score out of 10 for how close the notes were

## Milestone 1: UI and foundation

Static screens with example data, no navigation: Welcome, Log in, Sign up,
Home, Profile and Tuning frequency.

## Milestone 2: navigation and functions

Every button works, and the screens are linked. There is no database yet
(milestone 3): accounts and settings are kept only while the app is open.

| Screen | File | What works |
|---|---|---|
| Welcome | `screens/welcome_screen.dart` | Choosing Arabic or English switches the whole app; Get started opens Log in |
| Log in | `screens/login_screen.dart` | Any email and password in the right format (a real email, 8+ characters) log in; goes to Home |
| Sign up | `screens/sign_up_screen.dart` | Checks the form (password of 8+, both passwords the same, email not used); creates the account |
| Home | `screens/tuner_screen.dart` | Start listening: the note, its octave and the tuning bar follow the microphone |
| Tuning frequency | `screens/reference_screen.dart` | Opened from Home or Profile; 392 / 415 / 440 Hz or the user's own number |
| Quiz | `screens/quiz_screen.dart` | Listens for 10 seconds, then gives the score out of 10 |
| Profile | `screens/profile_screen.dart` | Shows the user; changes tuning frequency and language; logs out |
| Edit profile | `screens/edit_profile_screen.dart` | Changes the name and email |
| Change password | `screens/change_password_screen.dart` | Checks the current password, then saves the new one |

Home and Profile are switched with a bottom navigation bar
(`screens/main_screen.dart`). The "How to use" buttons open a short help
window on each screen.

**To try the app,** log in with any email and a password of 8 or more
characters. Checking them against saved accounts comes with the database.

**Packages:** `record` (the microphone), `pitch_detector_dart` (finds the
note's frequency in the sound), and Flutter's own `flutter_localizations`
(Arabic, right to left).

### Folder structure

```
lib/
├── main.dart     starts the app: language, theme and named routes
├── screens/      one file per screen
├── widgets/      small widgets the screens share
├── logic/        the app's functions: microphone, finding notes, form checks
├── data/         the notes, the texts in both languages, what the app remembers
├── models/       MusicNote, NoteReading, Account
└── theme/        colours and theme
```
