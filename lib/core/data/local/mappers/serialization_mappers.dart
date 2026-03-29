import 'dart:convert';

int toEpochMs(DateTime value) => value.millisecondsSinceEpoch;

DateTime fromEpochMs(int value) => DateTime.fromMillisecondsSinceEpoch(value);

String encodeStringList(List<String> value) => jsonEncode(value);

List<String> decodeStringList(String value) {
  final decoded = jsonDecode(value);
  if (decoded is! List<dynamic>) {
    return const <String>[];
  }
  return decoded.map((item) => item as String).toList(growable: false);
}
