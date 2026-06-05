// test/features/listings/data/listing_repository_impl_test.dart
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:home_listing_app/features/listings/domain/entities/listing.dart';
import 'package:mocktail/mocktail.dart';

import 'package:home_listing_app/core/error/exceptions.dart';
import 'package:home_listing_app/core/error/failures.dart';
import 'package:home_listing_app/features/listings/data/datasources/listing_local_datasource.dart';
import 'package:home_listing_app/features/listings/data/repositories/listing_repository_impl.dart';
import 'package:home_listing_app/features/listings/domain/entities/listing_filter.dart';

class MockLocalDatasource extends Mock implements ListingLocalDatasource {}

void main() {
  late MockLocalDatasource mockLocal;
  late ListingRepositoryImpl repo;

  // Instantiate the real mock datasource to read its public seed data
  final seedDatasource = MockListingLocalDatasource();

  setUp(() {
    mockLocal = MockLocalDatasource();
    repo = ListingRepositoryImpl(
      localDatasource: mockLocal,
      useMock: true,
    );
  });

  group('getListings', () {
    test('returns listings from mock local datasource', () async {
      final seedModels = await seedDatasource.getCachedListings();
      when(() => mockLocal.getCachedListings())
          .thenAnswer((_) async => seedModels);
      when(() => mockLocal.getFavoriteIds()).thenAnswer((_) async => []);

      final result = await repo.getListings(const ListingFilter());

      expect(result, isA<Right>());
      result.fold(
        (_) => fail('expected Right'),
        (listings) => expect(listings.length, seedModels.length),
      );
    });

    test('filters by listing type', () async {
      final seedModels = await seedDatasource.getCachedListings();
      when(() => mockLocal.getCachedListings())
          .thenAnswer((_) async => seedModels);
      when(() => mockLocal.getFavoriteIds()).thenAnswer((_) async => []);

      final result = await repo.getListings(
        const ListingFilter(listingType: ListingType.rent),
      );

      result.fold(
        (_) => fail('expected Right'),
        (listings) {
          expect(
              listings.every((l) => l.listingType == ListingType.rent), true);
        },
      );
    });

    test('returns CacheFailure on CacheException', () async {
      when(() => mockLocal.getCachedListings())
          .thenThrow(const CacheException());
      when(() => mockLocal.getFavoriteIds()).thenAnswer((_) async => []);

      final result = await repo.getListings(const ListingFilter());

      expect(result, isA<Left>());
      result.fold(
        (failure) => expect(failure, isA<CacheFailure>()),
        (_) => fail('expected Left'),
      );
    });
  });
}
