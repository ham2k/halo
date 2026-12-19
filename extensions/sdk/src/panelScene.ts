// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MIT

import type { JSONValue } from "./types.ts"

/** Experimental v1 panel scene contract. All coordinates are in the scene's viewBox. */
export interface PanelScene {
  version: 1
  width: number
  height: number
  values: Record<string, number>
  /** String state for text fields and choices. A key is in `values` or here, never both. At most 256, each up to 4096 characters. */
  strings?: Record<string, string>
  /** Painted in order, each over the ones before. */
  layers: PanelSceneLayer[]
  controls?: PanelSceneControl[]
  /** Where rect-less native controls, cells and the artwork go. Omitted, the artwork fills the panel. */
  layout?: PanelSceneLayoutNode
  /**
   * Fixed-size pieces the layout places, each drawn at its own size in logical pixels and never
   * scaled: a layer or control naming one has its rect in the cell's coordinates, 0,0 at its top
   * left. Each is placed by exactly one `{ cell: id }` in `layout`. At most 256. Extension API 23.
   */
  cells?: PanelSceneCell[]
  /**
   * Have the host feed a radio's live readings into `values` — the `PanelSceneRadioValue` names —
   * and `strings` — the `PanelSceneRadioString` names — updated as the radio reports them, with no
   * render. `node` is a radio's id; omitted, the logging radio. Needs `requiresRadioRead` and
   * extension API 7 (the dial, API 13); without either, every reading is missing. A missing number
   * binds as the bottom of a binding's range and shows as `—`; a missing string is empty.
   */
  radio?: { node?: string }
  /**
   * Named live sources, each feeding its readings under its own name, as `radio` does under
   * `radio.`: a radio (`{ radio: id }`, or `{ radio: null }` for the designated one) gives every
   * `PanelSceneRadioValue` and `PanelSceneRadioString` (`main.signalDbm`, `main.mode`); a rotator
   * (`{ rotator: id }`, from `listEquipment`) the `PanelSceneRotatorValue` names; an antenna switch
   * (`{ antennaSwitch: id }`) `connected`, and each port's `<port>.auto` (1 or 0) and, in `strings`,
   * `<port>.antenna` and `<port>.antennaName`, by the port's `key` in `listEquipment()`, never its label. A name an identifier,
   * not `radio`; at most 16. Reserved like the `radio.` names; needs `requiresRadioRead`. A reading
   * the device has not given is missing, as a radio's is. Extension API 23.
   */
  sources?: Record<string, PanelSceneSource>
  /**
   * A scene longer than its pane along `axis` (default `y`), scrolled by the app itself — wheel,
   * trackpad and drag, a drag begun on a button included — with no call to the extension. Scaled
   * to fill the pane across, it runs on past it along the axis. The position, in scene units from
   * the start, is written to the scene value `value` as it scrolls; a render that changes that
   * value moves the view there, and one that leaves it alone leaves the operator's scroll alone.
   * `event`, when given, is sent as a `commit` with the position as `value` once scrolling comes
   * to rest. Layers and controls marked `fixed` stay put over the pane. No `layout`. Extension API 12.
   */
  scroll?: { axis?: "x" | "y"; value: string; event?: string }
}

/** Host-fed values of a scene with `radio`: its meters, and `radio.transmitting` as 1 or 0. Reserved: a scene may not declare them. */
export type PanelSceneRadioValue =
  | "radio.signalDbm"
  | "radio.powerOut"
  | "radio.swr"
  | "radio.alc"
  | "radio.supplyVolts"
  /** The speech processor's compression, dB, while transmitting. Extension API 23. */
  | "radio.compression"
  | "radio.transmitting"
  /** The SWR averaged over the transmission under way, or else the last one. Extension API 7. */
  | "radio.swrAverage"
  /** 0 while transmitting, then counting up; a long time when there has been none. Extension API 7. */
  | "radio.secondsSinceTransmit"
  /** The frequency, in Hz: where the app has the radio, a tune ahead of its report while it is live; the last it reported, kept while it is disconnected. Extension API 13. */
  | "radio.frequencyHz"
  /** The frequency, in Hz, the radio itself last reported. Extension API 19. */
  | "radio.reportedFrequencyHz"
  /** The receive passband's edges and width, in Hz, while the radio is live. Extension API 13. */
  | "radio.passbandLowHz"
  | "radio.passbandHighHz"
  | "radio.passbandWidthHz"
  /** The power the radio is SET to, in watts, while live — `radio.powerOut` is what it measures. Extension API 13. */
  | "radio.powerWatts"
  /** 1 while the app holds the radio's PTT, else 0; given where `readRadio()` gives `keying`. `radio.transmitting` is the radio's own report. Extension API 13. */
  | "radio.ptt"
  /** 1 while the radio is connected and answering, else 0. Extension API 13. */
  | "radio.connected"

/** A named live source of a scene: see `PanelScene.sources`. Extension API 23. */
export type PanelSceneSource = { radio: string | null } | { rotator: string } | { antennaSwitch: string }

/** What a rotator source gives, under its name, as numbers. Extension API 23. */
export type PanelSceneRotatorValue =
  /** Where it points, in degrees from true north. */
  | "azimuth"
  /** Above the horizon, for an az/el rotator. */
  | "elevation"
  /** Where it was told to turn, until it arrives, is stopped or stalls. */
  | "targetAzimuth"
  /** 1 while turning toward a target, else 0. */
  | "moving"
  /** 1 while connected, else 0. */
  | "connected"

/**
 * Host-fed words of a scene with `radio`, in `strings`; empty when the radio has not said.
 * Reserved like the values. Extension API 13.
 */
export type PanelSceneRadioString =
  /** The mode as the radio reports it (`USB`, `CW`, `DATA-USB`…); the last known, like the frequency. */
  | "radio.mode"
  /** `inline`, `bypassed`, `tuning` or `failed`, while live. */
  | "radio.tuner"
  /** The connection: `connected`, `connecting`, `disconnecting`, `disconnected` or `error`. */
  | "radio.status"

/**
 * Shows a layer or control only while a value passes one test, checked by the host with no call
 * to the extension: `is` one value, `in` a list of them, or within `min`…`max` (either may be
 * omitted). `not` inverts it. `value` names a number or a string — the scene's own or a `radio.`
 * one — and the test must suit it: words for a string, numbers for a number. Exactly one of `is`,
 * a non-empty `in`, or a range; the host refuses a scene that gives two. A radio number not given
 * fails the test before `not` inverts it; a radio word not given is empty. Hidden is as at opacity 0: not drawn, no clicks, no focus; a control
 * placed by `layout` keeps its place. Extension API 13.
 */
export interface SceneCondition {
  value: string
  is?: string | number
  in?: (string | number)[]
  min?: number
  max?: number
  not?: boolean
}

/** A clamped, linear mapping. No expressions or extension code run per frame. */
export interface SceneBinding {
  value: string
  /**
   * Added to the reading before `scale`, so a ramp's steps count from its own bottom: an LED bar
   * from -130 dBm in 12-dB segments takes `offset: 130`. Extension API 23.
   */
  offset?: number
  /** Transform the source before mapping (for example selecting a display digit). */
  scale?: number
  truncate?: boolean
  modulo?: number
  input: [number, number]
  output: [number, number]
  /** Optional equally spaced output samples over input; replaces the output ramp. */
  samples?: number[]
  /**
   * A layer's binding only: a peak meter's hold. The highest reading stands for `ms`, then falls
   * toward the live one at `fallPerSecond`, in the bound value's own units (by default the whole
   * input range a second, never slower than the range in ten minutes), with no render. Needs a positive
   * `scale` and no `modulo`; not on a `blocksPointer` layer's opacity. Extension API 23.
   */
  hold?: { ms: number; fallPerSecond?: number }
}

export interface PanelSceneLayer {
  id: string
  x: number
  y: number
  width: number
  height: number
  /** Supply exactly one of svg, text, icon or image. SVG must be self-contained. */
  svg?: string
  /**
   * A PNG, JPEG, GIF or WebP, at most 4 MB and 4,096 pixels on a side: one of your own `assets/` files
   * (`"assets/muf.png"`), a `data:` URI, or an `https://` address on a host your `domains` declare.
   * Extension API 25.
   */
  image?: string
  /** How an `image` fills the layer's box: `fill` (stretched, the default), `contain` or `cover`. Extension API 25. */
  fit?: "fill" | "contain" | "cover"
  /**
   * A named icon — MDI, or FontAwesome with `fa-` — drawn by the app to fit the layer, in `color`
   * (`#RRGGBB`, or a theme color's name from extension API 34) or the theme's. Extension API 12.
   */
  icon?: { name: string; color?: string }
  /**
   * Take the clicks that land on this layer. Off by default: layers are click-through, so
   * artwork painted over a control does not stop it working. On, it covers the controls under it.
   */
  blocksPointer?: boolean
  /** In a scene with `scroll`: drawn over the pane where it is, in pane coordinates, not scrolled. Extension API 12. */
  fixed?: boolean
  /** The cell it is drawn in, its rect in that cell's coordinates; omitted, the artwork. Not with `fixed`. Extension API 23. */
  cell?: string
  /**
   * While a `zoom` strip is dragged, scaled along the scroll about the pane's middle, rather than
   * moved there at its own size: for a background, or a line that runs the whole way. Extension API 12.
   */
  stretch?: boolean
  /** Exactly one of literal/value. A value naming a string shows it as-is. Use text layers, not SVG <text>, for font support.
   * Size is unscaled; the host applies OS text scaling once. */
  text?: {
    value?: string
    literal?: string
    prefix?: string
    suffix?: string
    decimals?: number
    size?: number
    /** `#RRGGBB`, or a theme color's name (`PanelEnvironment.colors`) from extension API 34. */
    color?: string
    /** `#RRGGBB`, or such a name: a soft halo of this colour around the letters, to keep them legible over artwork. Extension API 7. */
    glow?: string
    samples?: (number | string)[]
    /** Multiply numeric text values before formatting. Defaults to 1. */
    scale?: number
    /** Numeric formatting after scaling: truncate, then modulo, then zero padding. */
    truncate?: boolean
    modulo?: number
    minIntegerDigits?: number
    fontFamily?: string
    fontWeight?: number
    lineHeight?: number
    letterSpacing?: number
    /** Horizontal alignment within the layer. Defaults to start. */
    align?: "start" | "center" | "end"
  }
  rotation?: SceneBinding
  translateX?: SceneBinding
  translateY?: SceneBinding
  /** Scale about `pivot` — a bar's fill with `pivot: [0, 0.5]`. Extension API 7. */
  scaleX?: SceneBinding
  scaleY?: SceneBinding
  opacity?: SceneBinding
  /**
   * The share of the layer shown across or down, 0 to 1, growing from `pivot` as a scale does but
   * keeping the artwork's shape: a bar of LED segments lights segment by segment. With `scale` and
   * `truncate` before the ramp, it steps a segment at a time. Its `output` and `samples` are shares
   * from 0 to 1; not on a `blocksPointer` layer. Extension API 23.
   */
  clipX?: SceneBinding
  clipY?: SceneBinding
  /** Drawn only while this holds. Extension API 13. */
  when?: SceneCondition
  /** Rotation and scale origin as fractions of this layer's dimensions; default [0.5, 0.5]. */
  pivot?: [number, number]
  transitionMs?: number
  /** Local deterministic flicker/pulse; pauses when hidden, disabled for reduced motion. */
  pulse?: { periodMs: number; minOpacity: number; flicker?: boolean }
}

/**
 * `button`, `slider` and `knob` are invisible hit areas over the extension's own artwork.
 * The `native…` kinds are Material widgets, themed by the app:
 *
 * - `nativeButton`: sends `activate`. `variant`, `icon`, and optionally `menu`.
 * - `nativeSlider`: a number, between `min` and `max` in `step`s.
 * - `nativeTextField`: a string. Commits on Enter, or on leaving the field after typing.
 * - `nativeDropdown`, `nativeRadio`, `nativeSegmented`: a string, one of `options`.
 *   A `multi` segmented control holds its chosen values joined with commas, in option order.
 * - `nativeSwitch`, `nativeCheckbox`: a number, 1 or 0. Shows `label` beside it.
 * - `nativeChip`: with `value`, a toggle (1 or 0); without, an action that sends `activate`.
 * - `nativeText`: shows `label`, or its bound value. Sends nothing.
 * - `richText`: `runs` of styled text, wrapped to the control's width and scrolled within its
 *   height; a run with an `event` sends it as `activate` when tapped, and one with a `menu` opens
 *   it on a right-click or long press. Takes no `value` or `event`; see `PanelSceneRichText`.
 *   Extension API 35.
 * - `bandScope`: a band scope — the radio's spectrum and waterfall, drawn by the host from sweeps
 *   that never reach the extension. Needs `requiresRadioRead`; a host without the feature, or a
 *   radio without a scope, shows why instead. A click sends `commit` with the frequency as `value`.
 *   Takes no `value`; see `PanelSceneSpectrum` for the rest. Extension API 17; before it the same
 *   control is `spectrum` (extension API 6), which still reads the same.
 * - `zoom`: a strip of a scene with `scroll`, drawn by nothing, where a drag along the scroll zooms
 *   about the pane's middle — away from it in, toward it out, by the ratio of the distances. While
 *   the drag lasts the app moves each layer and control to where the zoom puts its middle, at its
 *   own size (a `stretch` layer scales instead), and on release sends `commit` with the factor as
 *   `value`; `min` and `max` are the factors allowed. A tap on it still reaches what lies there,
 *   and a drag elsewhere still scrolls. Needs `event`. Extension API 12.
 *
 * `label` is every control's accessible name. There are no tooltips.
 */
export type PanelSceneControlKind =
  | "button"
  | "slider"
  | "knob"
  | "nativeButton"
  | "nativeSlider"
  | "nativeTextField"
  | "nativeDropdown"
  | "nativeSwitch"
  | "nativeCheckbox"
  | "nativeRadio"
  | "nativeSegmented"
  | "nativeChip"
  | "nativeText"
  | "bandScope"
  | "spectrum"
  | "zoom"
  | "rotatorMap"
  | "map"
  | "richText"

/** A literal, or the name of a scene value — which a slider with no `event` retunes with no bridge call. */
export type PanelSceneSpectrumNumber = number | string

/**
 * A band scope's display (`bandScope`, or `spectrum` before extension API 17). All of it happens
 * on the host after the sweep arrives, so it means the same on every radio; the radio's own scope
 * (span, reference level, sweep speed) is `host.setRadioSpectrum`'s. Colors are `#RRGGBB`,
 * `#AARRGGBB` with transparency, or from extension API 34 a theme color's name
 * (`PanelEnvironment.colors`). Defaults follow the app's theme.
 */
export interface PanelSceneSpectrum {
  /** A radio's id from `listRadios`, an address by role (API 35), or the name of the scene's radio source (API 23). Omitted, the designated radio. */
  radio?: string
  /**
   * An SDR's id from the `$core.scopes` system list: the scope to draw the radio through instead of
   * its own. The SDR follows the radio's dial while the control is seen, and clicks tune the radio. An
   * SDR the operator picked as a radio's scope stays with that radio; of several controls drawing an
   * SDR nobody picked for different radios, the one shown last has it. A control whose SDR follows
   * another radio draws nothing and says so. Extension API 31.
   */
  scope?: string
  /** Default `both`. `pan` is `spectrum`'s name before extension API 17. */
  display?: "both" | "spectrum" | "pan" | "waterfall"
  /**
   * Which way the waterfall moves; the spectrum sits on the side it comes from. Frequency rises
   * as `rising` says: by default left to right for `down` (the default) and `up`, bottom to top for
   * `right` and top to bottom for `left` — `down` turned a quarter either way. Text stays upright;
   * offsets and `corner`s are measured as if flowing down.
   */
  flow?: "down" | "up" | "right" | "left"
  /**
   * Which way frequency rises, across the `flow`: `right` or `left` for `down` and `up`, `down` or
   * `up` for `right` and `left`. Omitted, `right` for `down` and `up`, `up` for `right`, `down` for
   * `left`. Offsets, `align` and `corner`s are still measured as if frequency rose to the right.
   * Extension API 12; before it, `left` rose bottom to top as `right` does.
   */
  rising?: "right" | "left" | "down" | "up"
  /** The spectrum's share of the height with `both`, 0.1–0.9. Default 0.4. */
  split?: number
  /** dB added to the radio's own floor. */
  floor?: PanelSceneSpectrumNumber
  /** The spectrum's height in dB. Omitted, the radio's. */
  range?: PanelSceneSpectrumNumber
  /** Written as the pointer moves: the frequency and level under it. */
  hoverHz?: string
  hoverDb?: string
  /**
   * Written by the app as they change, in Hz: the width shown, what a click rounds to, and this
   * control's radio's tuned frequency. Extension API 17.
   */
  widthHz?: string
  stepHz?: string
  vfoHz?: string
  /** 0–99: the share of the trace each sweep keeps from the last. Default 40. The waterfall stays raw. */
  average?: PanelSceneSpectrumNumber
  /** The most times a second the spectrum redraws, 1–60. Default 15. The waterfall keeps its own pace. */
  fps?: PanelSceneSpectrumNumber
  /** Waterfall rows a second, 0.1–60; each row keeps the loudest reading since the last. Omitted, one per sweep. */
  waterfallSpeed?: PanelSceneSpectrumNumber
  /** The waterfall's own dB window, measured on the spectrum's as `floor` and `range` (and the level strip) leave it. Omitted, the spectrum's. */
  waterfallFloor?: PanelSceneSpectrumNumber
  waterfallRange?: PanelSceneSpectrumNumber
  /** Default `classic`. */
  palette?: "classic" | "gray" | "heat"
  /** 2 to 8 stops, lowest level first, in place of `palette`. */
  waterfallColors?: string[]
  traceColor?: string
  /** 0.25–8. Default 1. */
  traceWidth?: PanelSceneSpectrumNumber
  /** Under the trace. With `fillColorBottom`, a gradient from the top of the spectrum to its bottom. */
  fillColor?: string
  fillColorBottom?: string
  /**
   * The trace's colors by level, 2 to 8 stops lowest first: colors spread evenly from the spectrum's
   * bottom to its top, or stops each at its own level, so a level keeps its color as the floor and
   * range move. In place of `traceColor`. API 17.
   */
  traceColors?: string[] | PanelSceneSpectrumStop[]
  /** The fill's colors by level, as `traceColors`. In place of `fillColor` and `fillColorBottom`. API 17. */
  fillColors?: string[] | PanelSceneSpectrumStop[]
  /** The trace in dashes. API 17. */
  traceDashed?: boolean
  /**
   * 0–20: the trace averaged across this many pixels of frequency and drawn as a curve. The
   * waterfall, the hover level and the noise stay raw. API 17.
   */
  traceSmooth?: PanelSceneSpectrumNumber
  backgroundColor?: string
  /** The spectrum's dB and frequency lines. */
  gridColor?: string
  /** The frequency lines carried down through the waterfall. Omitted, none. */
  waterfallGridColor?: string
  /**
   * Keeps the tuned frequency at least this share of the width (0–0.45) from either edge, by
   * moving the radio's scope just far enough to put it at that margin. Only where the radio lets
   * the app place its scope — a FlexRadio, whose panadapter in SmartSDR moves with it — and the
   * panel declares `requiresRadioWrite`; elsewhere it changes nothing. Extension API 7.
   */
  follow?: number
  /**
   * Hz shown across the control, from the middle of each sweep. A sweep wider than this is cropped
   * to it, so a radio whose scope comes in a few widths can be shown at any narrower one — set the
   * scope (`setRadioSpectrum`) to the narrowest that covers it. Where the radio's `spectrum` says
   * `autoSpan`, the app sets the scope itself, wide enough for the widest `span` on screen.
   * Extension API 7; `autoSpan` 12.
   */
  span?: PanelSceneSpectrumNumber
  /**
   * The narrowest a zoom goes, in Hz, or `'radio'` (omitted): a hundred Hz or the narrowest sweep
   * the radio's scope can be made to send with its points 10 pixels apart. Extension API 20.
   */
  minWidthHz?: number | "radio"
  /**
   * The widest a zoom goes, in Hz, or `'radio'` (omitted): what the radio's scope can be made to
   * show. Wider than that, the picture is drawn over the swept part only; a pan stops where the
   * sweep reaches the window's edge, and with `follow` the scope follows the dial rather than the
   * window, where the radio lets the app place it. Extension API 20.
   */
  maxWidthHz?: number | "radio"
  /**
   * Draws the widest sweep the radio already sends and asks nothing of its scope: no width, no move,
   * no span. The zoom and pan are the control's own, within `minWidthHz`–`maxWidthHz` (a hundred Hz
   * and the sweep's width when omitted), past the sweep as within it. For a display beside the
   * radio's own, such as a band map, that would otherwise widen the scope every other one draws.
   * While no band scope that may move the scope shows the radio (one not `secondary`, on a panel that
   * may command it), it asks of the scope as any band scope does, beside any other secondary one.
   * Extension API 28.
   */
  secondary?: boolean
  /**
   * The window shown until the operator pans, in Hz: a band map's band, for one. Over a sweep, its
   * middle, `span` its width, the picture over the part the sweep covers. While no sweep comes — no
   * radio, a radio without a scope or with it off, or before the first sweep — the whole of it: the
   * axis, overlays, annotations and layers are drawn and the gestures work over a blank picture, as
   * over a sweep that wide from a scope the app cannot move, so a zoom and a pan stay within it, and
   * no message says why there is no picture. A sweep that arrives takes its place, and one that
   * stops for 3 seconds gives it back, unzoomed. Extension API 22.
   */
  window?: { lowHz: number; highHz: number }
  /**
   * The window's middle in Hz until the operator pans: a panel keeping where the operator left the
   * window (a pan's `commit`, which a zoom also sends) names it here. One that changes it takes the
   * window back there. Omitted, `window`'s middle, or the sweep's. Extension API 22.
   */
  centerHz?: number
  /**
   * A click tunes to the nearest multiple of this many Hz, the wheel moves by it and a dragged line
   * lands on it. Omitted, steps that follow the zoom along 1, 2, 5, 10, 20, 50… Hz from the smallest
   * covering a pixel: a fine step one above it, which a dragged line lands on, a medium one and a coarse two above that
   * (no coarser than 1 kHz unless the fine one is). Within 5 s of the last tune, a click within 1 kHz
   * of the dial is fine and within 3 kHz medium; any other coarse. The wheel is fine a notch at a
   * time, medium briskly, coarse spun. Before extension API 17, omitted, a click went out where it
   * landed.
   */
  tuneStep?: PanelSceneSpectrumNumber
  /** Dashes the spectrum's grid lines. */
  gridDashed?: boolean
  /**
   * The gap between the spectrum and the waterfall, with frequency labels and ticks — the axis a
   * drag zooms on. `true` takes the defaults; omitted, so does the app from extension API 17 (with
   * ticks), and before it there was none; `false` is none, and no axis to zoom on.
   */
  scale?: boolean | PanelSceneSpectrumScale
  /**
   * The tuned frequency at the top of its line, over the passband the scene draws (its first area
   * anchored to the dial). `false` hides it; an object says how it is drawn. Extension API 17.
   */
  vfoLabel?: boolean | PanelSceneSpectrumVfoLabel
  /**
   * A strip along the flow: dB along the spectrum (no unit) and the waterfall's age in seconds.
   * Omitted, the app draws one at the end; `false` is none. A drag along it changes the waterfall's
   * speed, the spectrum's floor (the third by its base) or its range (beyond), as
   * `gestures.levels` says; a double click puts the scene's own back. Its background, labels and
   * ticks are the frequency axis's (`scale`'s) where it names none. Extension API 17.
   */
  levelScale?:
    | boolean
    | {
        /**
         * Which end of the frequency's way across the screen: the right (`end`, the default) or left
         * of a band scope flowing `down` or `up`, the bottom or top of one flowing `right` or `left`.
         */
        side?: "start" | "end"
        /** Over the picture on a see-through background (the default), or `false`, beside it. */
        over?: boolean
        /** How deep it is. Default 40 upright, 24 sideways. */
        width?: PanelSceneSpectrumNumber
        background?: string
        labels?: { fontFamily?: string; size?: PanelSceneSpectrumNumber; weight?: PanelSceneSpectrumNumber; italic?: boolean; color?: string }
        ticks?: { color?: string; width?: PanelSceneSpectrumNumber; length?: PanelSceneSpectrumNumber }
      }
  /**
   * Who handles each gesture: `native`, the app; `event`, the extension, sent the control's event;
   * `off`, nobody. `tune` is a click, a scroll that tunes (see `scroll`), or a drag of
   * the tuned frequency's line — native, the app tunes the radio itself, where the
   * panel declares `requiresRadioWrite` (elsewhere the click is the event); as an event, a `commit`
   * with the frequency. `zoom` is a drag along the axis, a pinch, or a trackpad pinch; `pan` a drag
   * along the frequency over the spectrum or waterfall, or a scroll that pans; `split` a drag across
   * the axis, moving it between the spectrum and the waterfall — as events, `change` while it moves
   * and `commit` when it ends, with `gesture` naming which and `value` the width or the middle in Hz,
   * or the spectrum's share of the height; `levels` a drag on the level strip, sent as `floor`,
   * `range` or `speed`. Native, the `commit` still comes when the gesture ends, for a panel that keeps
   * the operator's choice (a saved width back as `span`, a share as `split`); a double click on the
   * axis sends a zoom of `0`, the scene's own width again. Omitted, each is `native`, except a bundle
   * declaring an extension API before 17, whose `tune` is `event` and whose wheel scrolls the scene as
   * it did. Extension API 17.
   */
  gestures?: {
    /** A rotator map's click or drag that turns the rotator (extension API 23); its `zoom` and `pan` are `native` or `off`. */
    turn?: "native" | "event" | "off"
    tune?: "native" | "event" | "off"
    /** On a `map` (extension API 25), also `center`: the wheel and a pinch zoom about the view's middle rather than the pointer. */
    zoom?: "native" | "event" | "off" | "center"
    pan?: "native" | "event" | "off"
    split?: "native" | "event" | "off"
    levels?: "native" | "event" | "off"
    /**
     * What scrolling up and down, and sideways, does — the wheel or a trackpad's swipe — whichever
     * way the band scope lies. Default: up and down tune, sideways pans. Along the frequency on
     * screen it moves the dial or the window the way it goes; across it, up and right are higher.
     */
    scroll?: { vertical?: "tune" | "pan" | "off"; horizontal?: "tune" | "pan" | "off" }
  }
  /** The tuned-frequency line, styled per part; a part it leaves out has none. Omitted, the theme's on both. */
  center?: { spectrum?: PanelSceneSpectrumStyle; pan?: PanelSceneSpectrumStyle; waterfall?: PanelSceneSpectrumStyle }
  /** Up to 16 lines and areas at Hz offsets — a passband, a CW offset. */
  overlays?: PanelSceneSpectrumOverlay[]
  /** Up to 256 pieces of text at frequencies — a spot, a net, a beacon; 64 before extension API 20. */
  annotations?: PanelSceneSpectrumAnnotation[]
  /**
   * Up to 1024 rectangles, lines, text and artwork placed by frequency, over the picture under the
   * annotations, moving with every zoom and pan. Extension API 17; 128 before API 20, 512 before API 35.
   */
  layers?: PanelSceneSpectrumLayer[]
}

/**
 * Along the frequency: `freq:` and a number of Hz or a scene value, or `vfo` (this control's tuned
 * frequency), then any of `±<n>hz` (moving with the zoom) and `±<n>px` (not) — `freq:14074000`,
 * `vfo-1500hz`, `freq:spotHz+4px`. With no frequency, or as a number, pixels from the window's low
 * edge.
 */
export type PanelSceneSpectrumAlong = string | number

/**
 * Across the frequency: `spectrum`, `axis` or `waterfall` for that part's top edge (`:bottom` for
 * its bottom), then any of `±<n>%` (a share of that part's height), `±<n>s` (on the waterfall,
 * seconds of its history) and `±<n>px` — `spectrum+30%`, `waterfall+5s`, `spectrum:bottom-12px`. Or
 * `noise` (the spectrum's noise as the app estimates it), then `±<n>db` above it, `±<n>%` of the
 * spectrum's height and `±<n>px` — `noise+20db`, which stays that far above the noise as the floor and range change. With neither,
 * or as a number, from the control's top edge, a share being of the control's height. A part not
 * shown draws nothing on it, nor the noise with no spectrum.
 */
export type PanelSceneSpectrumAcross = string | number

/**
 * Drawn where its coordinates put it: `x` and `x2` along the frequency, `y` and `y2` across it,
 * whichever way the control is turned. A `rect` or an `svg` fills the box between the corners, a
 * `line` runs from one to the other, and `text` sits at the first, upright.
 */
export interface PanelSceneSpectrumLayer {
  /** Unique within the control. */
  id: string
  kind: "rect" | "line" | "text" | "svg"
  x: PanelSceneSpectrumAlong
  /** Needed by a `rect` and an `svg`; a `line` defaults to `x`. */
  x2?: PanelSceneSpectrumAlong
  /** Default the control's top. */
  y?: PanelSceneSpectrumAcross
  /** Default the control's bottom. */
  y2?: PanelSceneSpectrumAcross
  /** A rect's outline, a line's color, or the text's. */
  color?: string
  /** A rect's inside. A rect needs this or `color`. */
  fill?: string
  /** The outline's or the line's width. Default 1. */
  width?: PanelSceneSpectrumNumber
  /** A line drawn in dashes. */
  dashed?: boolean
  /**
   * Drawn behind the spectrum's grid, areas and trace rather than over the picture, and so hidden
   * under the waterfall. A click reaches it only where no layer over the picture takes it.
   */
  behind?: boolean
  /** A rect's corners, or the text's background. */
  radius?: PanelSceneSpectrumNumber
  /** Text as given (at most 256 characters), or `value`. */
  text?: string
  /** A scene value shown with `decimals` (0 to 6), between `prefix` and `suffix`. */
  value?: string
  decimals?: number
  prefix?: string
  suffix?: string
  /** Which end of the text is at `x`. Default `start`. */
  align?: "start" | "center" | "end"
  /** Which edge of the text is at `y`. Default `top`. */
  valign?: "top" | "center" | "bottom"
  fontFamily?: string
  size?: PanelSceneSpectrumNumber
  weight?: PanelSceneSpectrumNumber
  italic?: boolean
  background?: string
  /** Around the text. Default 2 with a background, else 0. */
  padding?: PanelSceneSpectrumNumber
  /** Artwork for an `svg` layer, stretched to its box. */
  svg?: string
  /**
   * Sent as `activate`, with the frequency clicked as `value`, the `id` as `layer` and where it
   * was clicked as `at`; the click tunes nothing.
   */
  event?: string
  /** Opened where it is clicked, in place of an `event`; the item picked is sent the same way. */
  menu?: { label: string; event: string }[]
}

/**
 * The gap sits between the spectrum and the waterfall — above the waterfall with no spectrum,
 * below the spectrum with no waterfall. Labels and ticks are drawn over the whole control, so an
 * `offset` can place them anywhere: it is pixels from the base of the spectrum (the top of the
 * waterfall where there is none), negative rising into the spectrum.
 */
/** How the tuned frequency's label is drawn. Extension API 17. */
export interface PanelSceneSpectrumVfoLabel {
  /**
   * The text of its MHz, its kHz and its Hz. Each part takes what it does not name from the one
   * before it, the MHz from the label's own (the line's color), except that the MHz is bold where
   * the kHz is light (`weight` 300) and the Hz is four fifths the kHz's size.
   */
  mhz?: PanelSceneSpectrumVfoLabelPart
  khz?: PanelSceneSpectrumVfoLabelPart
  hz?: PanelSceneSpectrumVfoLabelPart
  /**
   * Hz digits always shown, 0 to 3, cut rather than rounded. `auto` (the default): as many as the
   * frequency has, each sliding in or out as the dial needs it, and kept while the dial moves.
   */
  hzDigits?: 0 | 1 | 2 | 3 | "auto"
  /**
   * With the dial out of the window the label waits at the edge it is past, an arrow on that side
   * pointing the way; a click on either brings the window back to the dial. The arrow's `color`
   * (the line's) and `size` in pixels (under half the text's height), or `false` for none.
   * Extension API 20.
   */
  arrow?: false | { color?: string; size?: PanelSceneSpectrumNumber }
}

/** The text of one part of the tuned frequency's label. */
export interface PanelSceneSpectrumVfoLabelPart {
  fontFamily?: string
  size?: PanelSceneSpectrumNumber
  weight?: PanelSceneSpectrumNumber
  italic?: boolean
  color?: string
}

export interface PanelSceneSpectrumScale {
  /** Pixels, 0–200. Default 20. */
  gap?: PanelSceneSpectrumNumber
  /**
   * Over the picture on a see-through `background`, taking no height of its own: `waterfall` (or
   * `true`) across the waterfall's head, `spectrum` across the spectrum's foot. Omitted or `false`,
   * in a gap between the parts. Extension API 17.
   */
  over?: boolean | "spectrum" | "waterfall"
  background?: string
  borderTop?: { color?: string; width?: PanelSceneSpectrumNumber }
  borderBottom?: { color?: string; width?: PanelSceneSpectrumNumber }
  /** On by default; `false` hides them. */
  labels?:
    | boolean
    | {
        /** Hz between labels. Omitted, the gridlines' step. */
        interval?: PanelSceneSpectrumNumber
        /** Decimals of MHz every label shows, 0–6. Omitted, every kHz digit and as many Hz as tell one label from the next. Extension API 7. */
        decimals?: number
        fontFamily?: string
        size?: PanelSceneSpectrumNumber
        /** 100–900. */
        weight?: PanelSceneSpectrumNumber
        italic?: boolean
        color?: string
        /** To the edge of the text `align` names, its top by default. Omitted, centered in the gap. */
        offset?: PanelSceneSpectrumNumber
        /**
         * Which edge of each label, across the axis as if flowing down, is at `offset`: `start` its
         * top, `end` its bottom, `center` its middle; with no `offset`, the gap's edge on that side,
         * or its middle. Turned sideways, `end` lines the labels up on the gap's waterfall side, each
         * reaching back over the spectrum as far as its text runs. Extension API 22.
         */
        align?: "start" | "center" | "end"
      }
  /**
   * Off by default. From extension API 17 a label's tick is taller and heavier, with half-length ones
   * between: every 100 Hz once labels are 1 kHz apart or closer and those are 4 pixels apart, else
   * every 1 kHz where those are.
   */
  ticks?:
    | boolean
    | {
        /** Hz between ticks. Omitted, the labels'. */
        interval?: PanelSceneSpectrumNumber
        color?: string
        width?: PanelSceneSpectrumNumber
        /** To the top of the tick. Default 0. */
        offset?: PanelSceneSpectrumNumber
        /** Default 4. */
        length?: PanelSceneSpectrumNumber
        /**
         * Which end of each tick is at `offset`, across the axis as if flowing down: its top
         * (`start`, the default), each growing toward the waterfall, or its bottom (`end`), each
         * growing back over the spectrum. Extension API 22.
         */
        align?: "start" | "end"
      }
}

/**
 * Text at a frequency, drawn by the host. With an `event`, a click sends `activate` with the
 * frequency as `value`, this `id` as `annotation` and where it was clicked as `at`, and does not
 * tune; with a `menu`, it opens there and the item picked is sent the same way; with neither, a
 * click on it tunes like anywhere else.
 */
export interface PanelSceneSpectrumAnnotation {
  /** Unique within the control. */
  id: string
  /** At most 256 characters. */
  text: string
  /** A frequency, or an offset from the tuned frequency or the sweep's middle with `anchor`. */
  hz: PanelSceneSpectrumNumber
  /** Default `absolute`. */
  anchor?: "vfo" | "center" | "absolute"
  /** Default `spectrum`; `pan` is its name before extension API 17. */
  part?: "spectrum" | "pan" | "waterfall"
  /** Pixels from the spectrum's bottom up to the text's, or from the waterfall's top down to the text's. Default 4. */
  offset?: PanelSceneSpectrumNumber
  /**
   * Where `offset` measures from in place of that edge, as a layer's `y` is written — `noise+30db`
   * stands the text that far above the noise on any radio's scale. Not drawn until the app has
   * estimated the noise. An app without it measures from the edge.
   */
  y?: PanelSceneSpectrumAcross
  /** Which end of the text sits at `hz`. Default `center`. */
  align?: "start" | "center" | "end"
  /**
   * The point the box makes at `hz`: a drawn-out corner for `start`/`end`, a notch for `center`.
   * With the default `corner`, its tip sits at `offset`; turned the other way, the box's edge
   * does. Shown by default (size 4, pointing toward the spectrum's bottom
   * or the waterfall's top); `false` or `show: false` hides it.
   */
  pointer?: boolean | { show?: boolean; size?: PanelSceneSpectrumNumber; corner?: "top" | "bottom" }
  fontFamily?: string
  size?: PanelSceneSpectrumNumber
  weight?: PanelSceneSpectrumNumber
  italic?: boolean
  /** A line through the text, as a worked station's call wears one. An app without it draws the text plain. Extension API 35. */
  strikethrough?: boolean
  color?: string
  background?: string
  borderColor?: string
  borderWidth?: PanelSceneSpectrumNumber
  /**
   * `near` draws the border on only the edge facing the one `offset` measures from — under the
   * text on the spectrum, over it on the waterfall. Default `all`; an app without it draws all.
   */
  borderEdges?: "all" | "near"
  /**
   * The box runs from the tops of the text's capitals to its baseline, rather than over its whole
   * line: `align` and `offset` place the baseline or the capitals' tops, and descenders hang past
   * the box. An app without it boxes the whole line. Extension API 22.
   */
  baseline?: boolean
  /**
   * Hz from `hz` the box covers at the least — a spot's passband: where they lie further apart than
   * the box is long, the box runs from one to the other and the text is centered in it; otherwise
   * `align` places it. An app without it draws the box as `align` places it. Extension API 22.
   */
  stretch?: { from: PanelSceneSpectrumNumber; to: PanelSceneSpectrumNumber }
  /**
   * Drawn as a line `width` pixels wide (four fifths of the box with `true`; the box's whole width
   * with `'box'`, extension API 22) where the box's near border would be, the
   * box itself only while the pointer is on the line or on it, over any annotation it would overlap,
   * which waits meanwhile: a label there is no room for, shown on demand. A touch with nothing
   * hovered opens it first; a click on it open is a click on the annotation. Extension API 20.
   */
  collapsed?: boolean | { width?: number | "box" }
  /**
   * Default 2. `{ x, y }` (extension API 22) pads across the text and above and below it, upright
   * on the screen, apart; an app without it pads by 2.
   */
  padding?: PanelSceneSpectrumNumber | { x?: PanelSceneSpectrumNumber; y?: PanelSceneSpectrumNumber }
  /**
   * Up to 32 lines shown under the text while the pointer is on it, or a touch has opened it — the
   * spots a label stands for — hanging down the screen from where the box stands, over any
   * annotation it would overlap. A line may have an icon, as the annotation's own; where any line
   * has one, every line's text starts past an icon's room, so the lines' text lines up. Extension
   * API 22.
   */
  more?: (string | { text: string; icon?: { name: string; color?: string } })[]
  /**
   * A short count or tag after the text, a little smaller, in a pill: `color` its ink (the text's
   * by default), `background` the pill's fill (a translucent gray by default). Extension API 22.
   */
  badge?: { text: string; color?: string; background?: string }
  /**
   * A border on the edge facing the one `offset` measures from — the axis's side — drawn while it is
   * open with its `more` lines. Width default 2. Extension API 22.
   */
  openBorder?: { color: string; width?: PanelSceneSpectrumNumber }
  /** Its box's fill while it is open with its `more` lines, in place of `background`. Extension API 22. */
  openBackground?: string
  /** Default 2. */
  radius?: PanelSceneSpectrumNumber
  event?: string
  /** Opened where it is clicked, in place of an `event`. Extension API 17. */
  menu?: { label: string; event: string }[]
  /**
   * Sent as a click sends `event` when it is right-clicked, with the same `at` (its `line` on an
   * open list): what the scene does to it there, such as take it down. An app without it does
   * nothing on a right-click. Extension API 22.
   */
  secondaryEvent?: string
  /**
   * An MDI or `fa-` icon before the text, at its size, in `color` or the text's. An app without it
   * draws the text alone.
   */
  icon?: { name: string; color?: string }
}

/** `color` and `width` draw a line, or an area's edges; `fill` fills an area. */
export interface PanelSceneSpectrumStyle {
  color?: string
  width?: PanelSceneSpectrumNumber
  fill?: string
}

/**
 * A line at `at`, or an area between `from` and `to`, in Hz from the tuned frequency — from the
 * middle of the sweep with `anchor: "center"` (a Flex's panadapter is not centered on its slice),
 * or as frequencies with `anchor: "absolute"` (a band edge, a segment). On the spectrum an area
 * draws behind the trace and a line in front of it unless `behind` — which absolute ones default to.
 * On the waterfall all of it draws over the rows. A part with no style is not drawn on.
 */
export interface PanelSceneSpectrumOverlay {
  at?: PanelSceneSpectrumNumber
  from?: PanelSceneSpectrumNumber
  to?: PanelSceneSpectrumNumber
  anchor?: "vfo" | "center" | "absolute"
  behind?: boolean
  /** The spectrum's style; `pan` is its name before extension API 17. */
  spectrum?: PanelSceneSpectrumStyle
  pan?: PanelSceneSpectrumStyle
  waterfall?: PanelSceneSpectrumStyle
  /**
   * An area's look for the trace and its fill over its frequencies; what it leaves out is the
   * control's, and a later area's covers an earlier one's. Not on a line. Extension API 17.
   */
  trace?: PanelSceneSpectrumTrace
}

/**
 * A color at a level on the spectrum: `noise` and dB above it (`noise+3db`), or the spectrum's
 * edges and a share of its height (`spectrum:bottom+40%`). Placed by the noise, a stop waits for
 * the app's estimate, the stops spread evenly meanwhile.
 */
export interface PanelSceneSpectrumStop {
  color: string
  at: PanelSceneSpectrumAcross
}

/** The trace's look over an overlay's area; `colors` and `fillColors` by level, as the control's. */
export interface PanelSceneSpectrumTrace {
  color?: string
  /** 0.25–8. */
  width?: PanelSceneSpectrumNumber
  dashed?: boolean
  /** In place of `color`. */
  colors?: string[] | PanelSceneSpectrumStop[]
  fill?: string
  /** In place of `fill`. */
  fillColors?: string[] | PanelSceneSpectrumStop[]
}

/**
 * A bearing on a rotator map: `heading` or `target` (a rotator's), `call` (the station in the call
 * field), or `az:` and degrees or a scene value — then degrees added: `heading+15deg`, `az:120`,
 * `az:aimDeg-5deg`. A number is that many degrees from north.
 */
export type PanelSceneRotatorAngle = string | number

/**
 * A distance from the station along a bearing: `rim` or `center`, then any of `±<n>%` (a share of
 * the way to the rim), `±<n>km`, `±<n>mi` (on the ground) and `±<n>px` — `rim-8px`, `60%`,
 * `1000km`. A number is pixels.
 */
export type PanelSceneRotatorRadius = string | number

/**
 * Where a rotator map layer puts something: a bearing and a distance (`az`, `r`), a place on Earth
 * (`lat`, `lon`), the station in the call field (`place: 'call'`), or a share of the way along an
 * earlier line layer (`on`, `along`: 0 its start, 1 its end) — then screen pixels that do not turn
 * with the bearing (`dx` right, `dy` down).
 */
export interface PanelSceneRotatorPoint {
  az?: PanelSceneRotatorAngle
  r?: PanelSceneRotatorRadius
  lat?: number
  lon?: number
  place?: "call"
  on?: string
  along?: number
  dx?: number
  dy?: number
}

/**
 * Something a rotator map draws over the map, in order, each over the ones before. `defaults` takes
 * nothing but its `id`: the app's own beam, target (`target`), heading (`heading`) and call marker,
 * drawn at that place in the list, so a scene can draw under and over them.
 */
export interface PanelSceneRotatorLayer {
  id: string
  kind: "line" | "wedge" | "circle" | "text" | "svg" | "defaults"
  /** A line's ends; `head` makes the end an arrow's point. */
  from?: PanelSceneRotatorPoint
  to?: PanelSceneRotatorPoint
  head?: { width: number; length: number }
  /** A circle's, text's or artwork's place. */
  at?: PanelSceneRotatorPoint
  /** A wedge's two bearings, clockwise from the first, and its distances (from the centre to the rim when omitted). */
  az?: PanelSceneRotatorAngle
  az2?: PanelSceneRotatorAngle
  r?: PanelSceneRotatorRadius
  r2?: PanelSceneRotatorRadius
  /** The rotator its `heading` and `target` are, an id or a rotator source's name; omitted, the control's. */
  rotator?: string
  color?: string
  fill?: string
  /** In place of `color`, and of `fill`, while its rotator is turning to a target. */
  turningColor?: string
  turningFill?: string
  /**
   * A line's casing, a pixel wider either side under it and round its head; or a wedge's, a pixel
   * along the outside of each straight side (not inside, nor along its arcs, which mostly lie on the
   * rim): to stand off what it crosses.
   */
  casing?: string
  width?: PanelSceneSpectrumNumber
  dashed?: boolean
  /** A circle's radius, in pixels. */
  radius?: PanelSceneSpectrumNumber
  /** Text: words, a scene value, or one of the map's own readings — the rotator's, or this layer's place's bearing and distance. */
  text?: string
  value?: string
  show?: "heading" | "target" | "elevation" | "bearing" | "km" | "mi"
  decimals?: number
  prefix?: string
  suffix?: string
  /** Which end of the text, and which edge, is at its place; `center` by default. */
  align?: "start" | "center" | "end"
  valign?: "top" | "center" | "bottom"
  size?: PanelSceneSpectrumNumber
  weight?: PanelSceneSpectrumNumber
  fontFamily?: string
  italic?: boolean
  background?: string
  padding?: PanelSceneSpectrumNumber
  /** Artwork, drawn upright and centred on its place, `svgWidth` by `svgHeight` pixels (24 by default). */
  svg?: string
  svgWidth?: number
  svgHeight?: number
  /** Sent as `activate` when clicked, with the bearing clicked as `value` and the layer's id as `layer`. */
  event?: string
  /** Opens where clicked, and sends the item picked the same way. */
  menu?: { label: string; event: string }[]
  /** A click turns the rotator toward this layer's place. */
  aim?: boolean
  /**
   * `false` draws it past the rim, where it is otherwise cut: an arrow's head or a label on the
   * edge. The rim's line is drawn just before the first decoration with `clip: false`, over the cut
   * ones listed before it and under everything after.
   */
  clip?: boolean
  /**
   * A drag turns the rotator: to where the pointer points (`turn`), or by `degPerPx` degrees for
   * every pixel along `axis`. The rotator is told once, on release.
   */
  drag?: "turn" | { axis: "x" | "y"; degPerPx?: number }
}

/** Tick marks or labels on a rotator map's rim, every `every` degrees or at the bearings in `at`. */
export interface PanelSceneRotatorRimMarks {
  every?: number
  at?: number[]
  /** A label's words, one for each of `at`; omitted, the bearing in degrees. */
  text?: string[]
  color?: string
  /** A tick's length and width, in pixels. */
  length?: number
  width?: number
  /** A label's size and weight, and how far inside the rim it sits (outside where negative). */
  size?: number
  weight?: number
  offset?: number
}

/** A `rotatorMap` control (extension API 23). */
export interface PanelSceneRotatorMap {
  /** A rotator's id from `listEquipment`, an address by role (API 35), or the name of a rotator in the scene's `sources`; omitted, the station's first. */
  rotator?: string
  /** The map's centre; omitted, the operation's location. On a `map` (extension API 25), the place in the view's middle until the operator pans. */
  home?: { lat: number; lon: number }
  map?: {
    palette?: "color" | "gray" | "muted" | "contrast" | "teal"
    sea?: string
    land?: string
    coast?: string
    borders?: string
    /** The lines between states and provinces, drawn as the view closes in, as opaque as this color is. */
    divisions?: string
    graticule?: string
    background?: string
    /** The night side, shaded; on by default. */
    grayline?: boolean
    /** `false`: a bare compass, no map. */
    world?: boolean
  }
  /** The map's edge: a circle with the whole Earth in view, a rounded box zoomed in. Omitted, ticks every 10° and N, E, S, W. */
  rim?: { color?: string; width?: number; background?: string; ticks?: PanelSceneRotatorRimMarks[]; labels?: PanelSceneRotatorRimMarks[] }
  /** Circles at distances on the ground, with labels at bearings on them. */
  rings?: {
    distance: number
    unit?: "km" | "mi"
    color?: string
    width?: number
    dashed?: boolean
    labels?: { az: number; text?: string; size?: number; color?: string }[]
  }[]
  /**
   * 1 fits the whole Earth; omitted, 1 to 20. `initial` may name a scene value. On a `map` (extension
   * API 25) a zoom level instead: 0 fits the whole world, each step closer doubles the scale; omitted, 0 to 10.
   */
  zoom?: { min?: number; max?: number; initial?: PanelSceneSpectrumNumber }
  /**
   * Where the station may be panned: within the `square` around the circle the widest zoom draws, or
   * anywhere in the `pane` (the default) — no nearer that area's edge than `margin` percent of the
   * pane's shorter side (10 by default). Further in, the far side of the Earth would show.
   */
  pan?: {
    area?: "square" | "pane"
    margin?: number
    /**
     * Where the station is panned to until the operator pans, in pixels from the pane's middle, numbers
     * or scene values: a panel keeping where the operator left the view gives back the last pan's
     * `commit`, whose `at` carries `x` and `y`.
     */
    x?: PanelSceneSpectrumNumber
    y?: PanelSceneSpectrumNumber
    /**
     * On a `map` (extension API 25): what the view may be panned over; omitted, the whole world. An `east`
     * less than `west` crosses the antimeridian. The globe takes none.
     */
    bounds?: { north: number; south: number; west: number; east: number }
    /**
     * On a `map` (extension API 25): the view zooms out no further than the world, or the bounds,
     * fills the pane's height, pole to pole, whatever the pane's width. Without it the map zooms out
     * until all of it shows, centered.
     */
    cover?: boolean
    /**
     * On a `map` (extension API 25) that goes round the world (no `bounds`, not azimuthal): the world
     * repeats east and west across spare width, its markers and lines with it (the default). `false`
     * shows it once, centered, and a pan east or west turns it under the view. Robinson, whose edges
     * are curves, never repeats.
     */
    repeat?: boolean
  }
  /** The default decorations' beam, in degrees (30 by default; 0 draws none); an antenna whose device reports its own beam is drawn with that. */
  beamWidth?: PanelSceneSpectrumNumber
  /** How close, in pixels, a click near the station in the call field turns to its exact bearing. */
  snap?: number
  /**
   * The only bearings the antenna can point at — a 4-square's four, a switched array's eight. A
   * click, an aim and a drag each land on the nearest; omitted, any bearing.
   */
  stops?: number[]
  /**
   * Scene values the control writes: the rotator's heading — the last it gave, kept while it is not
   * connected and answering, which `status` tells — its target and elevation, the pointer's bearing
   * and distance, the zoom.
   */
  headingDeg?: string
  targetDeg?: string
  elevationDeg?: string
  hoverAz?: string
  hoverKm?: string
  zoomValue?: string
  /**
   * A scene string the control writes with the rotator's state, for a `when` to test: `connected`,
   * `turning`, `stale`, `connecting`, `disconnecting`, `disconnected`, `error`, or `none` with no
   * rotator.
   */
  status?: string
  /**
   * Other rotators whose readings the map writes too — those the scene draws beside the control's
   * own, by their `rotator` — each into the scene values and string named.
   */
  rotators?: { rotator: string; headingDeg?: string; targetDeg?: string; status?: string }[]
  /** The app's heading readout, and its connect, stop and whole-map buttons; on by default. */
  hud?: boolean
  actions?: boolean
  /**
   * Up to 256 lines, wedges, circles, text and artwork placed by bearing and distance or by place
   * on Earth. Omitted, the app's own: the beam, the target, the heading and the station in the call
   * field.
   */
  decorations?: PanelSceneRotatorLayer[]
}

/**
 * A number that follows a map's zoom: one value, or stops `[[zoom, value], …]` rising with the zoom,
 * read between two as a straight line and held past the first and the last. At most 16.
 */
export type PanelSceneMapZoomed = number | [number, number][]

/** How a map's marker, line or circle is drawn; a named style, or the same fields on the item, over its style's. */
export interface PanelSceneMapLook {
  /** A marker's or a circle's inside; a circle without one is its edge alone. */
  fill?: string
  /** A marker's or a circle's edge, or a line. */
  color?: string
  /** Drawn a pixel wider either side under a line or a circle's edge, or round a marker. */
  casing?: string
  /** A marker's radius, in pixels (4). */
  radius?: PanelSceneMapZoomed
  /** A line's or a circle's width, or a marker's edge's, in pixels (1.5, 1.5 and 1). */
  width?: PanelSceneMapZoomed
  dashed?: boolean
}

/** A map's marker, line or circle: its look, and what a click on it does. */
export interface PanelSceneMapItem extends PanelSceneMapLook {
  id: string
  /** A name from the map's `styles`. */
  style?: string
  /** Sent as `activate`, `layer` the item's id and `at` where it is. */
  event?: string
  /** Opened where clicked; the item picked is sent as `event` is. */
  menu?: { label: string; event: string }[]
}

export interface PanelSceneMapMarker extends PanelSceneMapItem {
  lat: number
  lon: number
}

/**
 * Words set along a line or a circle's edge, as a contour's are, the edge cut under them. Placed where
 * the view shows the edge, as near a circle's north or a line's middle as they fit, and moved along it
 * as the operator pans; `az` or `along` holds them in one place, hidden while it is out of view.
 */
export interface PanelSceneMapLabel {
  /** Its font size in pixels (11). */
  size?: number
  /** Omitted, the edge's; with a halo of the look's `casing` where it has one. */
  color?: string
}

/** A line's label: its words, and where along it they sit. */
export interface PanelSceneMapLineLabel extends PanelSceneMapLabel {
  text: string
  /** The share of the way from its start the label sits at, 0 to 1, running on past an end. */
  along?: number
}

/** A circle's label: its words, or its distance. */
export interface PanelSceneMapCircleLabel extends PanelSceneMapLabel {
  /** Omitted, its distance. */
  text?: string
  /** The distance's unit. Omitted, the operator's. */
  unit?: "km" | "mi"
  /** The bearing from its middle the label sits at. */
  az?: number
}

/**
 * The way between places, each a marker's `id` or a place: from `from` to `to`, or through 2 to 4,096
 * `points`. Each step is a great circle.
 */
export interface PanelSceneMapLine extends PanelSceneMapItem {
  from?: string | { lat: number; lon: number }
  to?: string | { lat: number; lon: number }
  points?: (string | { lat: number; lon: number })[]
  /** Runs on from the last of `points` back to the first: a contour. */
  closed?: boolean
  /** Its words, or the label's fields. */
  label?: string | PanelSceneMapLineLabel
}

/**
 * A picture laid on the map by its `corners` (top left, top right, bottom right, bottom left, the right
 * edge east of the left), or by `bounds`, the box between two parallels and two meridians. Its inside
 * falls evenly in latitude and longitude between them, so a plate carrée picture given its edges lands
 * where it shows, in every projection. `image` as a layer's.
 */
export interface PanelSceneMapImage {
  id: string
  image: string
  corners?: [PanelSceneMapPlace, PanelSceneMapPlace, PanelSceneMapPlace, PanelSceneMapPlace]
  /** An `east` less than `west` crosses the antimeridian. */
  bounds?: { north: number; south: number; west: number; east: number }
  /** 0 to 1; 1 by default. */
  opacity?: number
}

/** A place on the map. */
export type PanelSceneMapPlace = { lat: number; lon: number }

/**
 * The places `km` round `at`, a marker's `id` or a place: a distance from it, drawn as its edge in
 * `color` and `width`, filled with `fill` when it has one. A click on the edge is the circle's.
 */
export interface PanelSceneMapCircle extends PanelSceneMapItem {
  at: string | { lat: number; lon: number }
  /** More than 0, at most 20,015, half the way round the Earth. */
  km: number
  /** `true`, its distance; its words; or the label's fields. */
  label?: boolean | string | PanelSceneMapCircleLabel
}

/**
 * A `map` control (extension API 25): the world in a projection, zoomed and panned by the operator,
 * with markers, the great circles between them, and circles of a distance round them. It shares `home`, `map`, `zoom`, `pan`,
 * `zoomValue`, `actions` and `gestures` with the rotator map.
 */
export interface PanelSceneMap {
  /**
   * `mercator` (Web Mercator, the default), `equirectangular` (plate carrée), `miller`, `patterson`,
   * `azimuthal` (equidistant), `robinson`, or `globe` (extension API 26): the Earth seen from afar,
   * its far half hidden, turned by a drag with north kept up.
   */
  projection?: "mercator" | "equirectangular" | "miller" | "patterson" | "azimuthal" | "robinson" | "globe"
  /**
   * How strongly the globe's face is shaded to look round, 0 to 2: its light and its shade, scaled
   * together. 1, the default, as the host draws it; 0, flat. The other projections take none. Extension
   * API 26.
   */
  depth?: number
  /**
   * The air round the globe, a glow fading out past its rim and a band of it just inside. `false`,
   * none; omitted or `true`, the host's; an object, the scene's own: `color` as `#RRGGBB`, or
   * `#AARRGGBB` for how strong it is at the rim, and `width`, 0 to 0.5, how far past the rim it
   * reaches as a share of the globe's radius (0.08). The other projections take none. Extension
   * API 26.
   */
  atmosphere?: boolean | { color?: string; width?: number }
  /**
   * The azimuthal map's middle. Omitted, `home` as the scene last moved it: a `home` that gives back
   * where the operator's pan settled moves neither. The other projections go on round the world as
   * the view pans east or west, and take none.
   */
  origin?: { lat: number; lon: number }
  /** Up to 64 looks, by name, for markers, lines and circles to take by `style`. */
  styles?: Record<string, PanelSceneMapLook>
  /** Up to 4,096, drawn over the lines, a later one over an earlier. */
  markers?: PanelSceneMapMarker[]
  /** Up to 1,024, going at most 262,144° round the Earth in all, a step shorter than a degree counting as one. */
  lines?: PanelSceneMapLine[]
  /** Up to 256, drawn under the lines, a later one over an earlier. */
  circles?: PanelSceneMapCircle[]
  /** Up to 16 pictures laid on the land, under the night, the outlines and the circles, a later one over an earlier. Extension API 25. */
  images?: PanelSceneMapImage[]
  /** Scene values the control writes: the place under the pointer. */
  hoverLat?: string
  hoverLon?: string
  /**
   * Milliseconds, 250 to 10,000: a mouse pointer resting that long on the map sends `gesture: 'dwell'`
   * with `at`, and its next move, a click, a wheel or leaving the map `gesture: 'dwellEnd'`. Extension API 28.
   */
  dwell?: number
}

/** One stretch of a `richText` control's text, in one style. */
export interface PanelSceneTextRun {
  /** The text; `\n` breaks the line. */
  text: string
  /** Sent as the event's `layer`, telling apart two runs that send the same event. */
  id?: string
  /** Sent as the action, with `activate`, when the run is tapped. */
  event?: string
  /** Opened on a right-click or a long press, and on a tap when the run has no `event`. Picking an item sends its event. */
  menu?: { label: string; event: string }[]
  /** `#RRGGBB`, `#AARRGGBB` or a theme color's name; omitted, the text's own. */
  color?: string
  /** Drawn behind the run's glyphs, in the same notations as `color`. */
  background?: string
  /** 100 to 900; omitted, the style's own. The `mono` face draws 100 to 700. */
  weight?: number
  italic?: boolean
  underline?: boolean
  /** A line through the run, as for a word struck out. */
  strikethrough?: boolean
  /** The typography role the run is drawn in, in place of the control's. */
  style?: "body" | "label" | "title" | "display" | "mono"
  /** Draws the run as a box this many logical pixels wide, on one line: its background a pill filling it, its text centred and cut short past it. */
  width?: number
}

/** A `richText` control (extension API 35). Its `style` is the typography role every run starts from. */
export interface PanelSceneRichText {
  /** At most 2,000, holding at most 20,000 characters together. */
  runs?: PanelSceneTextRun[]
  /** Keeps the end in view as runs are added, until the operator scrolls back; scrolling to the end again follows again. */
  followEnd?: boolean
}

export interface PanelSceneControl extends PanelSceneSpectrum, PanelSceneRotatorMap, PanelSceneMap, PanelSceneRichText {
  id: string
  label: string
  kind: PanelSceneControlKind
  /**
   * A button can open a native dropdown. Picking an item sends its event as the action. On a knob
   * (extension API 7) a click opens it, while a scroll or a drag still turns the knob.
   */
  menu?: { label: string; event: string }[]
  /**
   * The control's rect over the artwork, in scene units. Required for the drawn kinds.
   * A native control omits all four to be placed by `layout` instead.
   */
  x?: number
  y?: number
  width?: number
  height?: number
  /**
   * With a rect: the id of the layer this control paints directly after, so later layers draw
   * over it. Omitted, the control paints above every layer.
   */
  after?: string
  /** Omit event for local-only interaction (for example a chart inspection cursor). */
  event?: string
  /** `slider`, `knob`, `nativeSlider` and `nativeTextField` only: send coalesced change events while dragging or typing, plus the final commit. */
  continuous?: boolean
  /**
   * The name of the value this control shows and sets: in `values`, or in `strings` for a string kind.
   * A choice's string must be `""` or one of its `options` (each part, for `multi`). `nativeButton` takes none.
   */
  value?: string
  /** Choices for `nativeDropdown`, `nativeRadio` and `nativeSegmented`. Values are unique. */
  options?: { label: string; value: string }[]
  /** `nativeSegmented` only: choose several. */
  multi?: boolean
  /** Shown but inert: no clicks, drags, keys or screen-reader adjustments act on it. */
  disabled?: boolean
  /** In a scene with `scroll`: placed over the pane, in pane coordinates, not scrolled. Needs a rect. Extension API 12. */
  fixed?: boolean
  /**
   * The cell it is drawn in, its rect in that cell's coordinates; needs a rect, and an `after`
   * names a layer in the same cell. Not with `fixed`. Extension API 23.
   */
  cell?: string
  /**
   * A drawn control only (`button`, `slider`, `knob`): while the pointer is over it, the scene value
   * `value` reads `to`, set by the host with no call to the extension; leaving puts back the scene's
   * own value. Artwork bound to it lights up under the pointer — a spot's line with its call.
   * Survives renders while the pointer stays. Extension API 12.
   */
  hoverSet?: { value: string; to: number }
  /**
   * A `button` only: a click sends, as the event's `value`, where along the button's longer side it
   * landed — 0 at its top or left end, 1 at its bottom or right — so a scale can be clicked at a
   * place. Keys and screen readers activate it with no value, as does an app before this. It needs an
   * `event`, and takes no `menu`, whose click opens the menu instead. Extension API 12.
   */
  tapAt?: boolean
  /**
   * 0 to 1, fixed or bound like a layer's. At 0 the control is gone: it takes no clicks,
   * keyboard focus or screen-reader node. Anything between is only drawn fainter.
   */
  opacity?: number | SceneBinding
  /** Shown only while this holds, hidden as at opacity 0. Extension API 13. */
  when?: SceneCondition
  /** `nativeButton` only. Default `filled`. */
  /** `icon` (extension API 23) draws the `icon` alone, its `label` its name for a screen reader. */
  variant?: "filled" | "tonal" | "outlined" | "text" | "icon"
  /** `nativeButton` and `nativeChip`: a Material Design Icons name, such as `radio-tower`. */
  icon?: string
  /** `nativeTextField` and `nativeDropdown`: shown while empty. */
  placeholder?: string
  /** `nativeText` and `richText` only: a typography role from the render environment. Default `body`. */
  style?: "body" | "label" | "title" | "display" | "mono"
  /** `nativeText` only. Default `start`. */
  align?: "start" | "center" | "end"
  min?: number
  max?: number
  step?: number
  /** Equal-width buckets, with one bucket per step (useful for hourly charts). */
  discrete?: boolean
  /** Inspect on hover. Only allowed on local-only sliders; touch/keyboard also work. */
  hover?: boolean
  /** Accessible descriptions indexed by (value - min) / step. */
  valueLabels?: string[]
  /** Knobs use relative horizontal/upward dragging. Value per scene unit; default 1. */
  sensitivity?: number
  /**
   * A knob only: a drag moves the value the other way — content held under the finger, scrolled
   * by dragging, rather than a dial turned. Scrolling is unchanged. Extension API 12.
   */
  invertDrag?: boolean
  /** A slider or knob only: a scroll moves the value the other way, down and left raising it. Extension API 23. */
  invertScroll?: boolean
  /**
   * A slider or knob only: it also takes the scrolls that land on drawn buttons over it — labels
   * drawn over a knob that scrolls the artwork. A native control, a `blocksPointer` layer or another
   * slider or knob in between keeps the scroll. Extension API 12.
   */
  scrollThrough?: boolean
  /**
   * A knob's second axis: with `valueY`, horizontal scrolling, dragging and the left/right keys set
   * `value`, and vertical ones (and up/down) set `valueY` — sent as its own event, `eventY`, which a
   * knob with an `event` must give, different from it. Its range and feel are `minY`, `maxY`, `stepY`
   * and `sensitivityY`. Extension API 7.
   */
  valueY?: string
  eventY?: string
  minY?: number
  maxY?: number
  stepY?: number
  sensitivityY?: number
}

export interface PanelSceneEvent {
  controlId: string
  action: string
  phase: "activate" | "change" | "commit"
  sequence: number
  /** The control's number, for a control bound to `values`. */
  value?: number
  /** The control's string, for a control bound to `strings`. */
  text?: string
  /** The `id` of the band scope annotation clicked; `value` is its frequency. */
  annotation?: string
  /**
   * The `id` of the band scope layer clicked, `value` the frequency clicked (extension API 17); or of
   * the rotator map decoration clicked, `value` the bearing clicked (extension API 23).
   */
  layer?: string
  /**
   * A band scope's zoom (`value` the width in Hz), pan (`value` its middle), split (`value` the
   * spectrum's share of the height), or a drag on its level strip: `floor` (dB added to the radio's
   * floor), `range` (the spectrum's height in dB) or `speed` (waterfall rows a second). API 17.
   * `waterfallFloor`, an Alt-drag along the waterfall's part of the strip (`value` the scene's
   * `waterfallFloor`, the whole length moving it 12 dB). API 23.
   * A rotator map's zoom (`value` the zoom, 0 for the whole map again) or pan (`at.x` and `at.y`
   * where the station is, in pixels from the pane's middle). API 23.
   * A map's zoom (`value` the zoom), pan (`at.lat` and `at.lon` the view's middle) or `reset`, its
   * whole-map button, back to the scene's own view. API 25.
   */
  gesture?: "zoom" | "pan" | "split" | "floor" | "range" | "speed" | "waterfallFloor" | "reset" | "dwell" | "dwellEnd"
  /**
   * Where a band scope annotation or layer (extension API 17), or a rotator map decoration (extension
   * API 23), was clicked; on a map (extension API 25), the place clicked, or the marker's.
   */
  at?: PanelSceneSpectrumClick
  /**
   * The modifier keys held as the event was sent, on a keyboard; omitted with none. `meta` is
   * Command on a Mac and the Windows key elsewhere. Extension API 31.
   */
  modifiers?: ("alt" | "shift" | "control" | "meta")[]
}

/** Where a click on a band scope, a rotator map or a map landed. */
export interface PanelSceneSpectrumClick {
  /** Pixels in the control, the ones a layer's `px` measures. */
  x: number
  y: number
  /** In scene units, for a band scope placed by a rect over the artwork. */
  sceneX?: number
  sceneY?: number
  part?: "spectrum" | "axis" | "waterfall"
  /** The frequency clicked. */
  hz?: number
  /** On the spectrum, the level clicked: dB on the radio's own scale, not calibrated dBm. */
  db?: number
  /** On the spectrum, dB above the noise as the app estimates it. */
  aboveNoiseDb?: number
  /** On the waterfall, how old the row clicked is. */
  ageSeconds?: number
  /** On the waterfall, when the row clicked was taken, on the app's clock. */
  atMillis?: number
  /** On a rotator map, the bearing from the station clicked. Extension API 23. */
  bearing?: number
  /** On a rotator map, how far from the station the point clicked is on the ground. Extension API 23. */
  km?: number
  /** On a map, the place clicked. Extension API 25. */
  lat?: number
  lon?: number
  /**
   * On an annotation open with its `more` lines, the line clicked: 0 its own text, 1 the first of
   * `more`. Extension API 22.
   */
  line?: number
}

/**
 * Patch only named scene values and strings. The host ignores stale responses. `config` (extension
 * API 23) writes this placement's own config, keys its descriptor declares (its `form`'s fields and
 * `config`), and renders it again; an answer carrying only that gives `values: {}`. An event from the pane's
 * menu (`PanelContent.menu`) has `controlId: "menu"`, and a file imported there (`PanelDescriptor.file`)
 * `controlId: "file"`, `action: "file"` and its `text`.
 */
export interface PanelSceneEventResult {
  values: Record<string, number>
  strings?: Record<string, string>
  config?: Record<string, JSONValue>
  /** The scene changed in place, at once, ahead of the render the event is followed by. Extension API 25. */
  patch?: PanelScenePatch
  /** An `http` or `https` page to open in the browser, as the operator's click asked. Extension API 31. */
  openUrl?: string
  /** Closes the pane `host.showPanel` opened, once the rest of the answer is kept. A placed pane ignores it. Extension API 35. */
  close?: boolean
}

/**
 * A place in a scene: the keys of objects, and the `id`s of items in lists of them, so
 * `["controls", "map", "markers", "pin-3"]` is the marker `pin-3` of the control `map`. Extension API 25.
 */
export type PanelScenePath = string[]

/**
 * One step of a scene patch. `set` puts `value` at the path: a key's value, or the item with that `id`,
 * added at the end of its list when the list has none. `merge` lays `value`'s fields over the object
 * there, a `null` field removing that one. `remove` takes the key or item away. `insert` adds `value`,
 * an item with a new `id`, to the list the path names, before the item `before` or at the end.
 * Extension API 25.
 */
export type PanelScenePatchStep =
  | { set: PanelScenePath; value: JSONValue }
  | { merge: PanelScenePath; value: { [key: string]: JSONValue } }
  | { remove: PanelScenePath }
  | { insert: PanelScenePath; value: { id: string; [key: string]: JSONValue }; before?: string }

/** Steps applied in order, at most 8,192, each path at most 16 deep; refused whole if one cannot apply. Extension API 25. */
export type PanelScenePatch = PanelScenePatchStep[]

/** A fixed-size piece of a scene, in logical pixels; see `PanelScene.cells`. Extension API 23. */
export interface PanelSceneCell {
  id: string
  width: number
  height: number
}

/**
 * The colors every app tells in the render environment, by name: the ones a grid's style has
 * taken since extension API 23. From extension API 34 a scene names any of `ThemeColors`, wherever
 * it takes a color.
 */
export type PanelColorRole =
  | "surface"
  | "surfaceContainer"
  | "onSurface"
  | "onSurfaceVariant"
  | "accent"
  | "primary"
  | "onPrimary"
  | "secondary"
  | "outline"
  | "outlineVariant"
  | "error"
  | "onError"

/**
 * A grid's box, drawn by the app around its slots. Colors are a theme color's name or `#RRGGBB` /
 * `#AARRGGBB`. Extension API 23.
 */
export interface PanelSceneGridStyle {
  background?: PanelColorRole | string
  border?: { color: PanelColorRole | string; width?: number }
  radius?: number
  /** Above the slots, in the label typography. Up to 256 characters. */
  title?: string
}

/**
 * Flutter's Row, Column and Wrap, with Flexible, Spacer and SizedBox as fields, and a grid.
 * Sizes are logical pixels, like the render environment's. At most 12 deep and 512 nodes (8 and
 * 128 before extension API 23).
 *
 * - `{row: [...]}` / `{column: [...]}` / `{wrap: [...]}` lay out their children.
 * - `{grid: [...]}` puts its children in slots, row by row in order; see `unit`. Extension API 23.
 * - `{control: "id"}` places a native control that has no rect. Each appears exactly once.
 * - `{cell: "id"}` places a cell at its own size. Each appears exactly once. Extension API 23.
 * - `{scene: true}` places the artwork, scaled to fit. At most once.
 * - `{spacer: flex}` takes a share of the free space.
 *
 * A text field or dropdown given no width (a row child without `flex` or `width`) is 200 wide.
 */
export type PanelSceneLayoutNode = (
  | { row: PanelSceneLayoutNode[] }
  | { column: PanelSceneLayoutNode[] }
  | { wrap: PanelSceneLayoutNode[] }
  | { grid: PanelSceneLayoutNode[] }
  | { control: string }
  | { cell: string }
  | { scene: true }
  | { spacer: number }
) & {
  /**
   * A grid's slot, `[width, height]`. The outermost grid needs one; a grid within a grid takes
   * its parent's unless it names its own. Extension API 23.
   */
  unit?: [number, number]
  /** A grid's space between slots, across and down, or one number for both; inherited like `unit`. Extension API 23. */
  gap?: number | [number, number]
  /**
   * A grid's width in slots; past the room it is given, it scrolls sideways on its own. Omitted,
   * as many as fit, wrapping onto new rows. Extension API 23.
   */
  columns?: number
  /** A grid's box, drawn by the app. Extension API 23. */
  style?: PanelSceneGridStyle
  /**
   * A grid's direct child only, never a grid: the slots it takes, `[across, down]`. Omitted, a cell
   * takes the slots its size covers and anything else one. A grid within a grid has no span: one
   * with `columns` takes the slots its content needs, and one that wraps a whole row. Extension API 23.
   */
  span?: [number, number]
  /** Only on a row or column's direct child: share the free space, like Expanded (`tight`, the default) or Flexible (`loose`). */
  flex?: number
  fit?: "tight" | "loose"
  width?: number
  height?: number
  /** All sides, or `[start, top, end, bottom]`. */
  padding?: number | [number, number, number, number]
  /** Gap between children; for a wrap, between items in a run. */
  spacing?: number
  /** Wrap only: gap between runs. */
  runSpacing?: number
  mainAxisAlignment?: "start" | "center" | "end" | "spaceBetween" | "spaceAround" | "spaceEvenly"
  /** `stretch` on a row or column only. */
  crossAxisAlignment?: "start" | "center" | "end" | "stretch"
}

/** @deprecated Renamed to `PanelScene`. */
export type SvgScene = PanelScene
/** @deprecated Renamed to `PanelSceneLayer`. */
export type SvgSceneLayer = PanelSceneLayer
/** @deprecated Renamed to `PanelSceneControl`. */
export type SvgSceneControl = PanelSceneControl
