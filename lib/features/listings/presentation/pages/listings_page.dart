import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/listing_card.dart';
import '../../../../injection/injection.dart';
import '../../domain/entities/listing_filter.dart';
import '../bloc/listings_bloc.dart';
import '../widgets/filter_bar.dart';

class ListingsPage extends StatelessWidget {
  const ListingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ListingsBloc>()..add(const LoadListings()),
      child: const _ListingsView(),
    );
  }
}

class _ListingsView extends StatefulWidget {
  const _ListingsView();

  @override
  State<_ListingsView> createState() => _ListingsViewState();
}

class _ListingsViewState extends State<_ListingsView> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<ListingsBloc>().add(const LoadMoreListings());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            const SizedBox(height: 16),
            BlocBuilder<ListingsBloc, ListingsState>(
              buildWhen: (prev, curr) =>
                  curr is ListingsLoaded || curr is ListingsLoading,
              builder: (context, state) {
                if (state is ListingsLoaded) {
                  return FilterBar(
                    activeFilter: state.activeFilter,
                    onFilterChanged: (filter) {
                      context.read<ListingsBloc>().add(FilterChanged(filter));
                    },
                  );
                }
                return const SizedBox.shrink();
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: BlocBuilder<ListingsBloc, ListingsState>(
                builder: (context, state) {
                  if (state is ListingsLoading) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primary,
                      ),
                    );
                  }

                  if (state is ListingsError) {
                    return _buildError(context, state.message);
                  }

                  if (state is ListingsLoaded) {
                    if (state.listings.isEmpty) {
                      return _buildEmpty();
                    }

                    return RefreshIndicator(
                      color: AppColors.primary,
                      onRefresh: () async {
                        context
                            .read<ListingsBloc>()
                            .add(const RefreshListings());
                      },
                      child: ListView.builder(
                        controller: _scrollController,
                        padding: EdgeInsets.fromLTRB(
                          16,
                          0,
                          16,
                          MediaQuery.of(context).padding.bottom + 16,
                        ),
                        itemCount: state.listings.length +
                            (state.isLoadingMore ? 1 : 0),
                        itemBuilder: (context, index) {
                          if (index == state.listings.length) {
                            return const Padding(
                              padding: EdgeInsets.all(16),
                              child: Center(
                                child: CircularProgressIndicator(
                                    color: AppColors.primary),
                              ),
                            );
                          }

                          final listing = state.listings[index];
                          return ListingCard(
                            listing: listing,
                            onTap: () => _navigateToDetail(context, listing.id),
                            onFavorite: () {
                              context.read<ListingsBloc>().add(
                                    ToggleFavoriteEvent(listing.id),
                                  );
                            },
                          );
                        },
                      ),
                    );
                  }

                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Havenly',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          fontSize: 28,
                          color: AppColors.primary,
                        ),
                  ),
                  Text(
                    'Find your perfect home',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.tune_rounded),
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: AppColors.divider),
                  ),
                ),
                onPressed: () => _showFilterSheet(context),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildError(BuildContext context, String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off_rounded,
                size: 64, color: AppColors.textSecondary),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {
                context.read<ListingsBloc>().add(const LoadListings());
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmpty() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.home_outlined, size: 64, color: AppColors.textSecondary),
          SizedBox(height: 16),
          Text(
            'No listings found',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontFamily: 'Poppins',
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToDetail(BuildContext context, String id) {
    Navigator.pushNamed(context, '/listing/$id');
  }

  void _showFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _FilterSheet(
        activeFilter: context.read<ListingsBloc>().state is ListingsLoaded
            ? (context.read<ListingsBloc>().state as ListingsLoaded)
                .activeFilter
            : const ListingFilter(),
        onApply: (filter) {
          context.read<ListingsBloc>().add(FilterChanged(filter));
          Navigator.pop(context);
        },
      ),
    );
  }
}

// ── Simple filter bottom sheet ───────────────────────────────────────────────
class _FilterSheet extends StatefulWidget {
  final ListingFilter activeFilter;
  final ValueChanged<ListingFilter> onApply;

  const _FilterSheet({required this.activeFilter, required this.onApply});

  @override
  State<_FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<_FilterSheet> {
  late ListingFilter _filter;

  @override
  void initState() {
    super.initState();
    _filter = widget.activeFilter;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Filters', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: 24),
          Text('Min Bedrooms', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          Row(
            children: [1, 2, 3, 4].map((n) {
              final selected = _filter.minBedrooms == n;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text('$n+'),
                  selected: selected,
                  onSelected: (v) => setState(() {
                    _filter = _filter.copyWith(minBedrooms: n);
                  }),
                  selectedColor: AppColors.primary,
                  labelStyle: TextStyle(
                    color: selected ? Colors.white : AppColors.textPrimary,
                    fontFamily: 'Poppins',
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => widget.onApply(_filter),
              child: const Text('Apply Filters'),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () => widget.onApply(const ListingFilter()),
              child: const Text('Clear All',
                  style: TextStyle(color: AppColors.textSecondary)),
            ),
          ),
        ],
      ),
    );
  }
}
