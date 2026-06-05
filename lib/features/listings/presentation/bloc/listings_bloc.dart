// lib/features/listings/presentation/bloc/listings_bloc.dart
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../domain/entities/listing.dart';
import '../../domain/entities/listing_filter.dart';
import '../../domain/usecases/get_listings.dart';
import '../../domain/usecases/toggle_favorite.dart';

part 'listings_event.dart';
part 'listings_state.dart';

class ListingsBloc extends Bloc<ListingsEvent, ListingsState> {
  final GetListings getListings;
  final ToggleFavorite toggleFavoriteUseCase;

  ListingsBloc({
    required this.getListings,
    required this.toggleFavoriteUseCase,
  }) : super(ListingsInitial()) {
    on<LoadListings>(_onLoadListings);
    on<RefreshListings>(_onRefreshListings);
    on<FilterChanged>(_onFilterChanged);
    on<ToggleFavoriteEvent>(_onToggleFavorite);
    on<LoadMoreListings>(_onLoadMore);
  }

  Future<void> _onLoadListings(
    LoadListings event,
    Emitter<ListingsState> emit,
  ) async {
    emit(ListingsLoading());

    final result = await getListings(GetListingsParams(filter: event.filter));

    result.fold(
      (failure) => emit(ListingsError(failure.message)),
      (listings) => emit(ListingsLoaded(
        listings: listings,
        activeFilter: event.filter,
      )),
    );
  }

  Future<void> _onRefreshListings(
    RefreshListings event,
    Emitter<ListingsState> emit,
  ) async {
    final currentFilter = state is ListingsLoaded
        ? (state as ListingsLoaded).activeFilter
        : const ListingFilter();

    final result =
        await getListings(GetListingsParams(filter: currentFilter));

    result.fold(
      (failure) => emit(ListingsError(failure.message)),
      (listings) => emit(ListingsLoaded(
        listings: listings,
        activeFilter: currentFilter,
      )),
    );
  }

  Future<void> _onFilterChanged(
    FilterChanged event,
    Emitter<ListingsState> emit,
  ) async {
    emit(ListingsLoading());

    final result =
        await getListings(GetListingsParams(filter: event.filter));

    result.fold(
      (failure) => emit(ListingsError(failure.message)),
      (listings) => emit(ListingsLoaded(
        listings: listings,
        activeFilter: event.filter,
      )),
    );
  }

  Future<void> _onToggleFavorite(
    ToggleFavoriteEvent event,
    Emitter<ListingsState> emit,
  ) async {
    if (state is! ListingsLoaded) return;

    final currentState = state as ListingsLoaded;

    final result = await toggleFavoriteUseCase(
      ToggleFavoriteParams(listingId: event.listingId),
    );

    result.fold(
      (_) {}, // silently fail
      (isFavorite) {
        final updatedListings = currentState.listings.map((listing) {
          if (listing.id == event.listingId) {
            return listing.copyWith(isFavorite: isFavorite);
          }
          return listing;
        }).toList();

        emit(currentState.copyWith(listings: updatedListings));
      },
    );
  }

  Future<void> _onLoadMore(
    LoadMoreListings event,
    Emitter<ListingsState> emit,
  ) async {
    if (state is! ListingsLoaded) return;
    final current = state as ListingsLoaded;
    if (current.hasReachedMax || current.isLoadingMore) return;

    emit(current.copyWith(isLoadingMore: true));

    final nextFilter = current.activeFilter.copyWith(
      page: current.activeFilter.page + 1,
    );

    final result = await getListings(GetListingsParams(filter: nextFilter));

    result.fold(
      (failure) => emit(current.copyWith(isLoadingMore: false)),
      (newListings) {
        if (newListings.isEmpty) {
          emit(current.copyWith(hasReachedMax: true, isLoadingMore: false));
        } else {
          emit(current.copyWith(
            listings: [...current.listings, ...newListings],
            activeFilter: nextFilter,
            isLoadingMore: false,
          ));
        }
      },
    );
  }
}
