// lib/features/listings/data/models/listing_model.dart
import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/listing.dart';

part 'listing_model.g.dart';

@JsonSerializable()
class ListingModel {
  final String id;
  final String title;
  final String description;
  final String address;
  final String city;
  final double price;

  @JsonKey(name: 'listing_type')
  final String listingType;

  @JsonKey(name: 'property_type')
  final String propertyType;

  final int bedrooms;
  final int bathrooms;

  @JsonKey(name: 'square_feet')
  final double squareFeet;

  @JsonKey(name: 'image_urls')
  final List<String> imageUrls;

  final double? latitude;
  final double? longitude;

  @JsonKey(name: 'agent_name')
  final String agentName;

  @JsonKey(name: 'agent_phone')
  final String agentPhone;

  @JsonKey(name: 'agent_avatar_url')
  final String agentAvatarUrl;

  @JsonKey(name: 'is_featured')
  final bool isFeatured;

  @JsonKey(name: 'listed_at')
  final String listedAt;

  const ListingModel({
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
    required this.listedAt,
  });

  factory ListingModel.fromJson(Map<String, dynamic> json) =>
      _$ListingModelFromJson(json);

  Map<String, dynamic> toJson() => _$ListingModelToJson(this);

  Listing toEntity() => Listing(
        id: id,
        title: title,
        description: description,
        address: address,
        city: city,
        price: price,
        listingType: listingType == 'rent' ? ListingType.rent : ListingType.sale,
        propertyType: _parsePropertyType(propertyType),
        bedrooms: bedrooms,
        bathrooms: bathrooms,
        squareFeet: squareFeet,
        imageUrls: imageUrls,
        latitude: latitude,
        longitude: longitude,
        agentName: agentName,
        agentPhone: agentPhone,
        agentAvatarUrl: agentAvatarUrl,
        isFeatured: isFeatured,
        listedAt: DateTime.parse(listedAt),
      );

  PropertyType _parsePropertyType(String type) {
    switch (type) {
      case 'house':
        return PropertyType.house;
      case 'villa':
        return PropertyType.villa;
      case 'studio':
        return PropertyType.studio;
      case 'penthouse':
        return PropertyType.penthouse;
      default:
        return PropertyType.apartment;
    }
  }

  factory ListingModel.fromEntity(Listing listing) => ListingModel(
        id: listing.id,
        title: listing.title,
        description: listing.description,
        address: listing.address,
        city: listing.city,
        price: listing.price,
        listingType:
            listing.listingType == ListingType.rent ? 'rent' : 'sale',
        propertyType: listing.propertyType.name,
        bedrooms: listing.bedrooms,
        bathrooms: listing.bathrooms,
        squareFeet: listing.squareFeet,
        imageUrls: listing.imageUrls,
        latitude: listing.latitude,
        longitude: listing.longitude,
        agentName: listing.agentName,
        agentPhone: listing.agentPhone,
        agentAvatarUrl: listing.agentAvatarUrl,
        isFeatured: listing.isFeatured,
        listedAt: listing.listedAt.toIso8601String(),
      );
}
