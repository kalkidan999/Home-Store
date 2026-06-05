// lib/features/listings/domain/usecases/get_listing_by_id.dart
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/listing.dart';
import '../repositories/listing_repository.dart';

class GetListingById extends UseCase<Listing, GetListingByIdParams> {
  final ListingRepository repository;

  GetListingById(this.repository);

  @override
  Future<Either<Failure, Listing>> call(GetListingByIdParams params) {
    return repository.getListingById(params.id);
  }
}

class GetListingByIdParams extends Equatable {
  final String id;

  const GetListingByIdParams({required this.id});

  @override
  List<Object?> get props => [id];
}
