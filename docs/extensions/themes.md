# Themes

A theme gives new values to the colors the app paints with. The operator
picks one for the app, and can give a view, a layout or a pane another. Your
extension offers themes with the `themes` hook category. [How hooks
work](hooks.md) covers registration, keys and priority.

## `themes`

**For:** themes the operator can pick beside the app's own and the ones
they made. Extension API 34.

**Called:** every hook, each time the extensions activate. Answer what does
not change while the runtime runs.

```ts
interface ThemesHook {
  getThemes(args: {}, ctx): Promise<ThemeDocument[]>
}
```

**You return** every theme you offer, each a [theme
document](#a-theme-document). Name each in the operator's language, from
`ctx.locale`.

**Rules:**

- Your themes are listed wherever the operator picks a theme, each with your
  extension's name under its own.
- The operator cannot rename, change or delete one. They export it to a
  file, edit the file and import it as a theme of their own.
- A theme's `key` is yours to choose, without a `:` and 64 characters at
  most. With the key your hook is registered under it makes the theme's id,
  `ext:<hook key>:<theme key>`, which is 200 characters at most. Keep it, and the key your hook is registered under, from one version
  to the next: the operator's pick is stored by both, so a theme whose key
  changes is no longer picked.
- While your extension is disabled, a theme of yours the operator had picked
  for the app keeps the colors it last had, until they pick another. It
  comes back as yours when the extension is enabled again.
- A hook that fails or runs out of time keeps the themes it offered before.
- A document the app cannot read is left out and reported against your key;
  your other themes are still offered. That is one with no `ham2k-theme`, a
  `key` that breaks the rule above or is `ham2k`, or a key another of your
  themes has.
- A document the app can read is offered with whatever is wrong inside it: a
  name that is not a token, a value that is not a color. Each such token
  stays as the theme extended has it, and the theme's row where the operator
  manages themes lists what was wrong.

**Example:**

```ts
import { defineExtension } from "@ham2k/extension-sdk"
import type { ThemeDocument } from "@ham2k/extension-sdk"

const amber: ThemeDocument = {
  "ham2k-theme": 1,
  key: "amber",
  name: "Amber",
  modes: ["dark"],
  dark: {
    surface: "#140C00",
    onSurface: "#FFB000",
    primary: { from: "onSurface", darken: 0.3 },
  },
}

defineExtension({
  key: "my-themes",
  name: "My Themes",
  hooks: ["themes"],
  onActivation({ registerHook }) {
    registerHook("themes", { key: "my-themes", hook: { getThemes: async () => [amber] } })
  },
})
```

## A theme document

The same shape as a `.h2kthm` theme file, which is YAML or JSON.

| Field | Is |
| --- | --- |
| `ham2k-theme` | `1`, the format's version |
| `key` | What the theme is stored and extended by |
| `name` | What the operator picks it by |
| `extends` | The `key` of another theme your hook offers, or `ham2k`, the app's own theme, which is what a theme extends when it does not say |
| `modes` | The modes the theme is made for: `["light"]`, `["dark"]` or both. Without it, those of the theme it extends |
| `colors` | Tokens set in both modes |
| `light`, `dark` | Tokens set in that mode only, over `colors` |

The app's own theme defines every token, so a theme sets only what it
changes and is complete. A theme made for one mode is drawn in that mode
whatever the operator's Theme Mode setting says.

A field that is not one of these is reported and read past.

## Colors

A token's value is one of:

| Form | Is |
| --- | --- |
| `"#RRGGBB"`, `"#AARRGGBB"` | A color, the second with its opacity first |
| `"tertiaryPale"` | Another token's value |
| `{ from, mix, lighten, darken, saturate, desaturate, alpha }` | A change made to `from`, which is any of these forms |
| `{ light: …, dark: … }` | A value for each mode, in `colors` only. With one of the two, the token is set in that mode alone |

The operations apply in the order listed, whatever order you write them in.
Every amount is from 0 to 1.

- `mix: [value, amount]` blends toward a second color.
- `lighten` and `darken` move the lightness by that much of the range from
  black to white, holding the hue, so `0.1` is the same step on a yellow as
  on a blue.
- `saturate` and `desaturate` scale how vivid the color is. `saturate: 0.5`
  is half as much again, and `desaturate: 1` is the gray of the same
  lightness.
- `alpha` sets the opacity.

In YAML, quote a color: an unquoted `#0A0000` starts a comment and leaves
the token without a value.

## Tokens

A theme mostly sets the theme colors, and the rest of the app follows them.
A panel is told every token's color in the theme it is drawn in
([The render environment](scenes.md#the-render-environment)), and any hook
can ask for the app's with `host.theme.get()`. With `requiresThemeControl`,
an extension lays colors of its own over the operator's theme with
[`host.themes`](host.md#hostthemes).

**Three hues**, `primary`, `secondary` and `tertiary`, each in seven steps
and with an ink for text on its base, `onPrimary`:

| Step | Is |
| --- | --- |
| `primaryPale` | The hue as a faint tint, a ground for text |
| `primaryLighter` | Two steps toward white |
| `primaryLight` | One step toward white |
| `primary` | The hue itself |
| `primaryBright` | The hue made vivid |
| `primaryDark` | One step toward black |
| `primaryDarker` | Two steps toward black |

A step is lighter or darker than its base in both modes. Set a hue's base
and the app works out each step you do not set from it.

**Neutrals**, which a theme for both modes gives a value per mode:

| Token | Is |
| --- | --- |
| `surface` | Every content ground |
| `surfaceBright` | One step toward the light |
| `surfaceDim` | One step off, under a list |
| `surfaceContainer` | A header, a footer, the rail |
| `onSurface` | Body text |
| `onSurfaceVariant` | Secondary text |
| `outline` | Borders, faint text |
| `outlineVariant` | Dividers |

**Meanings** are tokens too, and a theme can set them: the status hues
`positive`, `warning`, `danger`, `severe` and `neutral`, in the same seven
steps; `seriesA` to `seriesD`, which tell apart things of one kind; and a
color per band, `band.20m`.
