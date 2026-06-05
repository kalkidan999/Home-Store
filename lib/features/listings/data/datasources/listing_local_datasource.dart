// lib/features/listings/data/datasources/listing_local_datasource.dart
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/listing_model.dart';

abstract class ListingLocalDatasource {
  Future<List<ListingModel>> getCachedListings();
  Future<void> cacheListings(List<ListingModel> listings);
  Future<List<String>> getFavoriteIds();
  Future<void> saveFavoriteIds(List<String> ids);
}

class ListingLocalDatasourceImpl implements ListingLocalDatasource {
  final SharedPreferences prefs;

  ListingLocalDatasourceImpl({required this.prefs});

  @override
  Future<List<ListingModel>> getCachedListings() async {
    final jsonString = prefs.getString(AppConstants.cachedListingsKey);
    if (jsonString == null) throw const CacheException(message: 'No cached listings');

    final List<dynamic> decoded = jsonDecode(jsonString);
    return decoded.map((json) => ListingModel.fromJson(json)).toList();
  }

  @override
  Future<void> cacheListings(List<ListingModel> listings) async {
    final jsonList = listings.map((m) => m.toJson()).toList();
    await prefs.setString(
      AppConstants.cachedListingsKey,
      jsonEncode(jsonList),
    );
  }

  @override
  Future<List<String>> getFavoriteIds() async {
    return prefs.getStringList('FAVORITE_IDS') ?? [];
  }

  @override
  Future<void> saveFavoriteIds(List<String> ids) async {
    await prefs.setStringList('FAVORITE_IDS', ids);
  }
}

// ── Mock local datasource for development / testing ──────────────────────────
class MockListingLocalDatasource implements ListingLocalDatasource {
  List<String> _favorites = [];

  @override
  Future<List<ListingModel>> getCachedListings() async => _mockListings;

  @override
  Future<void> cacheListings(List<ListingModel> listings) async {}

  @override
  Future<List<String>> getFavoriteIds() async => _favorites;

  @override
  Future<void> saveFavoriteIds(List<String> ids) async {
    _favorites = ids;
  }

  static final List<ListingModel> _mockListings = [
    ListingModel(
      id: '1',
      title: 'Modern Downtown Apartment',
      description:
          'A beautifully renovated apartment in the heart of downtown. Stunning city views, open-plan living, and premium finishes throughout.',
      address: '123 Main Street, Apt 4B',
      city: 'Addis Ababa',
      price: 25000,
      listingType: 'rent',
      propertyType: 'apartment',
      bedrooms: 2,
      bathrooms: 2,
      squareFeet: 950,
      imageUrls: [
        'https://images.unsplash.com/photo-1522708323590-d24dbb6b0267?w=800',
        'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2?w=800',
      ],
      latitude: 9.0320,
      longitude: 38.7469,
      agentName: 'Sara Tesfaye',
      agentPhone: '+251911234567',
      agentAvatarUrl:
          'https://i.pravatar.cc/150?img=47',
      isFeatured: true,
      listedAt: DateTime.now().subtract(const Duration(days: 2)).toIso8601String(),
    ),
    ListingModel(
      id: '2',
      title: 'Spacious Family Villa',
      description:
          'Stunning 4-bedroom villa with private garden, swimming pool, and panoramic mountain views. Perfect for families seeking luxury and comfort.',
      address: '45 Bole Road',
      city: 'Addis Ababa',
      price: 12500000,
      listingType: 'sale',
      propertyType: 'villa',
      bedrooms: 4,
      bathrooms: 3,
      squareFeet: 3200,
      imageUrls: [
        'https://images.unsplash.com/photo-1613977257363-707ba9348227?w=800',
        'https://images.unsplash.com/photo-1613977257592-4871e5fcd7c4?w=800',
      ],
      latitude: 9.0150,
      longitude: 38.7650,
      agentName: 'Bereket Alemu',
      agentPhone: '+251922345678',
      agentAvatarUrl: 'https://i.pravatar.cc/150?img=33',
      isFeatured: true,
      listedAt: DateTime.now().subtract(const Duration(days: 5)).toIso8601String(),
    ),
    ListingModel(
      id: '3',
      title: 'Cozy Studio Near University',
      description:
          'Bright and modern studio apartment, fully furnished with high-speed internet. Great location near transport links and cafes.',
      address: '78 Arat Kilo',
      city: 'Addis Ababa',
      price: 8000,
      listingType: 'rent',
      propertyType: 'studio',
      bedrooms: 0,
      bathrooms: 1,
      squareFeet: 420,
      imageUrls: [
        'https://images.unsplash.com/photo-1493809842364-78817add7ffb?w=800',
      ],
      latitude: 9.0420,
      longitude: 38.7620,
      agentName: 'Hana Girma',
      agentPhone: '+251933456789',
      agentAvatarUrl: 'https://i.pravatar.cc/150?img=5',
      isFeatured: false,
      listedAt: DateTime.now().subtract(const Duration(days: 1)).toIso8601String(),
    ),
    ListingModel(
      id: '4',
      title: 'Luxury Penthouse Suite',
      description:
          'Exclusive penthouse with floor-to-ceiling windows, rooftop terrace, and concierge service. The pinnacle of urban living.',
      address: '1 Kazanchis Tower',
      city: 'Addis Ababa',
      price: 45000,
      listingType: 'rent',
      propertyType: 'penthouse',
      bedrooms: 3,
      bathrooms: 3,
      squareFeet: 2100,
      imageUrls: [
        'https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=800',
        'https://images.unsplash.com/photo-1600607688969-a5bfcd646154?w=800',
      ],
      latitude: 9.0250,
      longitude: 38.7530,
      agentName: 'Solomon Tadesse',
      agentPhone: '+251944567890',
      agentAvatarUrl: 'https://i.pravatar.cc/150?img=12',
      isFeatured: true,
      listedAt: DateTime.now().subtract(const Duration(days: 3)).toIso8601String(),
    ),
    ListingModel(
      id: '5',
      title: 'Charming Townhouse',
      description:
          'Three-storey townhouse in a quiet neighborhood. Private garage, garden, and modern kitchen. Move-in ready.',
      address: '22 Yeka Hills',
      city: 'Addis Ababa',
      price: 7800000,
      listingType: 'sale',
      propertyType: 'house',
      bedrooms: 3,
      bathrooms: 2,
      squareFeet: 1800,
      imageUrls: [
        'https://images.unsplash.com/photo-1568605114967-8130f3a36994?w=800',
      ],
      latitude: 9.0050,
      longitude: 38.7800,
      agentName: 'Tigist Bekele',
      agentPhone: '+251955678901',
      agentAvatarUrl: 'https://i.pravatar.cc/150?img=25',
      isFeatured: false,
      listedAt: DateTime.now().subtract(const Duration(days: 7)).toIso8601String(),
    ),
    ListingModel(
      id: '6',
      title: '2BR Apartment with Pool Access',
      description:
          'Bright two-bedroom apartment in a gated compound. Residents enjoy access to swimming pool, gym, and 24/7 security.',
      address: '55 Sarbet',
      city: 'Addis Ababa',
      price: 18000,
      listingType: 'rent',
      propertyType: 'apartment',
      bedrooms: 2,
      bathrooms: 1,
      squareFeet: 1100,
      imageUrls: [
        'https://images.unsplash.com/photo-1554995207-c18c203602cb?w=800',
        'https://images.unsplash.com/photo-1600566753086-00f18fb6b3ea?w=800',
      ],
      latitude: 9.0100,
      longitude: 38.7450,
      agentName: 'Yonas Haile',
      agentPhone: '+251966789012',
      agentAvatarUrl: 'https://i.pravatar.cc/150?img=18',
      isFeatured: false,
      listedAt: DateTime.now().subtract(const Duration(hours: 18)).toIso8601String(),
    ),
  ];
}
