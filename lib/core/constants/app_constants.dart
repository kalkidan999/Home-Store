// lib/core/constants/app_constants.dart

class AppConstants {
  AppConstants._();

  static const String appName = 'HomeList';
  static const String baseUrl = 'https://api.homelist.example.com/v1';

  // Cache keys
  static const String cachedListingsKey = 'CACHED_LISTINGS';

  // Pagination
  static const int pageSize = 20;
}

class AppStrings {
  AppStrings._();

  static const String forRent = 'For Rent';
  static const String forSale = 'For Sale';
  static const String allListings = 'All Listings';
  static const String noListings = 'No listings found';
  static const String errorLoading = 'Failed to load listings';
  static const String retry = 'Retry';
  static const String bedrooms = 'Bedrooms';
  static const String bathrooms = 'Bathrooms';
  static const String sqft = 'sq ft';
  static const String perMonth = '/mo';
  static const String contactAgent = 'Contact Agent';
}
