class Listing {
  final String id;
  final String title;
  final String description;
  final PropertyType propertyType;
  final CapacityType capacity;
  final double price;
  final String location;
  final String address;
  final List<String> images;
  final bool isAvailable;
  final String ownerId;
  final List<String> amenities;
  final DateTime createdAt;
  final DateTime updatedAt;

  Listing({
    required this.id,
    required this.title,
    required this.description,
    required this.propertyType,
    required this.capacity,
    required this.price,
    required this.location,
    required this.address,
    required this.images,
    required this.isAvailable,
    required this.ownerId,
    required this.amenities,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'propertyType': propertyType.name,
    'capacity': capacity.name,
    'price': price,
    'location': location,
    'address': address,
    'images': images,
    'isAvailable': isAvailable,
    'ownerId': ownerId,
    'amenities': amenities,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory Listing.fromJson(Map<String, dynamic> json) => Listing(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    propertyType: PropertyType.values.firstWhere((e) => e.name == json['propertyType']),
    capacity: CapacityType.values.firstWhere((e) => e.name == json['capacity']),
    price: json['price'].toDouble(),
    location: json['location'],
    address: json['address'],
    images: List<String>.from(json['images']),
    isAvailable: json['isAvailable'],
    ownerId: json['ownerId'],
    amenities: List<String>.from(json['amenities']),
    createdAt: DateTime.parse(json['createdAt']),
    updatedAt: DateTime.parse(json['updatedAt']),
  );

  Listing copyWith({
    String? id,
    String? title,
    String? description,
    PropertyType? propertyType,
    CapacityType? capacity,
    double? price,
    String? location,
    String? address,
    List<String>? images,
    bool? isAvailable,
    String? ownerId,
    List<String>? amenities,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => Listing(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    propertyType: propertyType ?? this.propertyType,
    capacity: capacity ?? this.capacity,
    price: price ?? this.price,
    location: location ?? this.location,
    address: address ?? this.address,
    images: images ?? this.images,
    isAvailable: isAvailable ?? this.isAvailable,
    ownerId: ownerId ?? this.ownerId,
    amenities: amenities ?? this.amenities,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}

enum PropertyType { house, room }
enum CapacityType { individual, shared }
