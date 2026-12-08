// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0

import 'dart:ui';

/// [color] moved [amount] of the way to black. For a color that arrives at
/// run time (a pane's own header, a chip's own fill, whichever accent the
/// logging area wears), where no one token can hold the result; a color the
/// theme knows by one name gets a token that mixes it.
Color towardBlack(Color color, double amount) => Color.lerp(color, const Color(0xFF000000), amount)!;

/// [color] moved [amount] of the way to white. See [towardBlack].
Color towardWhite(Color color, double amount) => Color.lerp(color, const Color(0xFFFFFFFF), amount)!;
