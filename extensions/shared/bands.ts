// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// The amateur bands a modem pane spots on, by their widest allocation in any
// region: a spot's key names its band, so a station moving a few kHz stays
// one spot, and one outside every band is not spotted.

const BANDS: [fromKHz: number, toKHz: number, band: string][] = [
  [1800, 2000, "160m"],
  [3500, 4000, "80m"],
  [5250, 5450, "60m"],
  [7000, 7300, "40m"],
  [10100, 10150, "30m"],
  [14000, 14350, "20m"],
  [18068, 18168, "17m"],
  [21000, 21450, "15m"],
  [24890, 24990, "12m"],
  [28000, 29700, "10m"],
  [50000, 54000, "6m"],
  [144000, 148000, "2m"],
]

export function bandFor(kHz: number): string | null {
  for (const [from, to, band] of BANDS) if (kHz >= from && kHz <= to) return band
  return null
}
