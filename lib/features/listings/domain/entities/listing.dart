// lib/features/listings/domain/entities/listing.dart
import 'package:equatable/equatable.dart';

enum ListingType { rent, sale }

enum PropertyType { apartment, house, villa, studio, penthouse }

class Listing extends Equatable {
  final String id;
  final String title;
  final String description;
  final String address;
  final String city;
  final double price;
  final ListingType listingType;
  final PropertyType propertyType;
  final int bedrooms;
  final int bathrooms;
  final double squareFeet;
  final List<String> imageUrls;
  final double? latitude;
  final double? longitude;
  final String agentName;
  final String agentPhone;
  final String agentAvatarUrl;
  final bool isFeatured;
  final bool isFavorite;
  final DateTime listedAt;

  const Listing({
    required this.id,
    required this.title,
    required this.description,
    required this.address,
    required this.city,
    required this.price,
    required this.listingType,
    required this.propertyType,
    required this.bedrooms,
    required this.bathrooms,
    required this.squareFeet,
    required this.imageUrls,
    this.latitude,
    this.longitude,
    required this.agentName,
    required this.agentPhone,
    required this.agentAvatarUrl,
    this.isFeatured = false,
    this.isFavorite = false,
    required this.listedAt,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        address,
        city,
        price,
        listingType,
        propertyType,
        bedrooms,
        bathrooms,
        squareFeet,
        imageUrls,
        latitude,
        longitude,
        agentName,
        agentPhone,
        agentAvatarUrl,
        isFeatured,
        isFavorite,
        listedAt,
      ];

  Listing copyWith({
    String? id,
    String? title,
    String? description,
    String? address,
    String? city,
    double? price,
    ListingType? listingType,
    PropertyType? propertyType,
    int? bedrooms,
    int? bathrooms,
    double? squareFeet,
    List<String>? imageUrls,
    double? latitude,
    double? longitude,
    String? agentName,
    String? agentPhone,
    String? agentAvatarUrl,
    bool? isFeatured,
    bool? isFavorite,
    DateTime? listedAt,
  }) {
    return Listing(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      address: address ?? this.address,
      city: city ?? this.city,
      price: price ?? this.price,
      listingType: listingType ?? this.listingType,
      propertyType: propertyType ?? this.propertyType,
      bedrooms: bedrooms ?? this.bedrooms,
      bathrooms: bathrooms ?? this.bathrooms,
      squareFeet: squareFeet ?? this.squareFeet,
      imageUrls: imageUrls ?? this.imageUrls,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      agentName: agentName ?? this.agentName,
      agentPhone: agentPhone ?? this.agentPhone,
      agentAvatarUrl: agentAvatarUrl ?? this.agentAvatarUrl,
      isFeatured: isFeatured ?? this.isFeatured,
      isFavorite: isFavorite ?? this.isFavorite,
      listedAt: listedAt ?? this.listedAt,
    );
  }
}
