import 'package:flutter/foundation.dart';
import '../models/booking_model.dart';

/// Booking Provider
/// Manages booking state and booking history using Provider pattern
/// Handles creating, storing, and retrieving bookings
class BookingProvider with ChangeNotifier {
  final List<BookingModel> _bookings = [];
  BookingModel? _currentBooking;

  /// Get all bookings
  List<BookingModel> get bookings => _bookings;

  /// Get current booking being created
  BookingModel? get currentBooking => _currentBooking;

  /// Create a new booking
  Future<bool> createBooking(BookingModel booking) async {
    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      _bookings.add(booking);
      _currentBooking = booking;
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Error creating booking: $e');
      return false;
    }
  }

  /// Get bookings for a specific user
  List<BookingModel> getUserBookings(String userId) {
    return _bookings.where((booking) => booking.userId == userId).toList();
  }

  /// Get booking by ID
  BookingModel? getBookingById(String id) {
    try {
      return _bookings.firstWhere((booking) => booking.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Update booking status
  Future<bool> updateBookingStatus(String bookingId, String status) async {
    try {
      final index = _bookings.indexWhere((b) => b.id == bookingId);
      if (index != -1) {
        _bookings[index] = _bookings[index].copyWith(status: status);
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      debugPrint('Error updating booking status: $e');
      return false;
    }
  }

  /// Cancel a booking
  Future<bool> cancelBooking(String bookingId) async {
    return await updateBookingStatus(bookingId, 'cancelled');
  }

  /// Clear current booking
  void clearCurrentBooking() {
    _currentBooking = null;
    notifyListeners();
  }

  /// Get upcoming bookings
  List<BookingModel> getUpcomingBookings(String userId) {
    final now = DateTime.now();
    return _bookings
        .where(
          (booking) =>
              booking.userId == userId &&
              booking.startDate.isAfter(now) &&
              booking.status != 'cancelled',
        )
        .toList();
  }

  /// Get past bookings
  List<BookingModel> getPastBookings(String userId) {
    final now = DateTime.now();
    return _bookings
        .where(
          (booking) =>
              booking.userId == userId &&
              (booking.endDate.isBefore(now) || booking.status == 'cancelled'),
        )
        .toList();
  }
}
