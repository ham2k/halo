// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// What a PeerSession makes of a peer whose own guest list puts it in a group
// with this device while this device's lists do not (peer-network.md §5.2):
// approved while this one was away, or making it up. A part of
// peer_session.dart, sharing its state.

part of 'peer_session.dart';

extension _PeerSessionClaims on PeerSession {
  /// Holds [rows], a list [peer] sent, against this operator's Add or Join,
  /// or puts it to them when it offers this device a place.
  Future<void> _onClaim(PeerHello peer, List<PeerGuestRow> rows) async {
    // An ask outlives the session establishing: `trusted` does not queue, so
    // on a side that trusted already it overtakes the list that answers.
    if (!pairable && !_asked) return;
    _claim = rows;
    // This operator's Add or Join came first: the list is what it waited on.
    if (_asked || _offeredGroup != null) {
      await _settleClaim(add: _offeredGroup != null);
      onChanged?.call(this);
      return;
    }
    // A list naming this device in a group it is not in is an offer of the
    // place: its approval was cut off before the list reached this device.
    final claims = await groups.claims(rows, senderId: peer.deviceId, senderAccount: peer.accountTag, localAccount: localAccountTag);
    if (_peerOffer != null || claims.admits.isNotEmpty || claims.offers.isEmpty) return;
    _peerOffer = claims.offers.first;
    onChanged?.call(this);
  }

  /// [_settleClaim], from outside the queue.
  Future<bool> _claimSettled({required bool add}) async {
    var settled = false;
    if (_claim != null) await _enqueue(() async => settled = await _settleClaim(add: add));
    return settled;
  }

  /// Carries out this operator's yes, an Add ([add]) or a Join ([_asked]),
  /// on what the peer's own list says ([_claim]): true when that settled it.
  /// A peer that trusts this device by its list has nothing left to say yes
  /// to, so waiting on its answer would never end.
  ///
  /// An Add lists the peer in the group it says it shares with this device,
  /// as this device's own approval, where it may approve. A guest of an
  /// account's group may not, and does not take the peer's row either: it
  /// would pass it on to the account's devices, as an approval. A Join says
  /// yes to this device's place, not to the peer's, so on a peer that says
  /// it is in this device's group it becomes the question of adding it. With
  /// nobody at either end who may say yes, it ends in a refusal, as an ask
  /// to a guest does; a member keeps the link its membership carries.
  Future<bool> _settleClaim({required bool add}) async {
    final peer = _peer;
    final rows = _claim;
    if (peer == null || rows == null || _closed) return false;
    final claims = await groups.claims(rows, senderId: peer.deviceId, senderAccount: peer.accountTag, localAccount: localAccountTag);
    if (add && pairable && claims.admits.isNotEmpty) {
      await _approve(claims.admits.first);
      return true;
    }
    if (!_asked) return false;
    // Each yes is to one list: kept, it would let a later one move this
    // device to another group.
    if (claims.offers.isNotEmpty) {
      _asked = false;
      await groups.merge(rows, senderId: peer.deviceId, senderAccount: peer.accountTag, localAccount: localAccountTag, joining: claims.offers);
      await _groupsChanged();
      onGroupsChanged?.call(this);
      return true;
    }
    if (!pairable) return false;
    if (claims.admits.isNotEmpty) {
      _asked = false;
      _peerOffer = null;
      _peerAsks = true;
    } else if (claims.fellowGuest) {
      _asked = false;
      if (!_admitted) await _refuse(PeerRefusal.notTrusted);
    }
    return false;
  }

  /// Whether the peer's question, of [deviceId] joining [groupId], is one for
  /// this operator. It is while the two are [pairable]. Once this side trusts
  /// the peer, it is only when the list this side sent leaves it open: with
  /// [deviceId] in that group already, or no group this device approves into
  /// ([groupId] null), the peer has its answer there ([_settleClaim]).
  Future<bool> _opens(String? groupId, String deviceId, String? account) async {
    if (pairable) return true;
    if (!_localTrusts || _established || _closed || groupId == null) return false;
    if (PeerGroupStore.groupsOf(await groups.all(), deviceId, account).contains(groupId)) return false;
    _reopened = true;
    // A yes given before the two trusted each other was not to this.
    _asked = false;
    if (!_admitted) _state = PeerSessionState.needsPairing;
    return pairable;
  }
}
