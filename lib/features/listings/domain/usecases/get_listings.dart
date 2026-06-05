// lib/features/listings/domain/usecases/get_listings.dart
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/listing.dart';
import '../entities/listing_filter.dart';
import '../repositories/listing_repository.dart';

class GetListings extends UseCase<List<Listing>, GetListingsParams> {
  final ListingRepository repository;

  GetListings(this.repository);

  @override
  Future<Either<Failure, List<Listing>>> call(GetListingsParams params) {
    return repository.getListings(params.filter);
  }
}

class GetListingsParams extends Equatable {
  final ListingFilter filter;

  const GetListingsParams({required this.filter});

  @override
  List<Object?> get props => [filter];
}
