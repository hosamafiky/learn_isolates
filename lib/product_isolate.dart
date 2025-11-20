import 'dart:convert';
import 'dart:isolate';

/// message اللي هيجيلنا عبارة عن:
/// [String jsonString, SendPort sendPort]
void productIsolateEntryPoint(dynamic message) {
  final jsonString = message[0] as String;
  final sendPort = message[1] as SendPort;

  final original = jsonString.trim();
  final inner = (original.startsWith('[') && original.endsWith(']')) ? original.substring(1, original.length - 1) : original;

  final sb = StringBuffer();
  sb.write('[');
  for (var i = 0; i < 500; i++) {
    if (i > 0) sb.write(',');
    sb.write(inner);
  }
  sb.write(']');
  final heavyBody = sb.toString();

  final decoded = jsonDecode(heavyBody); // ⬅️ شغل تقيل (CPU)
  final products = decoded;

  sendPort.send(products); // نرجع النتيجة للـ Main Isolate
}
