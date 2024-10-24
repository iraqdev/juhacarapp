

import 'package:intl/intl.dart' as intelM;

String formatDate(DateTime timestamp) {
  // Arabic months in a list for conversion
  const arabicMonths = [
    'يناير',
    'فبراير',
    'مارس',
    'ابريل',
    'مايو',
    'يونيو',
    'يوليو',
    'أغسطس',
    'سبتمبر',
    'أكتوبر',
    'نوفمبر',
    'ديسمبر'
  ];

  // Get current year
  final currentYear = DateTime.now().year;

  // Get day, month, and time parts
  String day = intelM.DateFormat('d').format(timestamp);
  String month = arabicMonths[timestamp.month - 1]; // Convert month to Arabic
  String time = intelM.DateFormat('h:mm a', 'ar').format(timestamp); // Format time to Arabic (am/pm)

  // If the notification is from a previous year, include the year
  if (timestamp.year < currentYear) {
    return '$day $month ${timestamp.year} في $time'; // Add the year
  }

  // Return the formatted string without the year if it's from the current year
  return '$day $month في $time';
}