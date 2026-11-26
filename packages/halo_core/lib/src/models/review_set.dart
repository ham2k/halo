// Copyright ©️ 2026 Sebastian Delmont <sd@ham2k.com>
// SPDX-License-Identifier: MPL-2.0
//
// Review Sets: contacts something asks the operator to look at, each with a
// note saying why — the contacts a push could not send, and what the
// service said about each one.

import '../uuid.dart';

/// How long a set lives after its source last wrote to it, unless pinned.
const kReviewSetLifetime = Duration(days: 7);

const _reviewSetNamespace = '6f1c3e0a-8d4b-4c57-9a2e-3b7d5f0c1e94';

/// A set's uuid, derived from its [source] so that every device reporting
/// for the same source writes the same row, and a source reporting again
/// replaces its set rather than adding one.
String reviewSetUuid(String source) => uuidGenerator.v5(_reviewSetNamespace, source);

/// One contact in a set, and why it is there.
class ReviewItem {
  const ReviewItem({required this.qso, required this.message, this.fields = const [], this.dismissed = false, required this.atMillis});

  /// The contact's uuid.
  final String qso;

  /// What the source says about the contact, in the operator's words.
  final String message;

  /// The contact's fields the message is about, when the source names them.
  final List<String> fields;

  /// The operator has seen it and set it aside. A source that reports the
  /// same message again leaves it dismissed; a new message brings it back.
  final bool dismissed;

  /// When the source last reported it: a contact edited after this was
  /// edited since the note was written.
  final int atMillis;

  ReviewItem copyWith({bool? dismissed}) => ReviewItem(qso: qso, message: message, fields: fields, dismissed: dismissed ?? this.dismissed, atMillis: atMillis);

  Map<String, dynamic> toJson() => {
    'qso': qso,
    'message': message,
    if (fields.isNotEmpty) 'fields': fields,
    if (dismissed) 'dismissed': true,
    'atMillis': atMillis,
  };

  /// Null for an entry that names no contact.
  static ReviewItem? fromJson(Object? json) {
    if (json is! Map) return null;
    final qso = json['qso'];
    if (qso is! String || qso.isEmpty) return null;
    final message = json['message'];
    final fields = json['fields'];
    final at = json['atMillis'];
    return ReviewItem(
      qso: qso,
      message: message is String ? message : '',
      fields: fields is List ? [...fields.whereType<String>()] : const [],
      dismissed: json['dismissed'] == true,
      atMillis: at is num ? at.toInt() : 0,
    );
  }
}

/// A set of contacts to review, as the `review_sets` table keeps it.
class ReviewSet {
  const ReviewSet({
    required this.uuid,
    required this.source,
    required this.title,
    required this.items,
    required this.createdAtMillis,
    required this.updatedAtMillis,
    required this.expiresAtMillis,
    this.deleted = false,
  });

  final String uuid;

  /// Who made it, and about what: `transfer:qrz:ki2d` for the contacts a
  /// push to that QRZ logbook could not send.
  final String source;
  final String title;
  final List<ReviewItem> items;
  final int createdAtMillis;
  final int updatedAtMillis;

  /// Null for a pinned set, which stays until the operator deletes it.
  final int? expiresAtMillis;
  final bool deleted;

  bool get pinned => expiresAtMillis == null;

  /// The items the operator has not dismissed.
  Iterable<ReviewItem> get open => items.where((item) => !item.dismissed);

  ReviewItem? itemFor(String qso) {
    for (final item in items) {
      if (item.qso == qso) return item;
    }
    return null;
  }

  /// What the `data` column holds; the rest are columns of their own.
  Map<String, dynamic> dataJson() => {
    'title': title,
    'createdAtMillis': createdAtMillis,
    'items': [for (final item in items) item.toJson()],
  };
}
