// test/features/listings/presentation/listings_bloc_test.dart
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

import 'package:home_listing_app/core/error/failures.dart';
import 'package:home_listing_app/features/listings/domain/entities/listing.dart';
import 'package:home_listing_app/features/listings/domain/entities/listing_filter.dart';
import 'package:home_listing_app/features/listings/domain/usecases/get_listings.dart';
import 'package:home_listing_app/features/listings/domain/usecases/toggle_favorite.dart';
import 'package:home_listing_app/features/listings/presentation/bloc/listings_bloc.dart';

class MockGetListings extends Mock implements GetListings {}
class MockToggleFavorite extends Mock implements ToggleFavorite {}

final _tListing = Listing(
  id: '1',
  title: 'Test Apartment',
  description: 'desc',
  address: '123 St',
  city: 'Addis Ababa',
  price: 25000,
  listingType: ListingType.rent,
  propertyType: PropertyType.apartment,
  bedrooms: 2,
  bathrooms: 1,
  squareFeet: 900,
  imageUrls: [],
  agentName: 'Agent',
  agentPhone: '+251900000000',
  agentAvatarUrl: '',
  listedAt: DateTime(2024),
);

void main() {
  late MockGetListings mockGetListings;
  late MockToggleFavorite mockToggleFavorite;

  setUp(() {
    mockGetListings = MockGetListings();
    mockToggleFavorite = MockToggleFavorite();
    registerFallbackValue(const GetListingsParams(filter: ListingFilter()));
    registerFallbackValue(const ToggleFavoriteParams(listingId: ''));
  });

  ListingsBloc buildBloc() => ListingsBloc(
        getListings: mockGetListings,
        toggleFavoriteUseCase: mockToggleFavorite,
      );

  group('LoadListings', () {
    blocTest<ListingsBloc, ListingsState>(
      'emits [Loading, Loaded] on success',
      build: buildBloc,
      setUp: () {
        when(() => mockGetListings(any()))
            .thenAnswer((_) async => Right([_tListing]));
      },
      act: (bloc) => bloc.add(const LoadListings()),
      expect: () => [
        isA<ListingsLoading>(),
        isA<ListingsLoaded>()
            .having((s) => s.listings, 'listings', [_tListing]),
      ],
    );

    blocTest<ListingsBloc, ListingsState>(
      'emits [Loading, Error] on failure',
      build: buildBloc,
      setUp: () {
        when(() => mockGetListings(any()))
            .thenAnswer((_) async => const Left(ServerFailure()));
      },
      act: (bloc) => bloc.add(const LoadListings()),
      expect: () => [
        isA<ListingsLoading>(),
        isA<ListingsError>(),
      ],
    );
  });

  group('ToggleFavorite', () {
    blocTest<ListingsBloc, ListingsState>(
      'updates listing favorite state',
      build: buildBloc,
      seed: () => ListingsLoaded(
        listings: [_tListing],
        activeFilter: const ListingFilter(),
      ),
      setUp: () {
        when(() => mockToggleFavorite(any()))
            .thenAnswer((_) async => const Right(true));
      },
      act: (bloc) => bloc.add(const ToggleFavoriteEvent('1')),
      expect: () => [
        isA<ListingsLoaded>().having(
          (s) => s.listings.first.isFavorite,
          'isFavorite',
          true,
        ),
      ],
    );
  });
}
