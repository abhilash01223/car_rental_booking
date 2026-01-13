/// Car Model
/// Represents a car available for rental with all its details
class CarModel {
  final String id;
  final String name;
  final String brand;
  final String category; // SUV, Sedan, Hatchback, etc.
  final double pricePerDay;
  final String imageUrl;
  final int seats;
  final String transmission; // Automatic or Manual
  final String fuelType; // Petrol, Diesel, Electric
  final double rating;
  final bool isAvailable;
  final List<String> features;

  CarModel({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.pricePerDay,
    required this.imageUrl,
    required this.seats,
    required this.transmission,
    required this.fuelType,
    required this.rating,
    required this.isAvailable,
    required this.features,
  });

  /// Convert Car object to Map for storage
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'brand': brand,
      'category': category,
      'pricePerDay': pricePerDay,
      'imageUrl': imageUrl,
      'seats': seats,
      'transmission': transmission,
      'fuelType': fuelType,
      'rating': rating,
      'isAvailable': isAvailable,
      'features': features,
    };
  }

  /// Create Car object from Map
  factory CarModel.fromMap(Map<String, dynamic> map) {
    return CarModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      brand: map['brand'] ?? '',
      category: map['category'] ?? '',
      pricePerDay: (map['pricePerDay'] ?? 0).toDouble(),
      imageUrl: map['imageUrl'] ?? '',
      seats: map['seats'] ?? 0,
      transmission: map['transmission'] ?? '',
      fuelType: map['fuelType'] ?? '',
      rating: (map['rating'] ?? 0).toDouble(),
      isAvailable: map['isAvailable'] ?? false,
      features: List<String>.from(map['features'] ?? []),
    );
  }

  /// Create a copy of the car with updated fields
  CarModel copyWith({
    String? id,
    String? name,
    String? brand,
    String? category,
    double? pricePerDay,
    String? imageUrl,
    int? seats,
    String? transmission,
    String? fuelType,
    double? rating,
    bool? isAvailable,
    List<String>? features,
  }) {
    return CarModel(
      id: id ?? this.id,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      category: category ?? this.category,
      pricePerDay: pricePerDay ?? this.pricePerDay,
      imageUrl: imageUrl ?? this.imageUrl,
      seats: seats ?? this.seats,
      transmission: transmission ?? this.transmission,
      fuelType: fuelType ?? this.fuelType,
      rating: rating ?? this.rating,
      isAvailable: isAvailable ?? this.isAvailable,
      features: features ?? this.features,
    );
  }
}
