# halo_i18n

HaLo's user-facing strings: the [slang](https://pub.dev/packages/slang)
sources under `lib/i18n/` and the `Translations` generated from them,
exported from `package:halo_i18n/halo_i18n.dart` as the `t` global, the
`context.t` extension, `LocaleSettings`, `TranslationProvider` and
`AppLocaleUtils`, plus what turns the Language setting into a locale
(`lib/locales.dart`).

**Who may depend on it.** Any first-party package that shows a user a word:
the app, `halo_widgets` (the widget catalog reads `t` directly rather than
taking label bags), and the packages the app's services are being moved into.
`halo_core` stays string-free — it holds data, not screens.

## Where each language comes from

| Files | Owner |
| --- | --- |
| `lib/i18n/en.i18n.json` | Developers. The only file edited by hand, apart from removing a string. |
| `lib/i18n/translations/<code>.i18n.json` | [i18n.ham2k.net](https://i18n.ham2k.net), the Ham2K translation site. Every other language, Spanish included; never edited here, apart from removing a string. |
| `lib/i18n/translations/credits.json` | i18n.ham2k.net: who translated what, written by each pull. |
| `lib/i18n/hidden/{cw,qrp,qro}.i18n.json` | `tool/generate_hidden_locales.dart`, from English. |

A string missing from a language reads in English, so a new English string
ships at once and its translations follow on the next pull.

The hidden locales are the joke languages PoLo has: QRO (all caps), QRP (all
lowercase) and CW (Morse code). The Language setting never lists them; typing
`LANG CW` (or `LANG QRO`, `LANG QRP`) switches to one, and `LANG SYSTEM` goes
back.

## Editing a string

Change `en.i18n.json`, then regenerate from the repository root. A string
that mentions the app calls it "this app" or "Ham2K Power Logger", never
"HaLo" ([user-interface.md](../../docs/design/user-interface.md#referring-to-the-app)).

```sh
mise run strings
```

That writes the hidden locales and runs `dart run slang`. The generated
`strings*.g.dart` and `hidden/*.json` are committed. Every `scripts/test.sh`
run that loads them regenerates first, and the full gate fails when the files
on disk were behind their sources, so a source edit without the regeneration
cannot reach `main`.

Removing a string is the one edit that reaches past English: delete its key
from `en.i18n.json` and from every `translations/<code>.i18n.json` in the
same change. A translation that still has the key generates an override of a
getter English no longer declares, which `dart analyze` flags for each
language, and the next pull agrees: the server retires the key once the
English without it is pushed.

A group of strings can't have a child named like a plural form (`zero`,
`one`, `two`, `few`, `many`, `other`): slang would read a language with only
that child translated as a plural, so the server refuses the English, and
`test/source_test.dart` fails first. Name it for what it is (`otherType`,
`generic`).

## i18n.ham2k.net

Translators work at [i18n.ham2k.net](https://i18n.ham2k.net), where this app
is `logger`. `h2k-i18n.json` says where the English and each language's file
live and which languages the app bundles; `h2k-i18n.mjs` beside it is the
site's CLI, vendored (copy the current one from the `ham2k/i18n.ham2k.net`
repository when the server asks for a newer one). Both read the token from
`H2K_I18N_TOKEN`:

```sh
mise run i18n-push   # send the English (main only); the Action does this on every merge
mise run i18n-pull   # fetch the bundled languages, regenerate, commit both
```

The English goes up by itself: `.github/workflows/i18n-push.yml` pushes it on
every change to `en.i18n.json` that reaches `main`. Translations come back
only when someone pulls, which commits the language files, `credits.json` and
the regenerated Dart together, crediting the translators who asked for it as
co-authors.

Adding a language means enabling it on the site, adding its file code to
`languages` in `h2k-i18n.json`, and giving it a name in `localeNames`
(`lib/locales.dart`); the tests fail on a language without one.

Each language is offered the plural forms it has (Czech `few`, among
others), and `other` is always required, since it is what slang falls back
to.
