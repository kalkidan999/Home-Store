// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'listing_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListingModel _$ListingModelFromJson(Map<String, dynamic> json) => ListingModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      address: json['address'] as String,
      city: json['city'] as String,
      price: (json['price'] as num).toDouble(),
      listingType: json['listing_type'] as String,
      propertyType: json['property_type'] as String,
      bedrooms: (json['bedrooms'] as num).toInt(),
      bathrooms: (json['bathrooms'] as num).toInt(),
      squareFeet: (json['square_feet'] as num).toDouble(),
      imageUrls: (json['image_urls'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      agentName: json['agent_name'] as String,
      agentPhone: json['agent_phone'] as String,
      agentAvatarUrl: json['agent_avatar_url'] as String,
      isFeatured: json['is_featured'] as bool? ?? false,
      listedAt: json['listed_at'] as String,
    );

Map<String, dynamic> _$ListingModelToJson(ListingModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'address': instance.address,
      'city': instance.city,
      'price': instance.price,
      'listing_type': instance.listingType,
      'property_type': instance.propertyType,
      'bedrooms': instance.bedrooms,
      'bathrooms': instance.bathrooms,
      'square_feet': instance.squareFeet,
      'image_urls': instance.imageUrls,
      'latitude': instance.latitude,
      'longitude': instance.longitude,
      'agent_name': instance.agentName,
      'agent_phone': instance.agentPhone,
      'agent_avatar_url': instance.agentAvatarUrl,
      'is_featured': instance.isFeatured,
      'listed_at': instance.listedAt,
    };
