// lib/features/listings/data/repositories/listing_repository_impl.dart
import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/listing.dart';
import '../../domain/entities/listing_filter.dart';
import '../../domain/repositories/listing_repository.dart';
import '../datasources/listing_local_datasource.dart';
import '../datasources/listing_remote_datasource.dart';

class ListingRepositoryImpl implements ListingRepository {
  final ListingRemoteDatasource? remoteDatasource;
  final ListingLocalDatasource localDatasource;

  // Set useMock=true during development to avoid hitting real API
  final bool useMock;

  ListingRepositoryImpl({
    this.remoteDatasource,
    required this.localDatasource,
    this.useMock = true,
  });

  @override
  Future<Either<Failure, List<Listing>>> getListings(
      ListingFilter filter) async {
    try {
      if (useMock) {
        // Use local mock data
        var models = await localDatasource.getCachedListings();
        var favorites = await localDatasource.getFavoriteIds();

        // Apply in-memory filtering
        if (filter.listingType != null) {
          models = models
              .where((m) => m.listingType == filter.listingType!.name)
              .toList();
        }
        if (filter.propertyType != null) {
          models = models
              .where((m) => m.propertyType == filter.propertyType!.name)
              .toList();
        }
        if (filter.minPrice != null) {
          models = models.where((m) => m.price >= filter.minPrice!).toList();
        }
        if (filter.maxPrice != null) {
          models = models.where((m) => m.price <= filter.maxPrice!).toList();
        }
        if (filter.minBedrooms != null) {
          models = models
              .where((m) => m.bedrooms >= filter.minBedrooms!)
              .toList();
        }

        return Right(models
            .map((m) => m.toEntity().copyWith(
                  isFavorite: favorites.contains(m.id),
                ))
            .toList());
      }

      // Real remote fetch
      final models = await remoteDatasource!.getListings(filter);
      final favorites = await localDatasource.getFavoriteIds();
      await localDatasource.cacheListings(models);

      return Right(models
          .map((m) => m.toEntity().copyWith(
                isFavorite: favorites.contains(m.id),
              ))
          .toList());
    } on NetworkException {
      // Fallback to cache
      try {
        final cached = await localDatasource.getCachedListings();
        return Right(cached.map((m) => m.toEntity()).toList());
      } on CacheException {
        return const Left(NetworkFailure());
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Listing>> getListingById(String id) async {
    try {
      if (useMock) {
        final models = await localDatasource.getCachedListings();
        final model = models.firstWhere(
          (m) => m.id == id,
          orElse: () => throw const CacheException(message: 'Not found'),
        );
        final favorites = await localDatasource.getFavoriteIds();
        return Right(model.toEntity().copyWith(
              isFavorite: favorites.contains(id),
            ));
      }

      final model = await remoteDatasource!.getListingById(id);
      final favorites = await localDatasource.getFavoriteIds();
      return Right(model.toEntity().copyWith(
            isFavorite: favorites.contains(id),
          ));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<Listing>>> getFeaturedListings() async {
    try {
      if (useMock) {
        final models = await localDatasource.getCachedListings();
        final featured = models.where((m) => m.isFeatured).toList();
        return Right(featured.map((m) => m.toEntity()).toList());
      }

      final models = await remoteDatasource!.getFeaturedListings();
      return Right(models.map((m) => m.toEntity()).toList());
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, List<Listing>>> getFavorites() async {
    try {
      final favoriteIds = await localDatasource.getFavoriteIds();
      final models = await localDatasource.getCachedListings();
      final favorites =
          models.where((m) => favoriteIds.contains(m.id)).toList();
      return Right(favorites
          .map((m) => m.toEntity().copyWith(isFavorite: true))
          .toList());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, bool>> toggleFavorite(String listingId) async {
    try {
      var ids = await localDatasource.getFavoriteIds();
      final isFavorite = ids.contains(listingId);

      if (isFavorite) {
        ids = ids.where((id) => id != listingId).toList();
      } else {
        ids = [...ids, listingId];
      }

      await localDatasource.saveFavoriteIds(ids);
      return Right(!isFavorite);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }
}
