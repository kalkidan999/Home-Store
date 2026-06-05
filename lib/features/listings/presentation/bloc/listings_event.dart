// lib/features/listings/presentation/bloc/listings_event.dart
part of 'listings_bloc.dart';

abstract class ListingsEvent extends Equatable {
  const ListingsEvent();

  @override
  List<Object?> get props => [];
}

class LoadListings extends ListingsEvent {
  final ListingFilter filter;
  const LoadListings({this.filter = const ListingFilter()});

  @override
  List<Object?> get props => [filter];
}

class RefreshListings extends ListingsEvent {
  const RefreshListings();
}

class FilterChanged extends ListingsEvent {
  final ListingFilter filter;
  const FilterChanged(this.filter);

  @override
  List<Object?> get props => [filter];
}

class ToggleFavoriteEvent extends ListingsEvent {
  final String listingId;
  const ToggleFavoriteEvent(this.listingId);

  @override
  List<Object?> get props => [listingId];
}

class LoadMoreListings extends ListingsEvent {
  const LoadMoreListings();
}
