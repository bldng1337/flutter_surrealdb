import 'dart:typed_data';

import 'package:cbor/cbor.dart';
import 'package:flutter_surrealdb/cbor_fast.dart';
import 'package:flutter_surrealdb/data/ressource.dart';
import 'package:flutter_surrealdb/utils.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:uuid/uuid_value.dart';

/// The fast codec must be byte-compatible with the generic path: whatever
/// `cbor.encode(encodeDBData(x))` produces must decode through
/// [decodeDBDataFast] to the same result [decodeDBData] yields.
void main() {
  const table = DBTable('entry');
  const record = DBRecord('entry', 'bench-1');
  const compositeRecord = DBRecord('entry', ['a', 5]);
  final utcNow = DateTime.utc(2026, 10, 13, 12, 34, 56, 789)
      .add(const Duration(microseconds: 123));
  final epoch = DateTime.fromMillisecondsSinceEpoch(-1500, isUtc: true);
  const duration = Duration(seconds: 42, milliseconds: 123);
  final uuid = UuidValue.fromString('550e8400-e29b-41d4-a716-446655440000');

  /// Records shaped like query results: nested rows with an id, tagged
  /// scalars, unicode strings, numbers of every width.
  final corpus = <dynamic>[
    null,
    true,
    false,
    0,
    23,
    24,
    255,
    256,
    65535,
    65536,
    4294967295,
    4294967296,
    9007199254740991,
    -1,
    -24,
    -25,
    -256,
    -65536,
    -4294967296,
    -4294967297,
    0.0,
    -0.5,
    3.141592653589793,
    1e300,
    '',
    'plain',
    'unicode 🐦 日付 текст',
    'a' * 100000,
    [1, 'two', 3.5, null, true],
    [
      {'nested': {'deep': [1, 2, 3]}}
    ],
    BigInt.two.pow(64),
    -BigInt.two.pow(200),
    BigInt.zero,
    table,
    record,
    compositeRecord,
    utcNow,
    epoch,
    duration,
    const Duration(seconds: 1),
    uuid,
    Uint8List.fromList([1, 2, 3]),
    Uint8List(0),
    {'id': record, 'name': 'row', 'created': utcNow, 'len': duration},
    {
      'id': record,
      'episodes': [
        for (var i = 0; i < 100; i++)
          {
            'id': DBRecord('entry', 'bench-1-ep-$i'),
            'name': 'Episode $i',
            'watched': utcNow,
            'progress': i / 3,
          }
      ],
    },
  ];

  for (final value in corpus) {
    test('roundtrip ${_describe(value)}', () {
      final bytes = Uint8List.fromList(cbor.encode(encodeDBData(value)));
      // The generic decoder is the reference wherever it works. Bignums are
      // the exception: cbor.decode keeps tags [2]/[3] on CborBigInt, which
      // decodeDBData's tag catalogue does not handle, so the generic path
      // throws — there the fast decoder is the reference and must recover
      // the original value.
      Object? expected;
      var genericWorks = true;
      try {
        expected = decodeDBData(cbor.decode(bytes));
      } on UnsupportedError {
        genericWorks = false;
      }
      final actual = decodeDBDataFast(bytes);
      if (genericWorks) {
        expect(actual, _sameAs(expected));
      } else {
        expect(actual, _sameAs(value));
      }
      // And through the fast encoder, where supported: the Rust side accepts
      // any valid CBOR, so byte equality with the generic encode is not
      // required — only decodability to the same value.
      final rawFast = fastEncodeDBData(value);
      final fastBytes = rawFast == null ? null : Uint8List.fromList(rawFast);
      if (fastBytes != null) {
        final reference = genericWorks ? expected : value;
        if (genericWorks) {
          expect(
            decodeDBData(cbor.decode(fastBytes)),
            _sameAs(reference),
            reason: 'generic decode of fast-encoded bytes must match',
          );
        }
        expect(
          decodeDBDataFast(fastBytes),
          _sameAs(reference),
          reason: 'fast decode of fast-encoded bytes must match',
        );
      }
    });
  }

  test('fast encode falls back for unknown types', () {
    expect(fastEncodeDBData(Object()), isNull);
    expect(fastEncodeDBData({'ok': 1, 'bad': Object()}), isNull);
    expect(() => fastEncodeDBData(const Duration(seconds: -1)),
        throwsUnsupportedError);
  });

  test('fast decode of hand-built tagged payloads', () {
    // Range: tag 49 over [inclusive bound (tag 50 over text), null].
    final rangeBytes = Uint8List.fromList(const [
      0xd8, 0x31, // tag(49)
      0x82, // array(2)
      0xd8, 0x32, 0x63, 0x61, 0x62, 0x63, // tag(50) "abc"
      0xf6, // null
    ]);
    final range = decodeDBDataFast(rangeBytes);
    expect(range, {
      'beg': {
        'included': true,
        'value': 'abc',
      },
      'end': null,
    });
    expect(decodeDBData(cbor.decode(rangeBytes)), range);

    // Excluded bound via tag 51. The generic path cannot serve as the
    // reference here: package:cbor drops tag 51 during decoding, so
    // decodeDBData misreads excluded bounds as included. The fast decoder
    // reads the tag off the wire, which matches what the engine sends.
    final excludedBytes = Uint8List.fromList(const [
      0xd8, 0x31, 0x82, //
      0xf6, //
      0xd8, 0x33, 0x01, // tag(51) 1
    ]);
    final excluded = decodeDBDataFast(excludedBytes);
    expect(excluded, {
      'beg': null,
      'end': {
        'included': false,
        'value': 1,
      },
    });
  });

  test('decodeDBDataBytesFast falls back to raw bytes', () {
    // A payload with an unknown tag falls back to the original bytes.
    final garbage = Uint8List.fromList([0xd9, 0x03, 0xe7, 0x01]);
    expect(decodeDBDataBytesFast(garbage), same(garbage));
  });
}

String _describe(Object? value) {
  if (value is String && value.length > 20) return 'long string';
  if (value is List && value.length > 10) return 'large list';
  return value.runtimeType.toString();
}

/// A matcher wrapper because [UuidValue] and [Uint8List] do not implement
/// structural equality the way the generic and fast paths construct them.
Matcher _sameAs(dynamic expected) => predicate(
      (actual) => _deepEquals(actual, expected),
      'deep-equals ${expected.runtimeType}',
    );

bool _deepEquals(dynamic a, dynamic b) {
  if (identical(a, b)) return true;
  if (a is List && b is List) {
    return a.length == b.length &&
        Iterable<int>.generate(a.length).every((i) => _deepEquals(a[i], b[i]));
  }
  if (a is Map && b is Map) {
    return a.length == b.length &&
        a.entries.every((e) =>
            b.containsKey(e.key) && _deepEquals(e.value, b[e.key]));
  }
  if (a is DBRecord && b is DBRecord) {
    // DBRecord.== compares the id by identity, so composite (list) ids need
    // a structural comparison here.
    return a.tb == b.tb && _deepEquals(a.id, b.id);
  }
  if (a is Uint8List && b is Uint8List) {
    return _bytesEqual(a, b);
  }
  return a == b;
}

bool _bytesEqual(Uint8List a, Uint8List b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}
