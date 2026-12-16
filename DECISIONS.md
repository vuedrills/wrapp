# Decisions

| # | Decision | Why | Cost |
|---|---|---|---|
| 1 | Finish fewer screens; leave out the card screen, wallet and identity | A small part done properly shows more than all of it half done | A large part of the practical is missing |
| 2 | One Cubit per subject: dashboard, settings, card | Each changes for its own reason | Three providers to wire up |
| 3 | A repository interface in front of the JSON file | Tests use a fake, and a server could replace the file | One more type |
| 4 | The demo failure wraps the repository | No debug code in the real class | One more class |
| 5 | Money stored as whole cents | No rounding errors | It must be formatted to show it |
| 6 | `shared_preferences` for saved choices | Small, and nothing secret is saved | Not on the brief's list of allowed packages |
| 7 | Theme and widgets in their own package, `wrapp_ui` | The brief asks for it, and screens hold no colours | A second pubspec to keep |
| 8 | Black for actions, green for success only | A status should not look like a button | Looks less like the wireframes |
| 9 | Golden pictures are checked locally, not in CI | Text renders a pixel or two differently on the CI machine | A visual change can slip past CI |
