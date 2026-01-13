import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Helper Functions
/// Contains utility functions used throughout the app
class Helpers {
  /// Create a color with opacity (replacement for deprecated withOpacity)
  static Color colorWithOpacity(Color color, double opacity) {
    return Color.fromRGBO(color.red, color.green, color.blue, opacity);
  }

  /// Format currency to Indian Rupees
  static String formatCurrency(double amount) {
    final formatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 0,
    );
    return formatter.format(amount);
  }

  /// Format date to readable format (e.g., "15 Jan 2026")
  static String formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date);
  }

  /// Format date with time (e.g., "15 Jan 2026, 10:30 AM")
  static String formatDateTime(DateTime dateTime) {
    return DateFormat('dd MMM yyyy, hh:mm a').format(dateTime);
  }

  /// Format time only (e.g., "10:30 AM")
  static String formatTime(DateTime dateTime) {
    return DateFormat('hh:mm a').format(dateTime);
  }

  /// Calculate number of days between two dates
  static int calculateDays(DateTime startDate, DateTime endDate) {
    final difference = endDate.difference(startDate);
    return difference.inDays > 0 ? difference.inDays : 1;
  }

  /// Calculate total price based on days and price per day
  static double calculateTotalPrice(
    DateTime startDate,
    DateTime endDate,
    double pricePerDay,
  ) {
    final days = calculateDays(startDate, endDate);
    return days * pricePerDay;
  }

  /// Validate email
  static bool isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }

  /// Validate phone number (Indian format)
  static bool isValidPhone(String phone) {
    final phoneRegex = RegExp(r'^[6-9]\d{9}$');
    return phoneRegex.hasMatch(phone.replaceAll(RegExp(r'[^\d]'), ''));
  }

  /// Validate password
  static bool isValidPassword(String password) {
    return password.length >= 6;
  }

  /// Get booking status color
  static String getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'confirmed':
        return '#4CAF50';
      case 'pending':
        return '#FF9800';
      case 'completed':
        return '#2196F3';
      case 'cancelled':
        return '#F44336';
      default:
        return '#757575';
    }
  }

  /// Get booking status display text
  static String getStatusText(String status) {
    return status[0].toUpperCase() + status.substring(1);
  }

  /// Generate unique ID
  static String generateId() {
    return DateTime.now().millisecondsSinceEpoch.toString();
  }

  /// Check if date is in the past
  static bool isPastDate(DateTime date) {
    final now = DateTime.now();
    return date.isBefore(DateTime(now.year, now.month, now.day));
  }

  /// Check if date is today
  static bool isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  /// Get greeting based on time of day
  static String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Good Morning';
    } else if (hour < 17) {
      return 'Good Afternoon';
    } else {
      return 'Good Evening';
    }
  }

  /// Truncate text with ellipsis
  static String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }
}
