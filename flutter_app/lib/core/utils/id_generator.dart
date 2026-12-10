import 'package:uuid/uuid.dart';

class IdGenerator {
  const IdGenerator._();

  static const Uuid _uuid = Uuid();

  static String newEventId() => _uuid.v4();

  static String prefixedId(String prefix) {
    final short = _uuid.v4().replaceAll('-', '').substring(0, 8).toUpperCase();
    return '$prefix-$short';
  }
}
