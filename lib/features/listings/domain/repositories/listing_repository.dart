// lib/features/listings/domain/repositories/listing_repository.dart
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/listing.dart';
import '../entities/listing_filter.dart';

abstract class ListingRepository {
  Future<Either<Failure, List<Listing>>> getListings(ListingFilter filter);
  Future<Either<Failure, Listing>> getListingById(String id);
  Future<Either<Failure, List<Listing>>> getFeaturedListings();
  Future<Either<Failure, List<Listing>>> getFavorites();
  Future<Either<Failure, bool>> toggleFavorite(String listingId);
}
