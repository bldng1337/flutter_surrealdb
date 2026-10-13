/// Single-pass CBOR <-> Dart codec for the RPC payloads exchanged with the
/// Rust engine.
///
/// The generic path (`cbor.decode` + [decodeDBData]) materializes a full
/// intermediate `CborValue` tree whose map keys are `CborString`s — every
/// lookup hashes and compares UTF-8 byte lists — and then walks that tree a
/// second time, UTF-8-decoding every string again. For query results of a few
/// megabytes that runs for hundreds of milliseconds on the calling isolate
/// and is the main source of query latency and UI jank.
///
/// The decoder here reads the bytes once: structural data (maps, lists,
/// strings — the bulk of every result) becomes its final Dart objects
/// directly. Only tagged values (records, datetimes, durations, ranges, ...)
/// go through a lightweight raw node, because their dispatch semantics need
/// the raw payload shape. Semantics are identical to the generic path: same
/// tag catalogue, same coercions, same error cases.
library;

import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_surrealdb/data/ressource.dart';
import 'package:uuid/uuid_value.dart';

// SurrealDB CBOR tags (see decodeDBData for the full catalogue).
const _tagNone = 6;
const _tagTable = 7;
const _tagRecord = 8;
const _tagDecimal = 10;
const _tagDatetime = 12;
const _tagDurationText = 13;
const _tagDuration = 14;
const _tagUuidBytes = 37;
const _tagRange = 49;
const _tagBoundIncluded = 50;
const _tagBoundExcluded = 51;
const _tagFile = 55;
const _tagSet = 56;
const _tagGeometryFirst = 88;
const _tagGeometryLast = 94;

const _geometryNames = <int, String>{
  88: 'Point',
  89: 'LineString',
  90: 'Polygon',
  91: 'MultiPoint',
  92: 'MultiLineString',
  93: 'MultiPolygon',
  94: 'GeometryCollection',
};

bool _isBoundTag(int tag) =>
    tag == _tagBoundIncluded || tag == _tagBoundExcluded;

/// A CBOR item that carried tags, kept with its undecoded payload: tag
/// dispatch (records, datetimes, ranges, ...) needs the raw payload shape,
/// so tagged items are materialized first and interpreted afterwards.
class _Tagged {
  final List<int> tags;
  final Object? payload;
  _Tagged(this.tags, this.payload);
}

/// Decodes [bytes] as a CBOR-encoded SurrealDB value, equivalent to
/// `decodeDBData(cbor.decode(bytes))`.
dynamic decodeDBDataFast(Uint8List bytes) =>
    _full(_Reader(bytes)._readItem());

dynamic _full(Object? raw) {
  if (raw is _Tagged) return _dispatchTags(raw);
  if (raw is List) {
    return [for (final item in raw) _full(item)];
  }
  if (raw is Map) {
    return {
      for (final entry in raw.entries)
        // The generic path decodes keys through decodeDBData and casts to
        // String; only plain text keys survive that cast.
        entry.key as String: _full(entry.value),
    };
  }
  return raw;
}

/// Mirrors decodeDBData's tag dispatch: the first recognized tag wins, bound
/// tags (50/51) are skipped, unknown tags throw unless a bound tag makes the
/// item fall through to a structural decode.
dynamic _dispatchTags(_Tagged tagged) {
  var hasBoundTag = false;
  for (final tag in tagged.tags) {
    if (_isBoundTag(tag)) {
      hasBoundTag = true;
      continue;
    }
    final payload = tagged.payload;
    switch (tag) {
      case 2:
      case 3:
        // Standard CBOR bignums: tag 2 is the positive magnitude, tag 3
        // encodes -n - 1. The cbor package also surfaces these as CborBigInt
        // without their tags, which is why the generic path reaches
        // _decodeStructural's CborBigInt branch.
        if (payload is! Uint8List) {
          throw ArgumentError('Surreal[Decode]: Invalid bignum');
        }
        var magnitude = BigInt.zero;
        for (final byte in payload) {
          magnitude = (magnitude << 8) | BigInt.from(byte);
        }
        return tag == 2 ? magnitude : -magnitude - BigInt.one;
      case _tagNone:
        return null;
      case _tagTable:
        return DBTable(_textOf(payload));
      case _tagRecord:
        if (payload is! List || payload.length != 2) {
          throw ArgumentError('Surreal[Decode]: Invalid record');
        }
        return DBRecord(_textOf(payload[0]), _full(payload[1]));
      case 9:
        return UuidValue.fromString(_textOf(payload));
      case _tagDecimal:
      case _tagDurationText:
        return _textOf(payload);
      case _tagDatetime:
        if (payload is! List || payload.length != 2) {
          throw ArgumentError('Surreal[Decode]: Invalid date');
        }
        final seconds = payload[0];
        final nanos = payload[1];
        if (seconds is! int || nanos is! int) {
          throw ArgumentError('Surreal[Decode]: Invalid date');
        }
        return DateTime.fromMillisecondsSinceEpoch(seconds * 1000, isUtc: true)
            .add(Duration(microseconds: nanos ~/ 1000));
      case _tagDuration:
        if (payload is! List || payload.length > 2 || payload.isEmpty) {
          throw ArgumentError('Surreal[Decode]: Invalid duration');
        }
        final seconds = payload[0];
        if (seconds is! int) {
          throw ArgumentError('Surreal[Decode]: Invalid duration');
        }
        if (payload.length == 1) {
          return Duration(seconds: seconds);
        }
        final nanos = payload[1];
        if (nanos is! int) {
          throw ArgumentError('Surreal[Decode]: Invalid duration');
        }
        return Duration(
            seconds: seconds, microseconds: (nanos / 1000).round());
      case _tagUuidBytes:
        if (payload is! Uint8List) {
          throw ArgumentError('Surreal[Decode]: Invalid UUID');
        }
        return UuidValue.fromList(payload);
      case _tagRange:
        if (payload is! List || payload.length != 2) {
          throw ArgumentError('Surreal[Decode]: Invalid range');
        }
        return {'beg': _decodeBound(payload[0]), 'end': _decodeBound(payload[1])};
      case _tagFile:
        if (payload is! List || payload.length != 2) {
          throw ArgumentError('Surreal[Decode]: Invalid file');
        }
        return {'bucket': _textOf(payload[0]), 'key': _textOf(payload[1])};
      case _tagSet:
        if (payload is! List) {
          throw ArgumentError('Surreal[Decode]: Invalid set');
        }
        return [for (final item in payload) _full(item)];
      default:
        if (tag >= _tagGeometryFirst && tag <= _tagGeometryLast) {
          return _geometry(tag, payload);
        }
        continue;
    }
  }
  if (hasBoundTag) return _full(tagged.payload);
  throw UnsupportedError(
      'Surreal[Decode]: Unknown type with tag ${tagged.tags}');
}

/// The generic path's fallback: `value.toString()` on the tagged item. In
/// practice every tagged text payload is a plain string.
String _textOf(Object? payload) => payload is String ? payload : '$payload';

/// Decodes one bound of a range (tag 49). Mirrors _decodeRangeBound: only the
/// bound item's first tag decides inclusiveness, anything else throws.
dynamic _decodeBound(Object? bound) {
  if (bound == null) return null;
  if (bound is _Tagged && bound.tags.isNotEmpty) {
    final tag = bound.tags.first;
    if (tag == _tagBoundIncluded) {
      return {'included': true, 'value': _full(bound)};
    }
    if (tag == _tagBoundExcluded) {
      return {'included': false, 'value': _full(bound)};
    }
  }
  throw ArgumentError('Surreal[Decode]: Invalid range bound');
}

Map<String, dynamic> _geometry(int tag, Object? payload) {
  if (tag == _tagGeometryFirst) {
    if (payload is! List || payload.length != 2) {
      throw ArgumentError('Surreal[Decode]: Invalid point');
    }
    return {
      'type': _geometryNames[tag],
      'coordinates': [_full(payload[0]), _full(payload[1])],
    };
  }
  if (payload is! List) {
    throw ArgumentError('Surreal[Decode]: Invalid geometry');
  }
  return {
    'type': _geometryNames[tag],
    'coordinates': [for (final item in payload) _full(item)],
  };
}

/// Reads CBOR into raw values: plain Dart objects for structural data,
/// [_Tagged] nodes wherever tags are present.
class _Reader {
  final Uint8List _bytes;
  final ByteData _view;
  int _pos = 0;

  _Reader(this._bytes) : _view = ByteData.sublistView(_bytes);

  Never _fail(String what) {
    throw FormatException('Surreal[Decode]: $what at byte $_pos');
  }

  Object? _readItem() {
    if (_pos >= _bytes.length) _fail('unexpected end of payload');
    final octet = _bytes[_pos++];
    final major = octet >> 5;
    final info = octet & 0x1f;
    switch (major) {
      case 0:
      case 1:
        return _readInt(major, info);
      case 2:
        return _readChunkedBytes(info, 2);
      case 3:
        return utf8.decode(_readChunkedBytes(info, 3));
      case 4:
        if (info == 31) {
          final out = <dynamic>[];
          while (!_atBreak()) {
            out.add(_readItem());
          }
          return out;
        }
        final count = _readLength(info);
        return List<dynamic>.generate(count, (_) => _readItem(),
            growable: true);
      case 5:
        final out = <String, dynamic>{};
        if (info == 31) {
          while (!_atBreak()) {
            _readEntry(out);
          }
          return out;
        }
        final count = _readLength(info);
        for (var i = 0; i < count; i++) {
          _readEntry(out);
        }
        return out;
      case 6:
        return _readTagged(info);
      default:
        return _readSimple(info);
    }
  }

  bool _atBreak() {
    if (_pos >= _bytes.length) _fail('unterminated indefinite item');
    if (_bytes[_pos] == 0xff) {
      _pos++;
      return true;
    }
    return false;
  }

  void _readEntry(Map<String, dynamic> out) {
    if (_pos >= _bytes.length) _fail('unexpected end of payload');
    final octet = _bytes[_pos++];
    if (octet >> 5 != 3) {
      // The generic path decodes map keys and casts to String, so only text
      // keys are reachable there either.
      _fail('map key is not a text string');
    }
    final key = utf8.decode(_readChunkedBytes(octet & 0x1f, 3));
    out[key] = _readItem();
  }

  /// Reads one item head's length/additional-info value.
  int _readLength(int info) {
    if (info < 24) return info;
    switch (info) {
      case 24:
        return _bytes[_pos++];
      case 25:
        final v = _view.getUint16(_pos);
        _pos += 2;
        return v;
      case 26:
        final v = _view.getUint32(_pos);
        _pos += 4;
        return v;
      case 27:
        final v = _view.getUint64(_pos);
        _pos += 8;
        return v;
      default:
        return _fail('invalid additional info $info');
    }
  }

  int _readInt(int major, int info) {
    final v = _readLength(info);
    return major == 0 ? v : -1 - v;
  }

  /// Definite and indefinite (chunked) strings, concatenated like the cbor
  /// package does for indefinite items. [major] must match every chunk head.
  Uint8List _readChunkedBytes(int info, int major) {
    if (info != 31) return _definiteBytes(_readLength(info));
    final chunks = BytesBuilder(copy: false);
    while (!_atBreak()) {
      final octet = _bytes[_pos++];
      if (octet >> 5 != major) {
        _fail('invalid chunk in indefinite ${major == 2 ? 'byte' : 'text'} string');
      }
      chunks.add(_definiteBytes(_readLength(octet & 0x1f)));
    }
    return chunks.toBytes();
  }

  Uint8List _definiteBytes(int length) {
    if (_pos + length > _bytes.length) _fail('byte string overruns payload');
    // A copy, matching the generic path's Uint8List.fromList: results must
    // not pin this (possibly multi-megabyte) response buffer in memory.
    final out = Uint8List.fromList(
        Uint8List.sublistView(_bytes, _pos, _pos + length));
    _pos += length;
    return out;
  }

  Object? _readSimple(int info) {
    switch (info) {
      case 20:
        return false;
      case 21:
        return true;
      case 22:
      case 23:
        return null;
      case 25:
        final raw = _view.getUint16(_pos);
        _pos += 2;
        return _halfToDouble(raw);
      case 26:
        final v = _view.getFloat32(_pos);
        _pos += 4;
        return v;
      case 27:
        final v = _view.getFloat64(_pos);
        _pos += 8;
        return v;
      default:
        return _fail('unsupported simple value $info');
    }
  }

  Object? _readTagged(int info) {
    final tags = <int>[_readLength(info)];
    var item = _readItem();
    // Nested tags accumulate outermost-first, exactly like CborValue.tags.
    while (item is _Tagged) {
      tags.addAll(item.tags);
      item = item.payload;
    }
    return _Tagged(tags, item);
  }
}

double _halfToDouble(int raw) {
  final sign = (raw & 0x8000) != 0 ? -1.0 : 1.0;
  final exponent = (raw >> 10) & 0x1f;
  final mantissa = raw & 0x3ff;
  if (exponent == 0) return sign * mantissa * pow(2.0, -24).toDouble();
  if (exponent == 31) {
    return mantissa == 0 ? sign * double.infinity : double.nan;
  }
  return sign * (mantissa + 1024) * pow(2.0, exponent - 25).toDouble();
}

/// Encodes [data] exactly like `cbor.encode(encodeDBData(data))` would, in
/// one pass without the intermediate `CborValue` tree.
///
/// Returns null when [data] contains a value the fast encoder does not know
/// (anything that would fall through encodeDBData's toSurrealObject/toCbor/
/// toJson fallbacks); callers must then use the generic encode.
Uint8List? fastEncodeDBData(dynamic data) {
  final writer = _Writer();
  if (!writer.tryWrite(data)) return null;
  return writer.takeBytes();
}

class _Writer {
  Uint8List _buffer = Uint8List(256);
  int _length = 0;
  final ByteData _scratch = ByteData(8);

  Uint8List takeBytes() {
    final out = Uint8List(_length);
    out.setRange(0, _length, _buffer);
    return out;
  }

  void _ensure(int extra) {
    final needed = _length + extra;
    if (needed <= _buffer.length) return;
    var capacity = _buffer.length * 2;
    while (capacity < needed) {
      capacity *= 2;
    }
    final grown = Uint8List(capacity);
    grown.setRange(0, _length, _buffer);
    _buffer = grown;
  }

  void _byte(int b) {
    _ensure(1);
    _buffer[_length++] = b;
  }

  void _bytes(List<int> bytes) {
    _ensure(bytes.length);
    _buffer.setRange(_length, _length + bytes.length, bytes);
    _length += bytes.length;
  }

  /// Writes an item head for the unsigned [value] with minimal length.
  void _head(int major, int value) {
    final m = major << 5;
    if (value < 24) {
      _byte(m | value);
    } else if (value < 0x100) {
      _byte(m | 24);
      _byte(value);
    } else if (value < 0x10000) {
      _byte(m | 25);
      _scratch.setUint16(0, value);
      _bytes(_scratch.buffer.asUint8List(0, 2));
    } else if (value < 0x100000000) {
      _byte(m | 26);
      _scratch.setUint32(0, value);
      _bytes(_scratch.buffer.asUint8List(0, 4));
    } else {
      _byte(m | 27);
      _scratch.setUint64(0, value);
      _bytes(_scratch.buffer.asUint8List(0, 8));
    }
  }

  /// Returns true on success; false means "unsupported value, caller must
  /// fall back to the generic encoder". Partial output is rolled back so a
  /// false return leaves no garbage behind.
  bool tryWrite(Object? data) {
    // Query vars are overwhelmingly strings, ints and maps of those.
    if (data is String) {
      final raw = utf8.encode(data);
      _head(3, raw.length);
      _bytes(raw);
      return true;
    }
    if (data is int) {
      // Dart ints are always 64-bit, so both signs always fit the plain
      // integer heads; bignums are only reachable via BigInt.
      if (data >= 0) {
        _head(0, data);
      } else {
        _head(1, -1 - data);
      }
      return true;
    }
    return switch (data) {
      null => _simple(0xf6),
      final bool a => _simple(a ? 0xf5 : 0xf4),
      final Uint8List a => _bytesItem(a),
      final DBTable a => _tagged(_tagTable, a.tb),
      final DBRecord a => _taggedRecord(a),
      final DateTime a => _dateTime(a),
      final Duration a => _duration(a),
      final BigInt a => _bignumValue(a),
      final double a => _float(a),
      final UuidValue a => _tagged(_tagUuidBytes, a.toBytes()),
      final List a => _array(a),
      final Map a => _map(a),
      _ => false,
    };
  }

  bool _simple(int octet) {
    _byte(octet);
    return true;
  }

  bool _bytesItem(List<int> bytes) {
    _head(2, bytes.length);
    _bytes(bytes);
    return true;
  }

  bool _tagged(int tag, Object? inner) {
    _head(6, tag);
    return tryWrite(inner);
  }

  bool _taggedRecord(DBRecord record) {
    final checkpoint = _length;
    _head(6, _tagRecord);
    if (!_array([record.tb, record.id])) {
      _length = checkpoint;
      return false;
    }
    return true;
  }

  bool _array(List<dynamic> items) {
    final checkpoint = _length;
    _head(4, items.length);
    for (final item in items) {
      if (!tryWrite(item)) {
        _length = checkpoint;
        return false;
      }
    }
    return true;
  }

  bool _map(Map<dynamic, dynamic> map) {
    final checkpoint = _length;
    _head(5, map.length);
    for (final entry in map.entries) {
      // Keys on this wire are strings (field names, JSON object keys);
      // anything else defers to the generic encoder.
      if (entry.key is! String || !tryWrite(entry.key as String)) {
        _length = checkpoint;
        return false;
      }
      if (!tryWrite(entry.value)) {
        _length = checkpoint;
        return false;
      }
    }
    return true;
  }

  bool _dateTime(DateTime value) {
    final val = value.toUtc();
    final seconds = (val.millisecondsSinceEpoch / 1000).floor();
    final nanos = val.microsecond * 1000 +
        (val.millisecondsSinceEpoch % 1000) * 1000000;
    return _tagged(_tagDatetime, [seconds, nanos]);
  }

  bool _duration(Duration value) {
    if (value.isNegative) {
      throw UnsupportedError(
          'Surreal[Encode]: negative durations are not supported by SurrealDB');
    }
    final nanos =
        (value.inMicroseconds - value.inSeconds * Duration.microsecondsPerSecond) *
            1000;
    return _tagged(_tagDuration, [value.inSeconds, nanos]);
  }

  bool _float(double v) {
    _byte(0xfb);
    _scratch.setFloat64(0, v);
    _bytes(_scratch.buffer.asUint8List(0, 8));
    return true;
  }

  bool _bignumValue(BigInt v) {
    // Standard CBOR bignums: tag 2 for positives, tag 3 for negatives with
    // the magnitude (-n - 1), minimal big-endian byte string.
    if (v.isNegative) {
      _bignum(3, -v - BigInt.one);
    } else {
      _bignum(2, v);
    }
    return true;
  }

  void _bignum(int tag, BigInt magnitude) {
    var hex = magnitude == BigInt.zero ? '' : magnitude.toRadixString(16);
    if (hex.length.isOdd) hex = '0$hex';
    final bytes = Uint8List(hex.length ~/ 2);
    for (var i = 0; i < bytes.length; i++) {
      bytes[i] = int.parse(hex.substring(i * 2, i * 2 + 2), radix: 16);
    }
    _head(6, tag);
    _bytesItem(bytes);
  }
}

/// Convenience used by the notification stream: decode [bytes] as a SurrealDB
/// value, falling back to the raw bytes when the payload cannot be decoded,
/// exactly like [decodeDBDataBytes].
dynamic decodeDBDataBytesFast(Uint8List bytes) {
  try {
    return decodeDBDataFast(bytes);
  } catch (_) {
    return bytes;
  }
}
