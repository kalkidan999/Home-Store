// lib/features/listings/presentation/bloc/listings_state.dart
part of 'listings_bloc.dart';

abstract class ListingsState extends Equatable {
  const ListingsState();

  @override
  List<Object?> get props => [];
}

class ListingsInitial extends ListingsState {}

class ListingsLoading extends ListingsState {}

class ListingsLoaded extends ListingsState {
  final List<Listing> listings;
  final List<Listing> featured;
  final ListingFilter activeFilter;
  final bool hasReachedMax;
  final bool isLoadingMore;

  const ListingsLoaded({
    required this.listings,
    this.featured = const [],
    required this.activeFilter,
    this.hasReachedMax = false,
    this.isLoadingMore = false,
  });

  ListingsLoaded copyWith({
    List<Listing>? listings,
    List<Listing>? featured,
    ListingFilter? activeFilter,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) {
    return ListingsLoaded(
      listings: listings ?? this.listings,
      featured: featured ?? this.featured,
      activeFilter: activeFilter ?? this.activeFilter,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [
        listings,
        featured,
        activeFilter,
        hasReachedMax,
        isLoadingMore,
      ];
}

class ListingsError extends ListingsState {
  final String message;
  const ListingsError(this.message);

  @override
  List<Object?> get props => [message];
}
