// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Modems (docs/design/modems.md): a radio's signal in, text out. A modem
// reads a tap on one of the engine's sources on a thread of its own, turns
// it into its kind's rate, and runs its kind's decoder over it. What the
// decoder finds — streams, each at a pitch, and the text heard on each —
// waits as JSON lines until the binding takes it, and the binding is told
// there is some at most a few times a second.
//
// Every function here is called from one thread at a time, the Dart isolate
// that owns the modem. A modem on an engine is closed before the engine is
// freed.

#ifndef HALO_MODEM_H
#define HALO_MODEM_H

#include <stdint.h>

#include "halo_audio.h"
#include "halo_audio_engine.h"

#ifdef __cplusplus
extern "C" {
#endif

typedef struct HaloModem HaloModem;

/// A modem of [kind] ("cw", "rtty", "ft8", "ft4") on a tap of the engine's [source]. Posts [token]
/// to [port] when it has events to take, at most every 200 ms, and when it
/// stops by itself: its source closed. NULL, with the reason in [err], for a
/// kind that does not exist or a source that is not one.
HALO_AUDIO_API HaloModem* halo_modem_open(HaloAudioEngine* engine, int32_t source, const char* kind, HaloAudioPort port, int64_t token, char* err,
                                          int err_len);

/// A modem of [kind] fed by [halo_modem_feed] on the caller's thread, with
/// no engine and no thread of its own: for a recording, and for tests.
HALO_AUDIO_API HaloModem* halo_modem_new(const char* kind, char* err, int err_len);

/// Runs [frames] interleaved 48 kHz frames of [channels] channels through
/// an engine-less modem's decoder before returning. 0, or -1 for a modem on
/// an engine.
HALO_AUDIO_API int halo_modem_feed(HaloModem* modem, const float* samples, int frames, int channels);

/// Sets the kind's parameter [key], applied before the next block. 0, -1 for
/// a key the kind does not have, or -2 while the modem has more controls
/// waiting than it takes between blocks.
HALO_AUDIO_API int halo_modem_set(HaloModem* modem, const char* key, double value);

/// Decodes a stream centred on [audio_hz], [width_hz] wide, from the next
/// block on. The stream's id, which its events carry.
HALO_AUDIO_API int64_t halo_modem_track(HaloModem* modem, double audio_hz, double width_hz);

/// Stops decoding [stream], whoever started it; its last event says it is
/// lost. 0, or -1 while the modem has more controls waiting than it takes
/// between blocks.
HALO_AUDIO_API int halo_modem_untrack(HaloModem* modem, int64_t stream);

/// Takes the events waiting, as whole JSON lines, into [out] (NUL-terminated).
/// The bytes written, 0 when none wait. A line never fits in part: one longer
/// than [out_len] is dropped and counted in the next "lost" event.
HALO_AUDIO_API int halo_modem_take(HaloModem* modem, char* out, int out_len);

/// Words the kind reads more readily than others, upper case and separated
/// by spaces: the calls and exchange an operation expects. They replace the
/// words given before, from the next block on. 0, or -1 for a kind that
/// takes no words.
HALO_AUDIO_API int halo_modem_hint(HaloModem* modem, const char* words);

/// Stops the modem's thread, closes its tap and frees it.
HALO_AUDIO_API void halo_modem_close(HaloModem* modem);

/// A modem of an IQ [kind] ("cwskim", "rttyskim") reading what [halo_modem_write_iq]
/// gives it, on a thread of its own. Posts [token] to [port] as
/// [halo_modem_open] does. NULL, with the reason in [err], for a kind that
/// does not exist or reads audio.
HALO_AUDIO_API HaloModem* halo_modem_open_iq(const char* kind, HaloAudioPort port, int64_t token, char* err, int err_len);

/// An IQ modem fed by [halo_modem_feed_iq] on the caller's thread: for tests.
HALO_AUDIO_API HaloModem* halo_modem_new_iq(const char* kind, char* err, int err_len);

/// [frames] complex samples, I and Q interleaved, at [rate] a second around
/// [center_hz], copied into the modem's ring for its thread. A new rate or
/// centre drops what the thread has not yet read: it was taken somewhere
/// else. -1 for a modem that reads audio or has no thread, -2 when the ring
/// could not grow to hold them.
HALO_AUDIO_API int halo_modem_write_iq(HaloModem* modem, const float* iq, int frames, int rate, double center_hz);

/// [halo_modem_write_iq]'s counterpart for a modem from [halo_modem_new_iq]:
/// runs the samples through it now.
HALO_AUDIO_API int halo_modem_feed_iq(HaloModem* modem, const float* iq, int frames, int rate, double center_hz);

/// The audio of [text] sent in [kind] ("ft8", "ft4") with its lowest tone at
/// [audio_hz], at [rate] samples a second, into [out]: the number of samples,
/// or -1 with [err] set when the mode is unknown, [max] is short, or [text]
/// is not a message the mode can send. A null [out] returns the number alone.
HALO_AUDIO_API int halo_modem_ftx_synth(const char* kind, const char* text, double audio_hz, int rate, float* out, int max, char* err,
                                        int err_len);

#ifdef __cplusplus
}
#endif

#endif
