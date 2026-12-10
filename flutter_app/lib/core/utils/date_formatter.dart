import 'package:intl/intl.dart';

class DateFormatter {
  const DateFormatter._();

  static final DateFormat _shortDate = DateFormat('dd MMM yyyy');
  static final DateFormat _dateTime = DateFormat('dd MMM, hh:mm a');

  static String shortDate(DateTime? dt) {
    if (dt == null) return '—';
    return _shortDate.format(dt.toLocal());
  }

  static String dateTime(DateTime? dt) {
    if (dt == null) return '—';
    return _dateTime.format(dt.toLocal());
  }
}
