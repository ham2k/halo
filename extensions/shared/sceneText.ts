// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Text for a scene, whose text layers draw one line each and cut what does
// not fit: a sentence longer than its pane goes on as many layers as it
// takes. The Skimmer and Signals panes say they are experimental this way.

import type { PanelSceneLayer } from "../sdk/src/panelScene.ts"
import type { PanelEnvironment } from "../sdk/src/types.ts"

/// A character's width, as a share of the font's size: wide enough for a
/// proportional font's wider letters, so a line estimated to fit does.
const CHAR_WIDTH = 0.6

/// `text` broken at its spaces into lines that fit `width` at `fontSize`. A
/// word longer than a line has one of its own, and the layer cuts it.
export function linesOf(text: string, width: number, fontSize: number): string[] {
  const chars = Math.max(1, Math.floor(width / (fontSize * CHAR_WIDTH)))
  const lines: string[] = []
  let line = ""
  for (const word of text.split(/\s+/).filter((w) => w !== "")) {
    if (line !== "" && line.length + 1 + word.length > chars) {
      lines.push(line)
      line = word
    } else {
      line = line === "" ? word : `${line} ${word}`
    }
  }
  if (line !== "") lines.push(line)
  return lines
}

/// One fixed text layer a line, from `y` down, `lineHeight` apart.
export function textLayers(
  id: string,
  text: string,
  at: { x: number; y: number; width: number; lineHeight: number },
  style: { size: number; color: string; fontFamily?: string },
): PanelSceneLayer[] {
  return linesOf(text, at.width, style.size).map((line, i) => ({
    id: i === 0 ? id : `${id}${i}`,
    x: at.x,
    y: at.y + i * at.lineHeight,
    width: at.width,
    height: at.lineHeight,
    fixed: true,
    text: { literal: line, size: style.size, color: style.color, fontFamily: style.fontFamily },
  }))
}

/// The bar across a pane's top saying what it is: `text` on the
/// environment's container color, as tall as its lines need.
export function experimentalBar(
  text: string,
  width: number,
  env: PanelEnvironment,
  pad: number,
  lineHeight: number,
): { layers: PanelSceneLayer[]; height: number } {
  const label = env.typography.label
  const lines = textLayers(
    "experimental",
    text,
    { x: pad, y: pad / 2, width: width - 2 * pad, lineHeight },
    { size: label.fontSize, color: "onSurfaceVariant", fontFamily: label.fontFamily ?? undefined },
  )
  const height = lines.length * lineHeight + pad
  const bar: PanelSceneLayer = {
    id: "experimentalBar",
    x: 0,
    y: 0,
    width,
    height,
    fixed: true,
    svg: `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 ${width} ${height}"><rect width="${width}" height="${height}" fill="${env.colors.surfaceContainer}"/></svg>`,
  }
  return { layers: [bar, ...lines], height }
}
