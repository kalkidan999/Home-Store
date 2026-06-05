// lib/features/listings/domain/entities/listing_filter.dart
import 'package:equatable/equatable.dart';
import 'listing.dart';

class ListingFilter extends Equatable {
  final ListingType? listingType;
  final PropertyType? propertyType;
  final double? minPrice;
  final double? maxPrice;
  final int? minBedrooms;
  final String? city;
  final int page;
  final int pageSize;

  const ListingFilter({
    this.listingType,
    this.propertyType,
    this.minPrice,
    this.maxPrice,
    this.minBedrooms,
    this.city,
    this.page = 1,
    this.pageSize = 20,
  });

  ListingFilter copyWith({
    ListingType? listingType,
    PropertyType? propertyType,
    double? minPrice,
    double? maxPrice,
    int? minBedrooms,
    String? city,
    int? page,
    int? pageSize,
    bool clearListingType = false,
    bool clearPropertyType = false,
  }) {
    return ListingFilter(
      listingType: clearListingType ? null : (listingType ?? this.listingType),
      propertyType:
          clearPropertyType ? null : (propertyType ?? this.propertyType),
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      minBedrooms: minBedrooms ?? this.minBedrooms,
      city: city ?? this.city,
      page: page ?? this.page,
      pageSize: pageSize ?? this.pageSize,
    );
  }

  @override
  List<Object?> get props => [
        listingType,
        propertyType,
        minPrice,
        maxPrice,
        minBedrooms,
        city,
        page,
        pageSize,
      ];
}
