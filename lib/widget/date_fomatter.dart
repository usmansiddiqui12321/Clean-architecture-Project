import 'package:intl/intl.dart';

class DateFormatter {
  /// Formats a DateTime into a relative time format like "5 hours ago", "2 days ago", etc.
  static String formatRelativeTime(DateTime date) {
    print('DateFormatter: Formatting DateTime: $date');
    
    try {
      final DateTime now = DateTime.now();
      final Duration difference = now.difference(date);
      
      print('DateFormatter: Current time: $now');
      print('DateFormatter: Difference in seconds: ${difference.inSeconds}');
      
      // Less than a minute
      if (difference.inSeconds < 60) {
        print('DateFormatter: Returning "Just now"');
        return 'Just now';
      }
      
      // Less than an hour
      if (difference.inMinutes < 60) {
        final int minutes = difference.inMinutes;
        print('DateFormatter: Returning "$minutes ${minutes == 1 ? 'minute' : 'minutes'} ago"');
        return '$minutes ${minutes == 1 ? 'minute' : 'minutes'} ago';
      }
      
      // Less than a day
      if (difference.inHours < 24) {
        final int hours = difference.inHours;
        print('DateFormatter: Returning "$hours ${hours == 1 ? 'hour' : 'hours'} ago"');
        return '$hours ${hours == 1 ? 'hour' : 'hours'} ago';
      }
      
      // Less than a week
      if (difference.inDays < 7) {
        final int days = difference.inDays;
        print('DateFormatter: Returning "$days ${days == 1 ? 'day' : 'days'} ago"');
        return '$days ${days == 1 ? 'day' : 'days'} ago';
      }
      
      // Less than a month (roughly 30 days)
      if (difference.inDays < 30) {
        final int weeks = (difference.inDays / 7).floor();
        print('DateFormatter: Returning "$weeks ${weeks == 1 ? 'week' : 'weeks'} ago"');
        return '$weeks ${weeks == 1 ? 'week' : 'weeks'} ago';
      }
      
      // Less than a year
      if (difference.inDays < 365) {
        final int months = (difference.inDays / 30).floor();
        print('DateFormatter: Returning "$months ${months == 1 ? 'month' : 'months'} ago"');
        return '$months ${months == 1 ? 'month' : 'months'} ago';
      }
      
      // More than a year
      final int years = (difference.inDays / 365).floor();
      print('DateFormatter: Returning "$years ${years == 1 ? 'year' : 'years'} ago"');
      return '$years ${years == 1 ? 'year' : 'years'} ago';
      
    } catch (e) {
      print('DateFormatter: Error processing date: $e');
      return 'Invalid date';
    }
  }
  
  /// Overloaded method that accepts a String and converts it to DateTime
  static String formatRelativeTimeFromString(String dateString) {
    print('DateFormatter: Converting string to DateTime: $dateString');
    try {
      final DateTime date = DateTime.parse(dateString);
      return formatRelativeTime(date);
    } catch (e) {
      print('DateFormatter: Error parsing date string: $e');
      return 'Invalid date';
    }
  }
  
  /// Formats a DateTime to a custom format using the provided pattern
  static String formatDate(DateTime date, {String pattern = 'MMM d, yyyy'}) {
    print('DateFormatter: Formatting DateTime: $date with pattern: $pattern');
    
    try {
      final DateFormat formatter = DateFormat(pattern);
      final String formatted = formatter.format(date);
      
      print('DateFormatter: Formatted date: $formatted');
      return formatted;
    } catch (e) {
      print('DateFormatter: Error formatting date: $e');
      return 'Invalid date';
    }
  }
  
  /// Overloaded method that accepts a String and converts it to DateTime
  static String formatDateFromString(String dateString, {String pattern = 'MMM d, yyyy'}) {
    print('DateFormatter: Converting string to DateTime and formatting: $dateString');
    try {
      final DateTime date = DateTime.parse(dateString);
      return formatDate(date, pattern: pattern);
    } catch (e) {
      print('DateFormatter: Error parsing and formatting date string: $e');
      return 'Invalid date';
    }
  }
}