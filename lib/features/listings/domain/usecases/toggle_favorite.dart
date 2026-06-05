// lib/features/listings/domain/usecases/toggle_favorite.dart
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/listing_repository.dart';

class ToggleFavorite extends UseCase<bool, ToggleFavoriteParams> {
  final ListingRepository repository;

  ToggleFavorite(this.repository);

  @override
  Future<Either<Failure, bool>> call(ToggleFavoriteParams params) {
    return repository.toggleFavorite(params.listingId);
  }
}

class ToggleFavoriteParams extends Equatable {
  final String listingId;

  const ToggleFavoriteParams({required this.listingId});

  @override
  List<Object?> get props => [listingId];
}
