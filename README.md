# Wrapp

A small Flutter app: dashboard, activity list, card tile and profile. Run: `flutter pub get`, `flutter run`, `flutter test`.
Not built : card screen, add-to-wallet, identity and liveness, resend timer. The card chip only reads "Not in wallet".

## Palette
Black for actions, neutral greys, and green only for success, so a status never looks like a button. Dark mode flips the primary to white on near-black.

## Architecture
- **Repository interface** in front of a bundled JSON file so tests use a fake and a server could replace the file.
- **One Cubit per subject** dashboard, settings, card, because each changes for its own reasons. 
- **Own package** `packages/wrapp_ui` holds the theme and widgets; screens hold no colours.

## Packages
| Package | Does | Why | Cost to remove |
|---|---|---|---|
| flutter_bloc | state (Cubits) | small easy to understand API | Rewrite the 3 state classes (dashboard, settings, card) with Flutter's built-in ChangeNotifier |
| shared_preferences | saves theme  | nothing secret, plain on/off values | choices reset on restart|
| wrapp_ui | my theme and widgets | component package | it is the app's look |

## UX
Jakob: the bottom tabs (Home, Activity, Profile) match banking apps. Hick: Home shows three recent items and "See all", not 1,000. Fitts: every button is a pill at least 52 high, above the 48 px touch minimum. Progressive disclosure: the eye icon hides the balance and remembers it. Trust: the card shows only its last four digits and nothing secret is saved.

Apps I admire: **WhatsApp** for its native feel. It follows each platform's conventions ie Human Interface Guidelines on iOS, Material on Android so it looks like part of the phone and I follow the system theme the same way. **Instagram** for visual hierarchy ie generous whitespace, one clear focal point per screen so content leads. I used that in the balance card. **YouTube** for robustness and efficiency: long lists that scroll smoothly because off-screen items are not built, loading placeholders instead of spinners, and graceful behaviour on a poor connection. My activity list and loading skeletons follow that.

Deviation: the wireframes mark primary actions in green. I made primary actions black and kept green for success only. With green on both buttons and "Paid" chips, a status reads as something you can tap; with black for actions, anything coloured is information. Cost is the app looks less like the wireframes at first glance and success green has to stay rare to keep its meaning.
