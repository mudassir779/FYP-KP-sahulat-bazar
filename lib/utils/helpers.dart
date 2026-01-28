import 'package:intl/intl.dart';

String formatDate(DateTime date) {
  return DateFormat('MMM d, yyyy', 'en_PK').format(date);
}

String formatTime(DateTime date) {
  return DateFormat('hh:mm a', 'en_PK').format(date);
}

String formatDateTime(DateTime date) {
  return DateFormat('d MMM, yyyy hh:mm a', 'en_PK').format(date);
}
