/// Booking Model
/// Represents a car rental booking with all details
class BookingModel {
  final String id;
  final String carId;
  final String carName;
  final String carImageUrl;
  final String userId;
  final String userName;
  final String userEmail;
  final String userPhone;
  final DateTime startDate;
  final DateTime endDate;
  final String pickupLocation;
  final String dropoffLocation;
  final double pricePerDay;
  final double totalPrice;
  final int totalDays;
  final DateTime bookingDate;
  final String status; // pending, confirmed, completed, cancelled

  BookingModel({
    required this.id,
    required this.carId,
    required this.carName,
    required this.carImageUrl,
    required this.userId,
    required this.userName,
    required this.userEmail,
    required this.userPhone,
    required this.startDate,
    required this.endDate,
    required this.pickupLocation,
    required this.dropoffLocation,
    required this.pricePerDay,
    required this.totalPrice,
    required this.totalDays,
    required this.bookingDate,
    required this.status,
  });

  /// Convert Booking object to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'carId': carId,
      'carName': carName,
      'carImageUrl': carImageUrl,
      'userId': userId,
      'userName': userName,
      'userEmail': userEmail,
      'userPhone': userPhone,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate.toIso8601String(),
      'pickupLocation': pickupLocation,
      'dropoffLocation': dropoffLocation,
      'pricePerDay': pricePerDay,
      'totalPrice': totalPrice,
      'totalDays': totalDays,
      'bookingDate': bookingDate.toIso8601String(),
      'status': status,
    };
  }

  /// Create Booking object from Map
  factory BookingModel.fromMap(Map<String, dynamic> map) {
    return BookingModel(
      id: map['id'] ?? '',
      carId: map['carId'] ?? '',
      carName: map['carName'] ?? '',
      carImageUrl: map['carImageUrl'] ?? '',
      userId: map['userId'] ?? '',
      userName: map['userName'] ?? '',
      userEmail: map['userEmail'] ?? '',
      userPhone: map['userPhone'] ?? '',
      startDate: DateTime.parse(map['startDate']),
      endDate: DateTime.parse(map['endDate']),
      pickupLocation: map['pickupLocation'] ?? '',
      dropoffLocation: map['dropoffLocation'] ?? '',
      pricePerDay: (map['pricePerDay'] ?? 0).toDouble(),
      totalPrice: (map['totalPrice'] ?? 0).toDouble(),
      totalDays: map['totalDays'] ?? 0,
      bookingDate: DateTime.parse(map['bookingDate']),
      status: map['status'] ?? 'pending',
    );
  }

  /// Create a copy of the booking with updated fields
  BookingModel copyWith({
    String? id,
    String? carId,
    String? carName,
    String? carImageUrl,
    String? userId,
    String? userName,
    String? userEmail,
    String? userPhone,
    DateTime? startDate,
    DateTime? endDate,
    String? pickupLocation,
    String? dropoffLocation,
    double? pricePerDay,
    double? totalPrice,
    int? totalDays,
    DateTime? bookingDate,
    String? status,
  }) {
    return BookingModel(
      id: id ?? this.id,
      carId: carId ?? this.carId,
      carName: carName ?? this.carName,
      carImageUrl: carImageUrl ?? this.carImageUrl,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userEmail: userEmail ?? this.userEmail,
      userPhone: userPhone ?? this.userPhone,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      dropoffLocation: dropoffLocation ?? this.dropoffLocation,
      pricePerDay: pricePerDay ?? this.pricePerDay,
      totalPrice: totalPrice ?? this.totalPrice,
      totalDays: totalDays ?? this.totalDays,
      bookingDate: bookingDate ?? this.bookingDate,
      status: status ?? this.status,
    );
  }
}
