import '../models/car_model.dart';

/// Mock Data for Cars
/// This file contains sample car data for the app
/// In a real app, this would come from a backend API
class MockCarData {
  static List<CarModel> getCars() {
    return [
      CarModel(
        id: '1',
        name: 'Fortuner',
        brand: 'Toyota',
        category: 'SUV',
        pricePerDay: 5500,
        imageUrl:
            'https://images.unsplash.com/photo-1519641471654-76ce0107ad1b?w=800',
        seats: 7,
        transmission: 'Automatic',
        fuelType: 'Diesel',
        rating: 4.8,
        isAvailable: true,
        features: [
          '4WD',
          'Sunroof',
          'Leather Seats',
          'GPS Navigation',
          'Bluetooth',
          'Parking Sensors',
        ],
      ),
      CarModel(
        id: '2',
        name: 'City',
        brand: 'Honda',
        category: 'Sedan',
        pricePerDay: 2500,
        imageUrl:
            'https://images.unsplash.com/photo-1549317661-bd32c8ce0db2?w=800',
        seats: 5,
        transmission: 'Manual',
        fuelType: 'Petrol',
        rating: 4.5,
        isAvailable: true,
        features: [
          'Air Conditioning',
          'Power Windows',
          'Music System',
          'Airbags',
          'ABS',
        ],
      ),
      CarModel(
        id: '3',
        name: 'Creta',
        brand: 'Hyundai',
        category: 'SUV',
        pricePerDay: 3500,
        imageUrl:
            'https://images.unsplash.com/photo-1533473359331-0135ef1b58bf?w=800',
        seats: 5,
        transmission: 'Automatic',
        fuelType: 'Diesel',
        rating: 4.7,
        isAvailable: true,
        features: [
          'Sunroof',
          'Cruise Control',
          'Touchscreen',
          'Reverse Camera',
          'Wireless Charging',
          'Ventilated Seats',
        ],
      ),
      CarModel(
        id: '4',
        name: 'Swift',
        brand: 'Maruti Suzuki',
        category: 'Hatchback',
        pricePerDay: 1800,
        imageUrl:
            'https://images.unsplash.com/photo-1552519507-da3b142c6e3d?w=800',
        seats: 5,
        transmission: 'Manual',
        fuelType: 'Petrol',
        rating: 4.3,
        isAvailable: true,
        features: [
          'Air Conditioning',
          'Power Steering',
          'Central Locking',
          'Music System',
          'Airbags',
        ],
      ),
      CarModel(
        id: '5',
        name: 'Innova Crysta',
        brand: 'Toyota',
        category: 'MUV',
        pricePerDay: 4200,
        imageUrl:
            'https://images.unsplash.com/photo-1552519507-da3b142c6e3d?w=800',
        seats: 8,
        transmission: 'Automatic',
        fuelType: 'Diesel',
        rating: 4.9,
        isAvailable: true,
        features: [
          'Captain Seats',
          'Touchscreen',
          'Rear AC',
          'Parking Sensors',
          'Cruise Control',
          'Push Start',
        ],
      ),
      CarModel(
        id: '6',
        name: 'Verna',
        brand: 'Hyundai',
        category: 'Sedan',
        pricePerDay: 2800,
        imageUrl:
            'https://images.unsplash.com/photo-1605559424843-9e4c228bf1c2?w=800',
        seats: 5,
        transmission: 'Automatic',
        fuelType: 'Petrol',
        rating: 4.6,
        isAvailable: false,
        features: [
          'Sunroof',
          'Touchscreen',
          'Wireless Charging',
          'Cruise Control',
          'Ventilated Seats',
          'LED Headlights',
        ],
      ),
      CarModel(
        id: '7',
        name: 'Thar',
        brand: 'Mahindra',
        category: 'SUV',
        pricePerDay: 4500,
        imageUrl:
            'https://images.unsplash.com/photo-1606664515524-ed2f786a0bd6?w=800',
        seats: 4,
        transmission: 'Manual',
        fuelType: 'Diesel',
        rating: 4.7,
        isAvailable: true,
        features: [
          '4WD',
          'Convertible Top',
          'Off-Road Capable',
          'Touchscreen',
          'Adventure Ready',
          'Roof Rails',
        ],
      ),
      CarModel(
        id: '8',
        name: 'Nexon EV',
        brand: 'Tata',
        category: 'SUV',
        pricePerDay: 3200,
        imageUrl:
            'https://images.unsplash.com/photo-1593941707882-a5bba14938c7?w=800',
        seats: 5,
        transmission: 'Automatic',
        fuelType: 'Electric',
        rating: 4.4,
        isAvailable: true,
        features: [
          'Electric',
          '300km Range',
          'Fast Charging',
          'Touchscreen',
          'Connected Car',
          'Eco-Friendly',
        ],
      ),
      CarModel(
        id: '9',
        name: 'Seltos',
        brand: 'Kia',
        category: 'SUV',
        pricePerDay: 3800,
        imageUrl:
            'https://images.unsplash.com/photo-1581540222194-0def2dda95b8?w=800',
        seats: 5,
        transmission: 'Automatic',
        fuelType: 'Petrol',
        rating: 4.8,
        isAvailable: true,
        features: [
          'Sunroof',
          '360 Camera',
          'Ventilated Seats',
          'Wireless Charging',
          'Bose Speakers',
          'LED Lights',
        ],
      ),
      CarModel(
        id: '10',
        name: 'Baleno',
        brand: 'Maruti Suzuki',
        category: 'Hatchback',
        pricePerDay: 2000,
        imageUrl:
            'https://images.unsplash.com/photo-1568605117036-5fe5e7bab0b7?w=800',
        seats: 5,
        transmission: 'Automatic',
        fuelType: 'Petrol',
        rating: 4.4,
        isAvailable: true,
        features: [
          'Touchscreen',
          'Automatic Climate Control',
          'Push Start',
          'Reverse Camera',
          'Airbags',
          'Cruise Control',
        ],
      ),
    ];
  }

  /// Get available cars only
  static List<CarModel> getAvailableCars() {
    return getCars().where((car) => car.isAvailable).toList();
  }

  /// Get cars by category
  static List<CarModel> getCarsByCategory(String category) {
    return getCars().where((car) => car.category == category).toList();
  }

  /// Get car by ID
  static CarModel? getCarById(String id) {
    try {
      return getCars().firstWhere((car) => car.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Get all unique categories
  static List<String> getCategories() {
    return ['All', 'SUV', 'Sedan', 'Hatchback', 'MUV'];
  }
}
