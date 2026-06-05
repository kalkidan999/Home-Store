import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:home_listing_app/features/listings/domain/entities/listing_filter.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../features/listings/domain/entities/listing.dart';
import '../../../../injection/injection.dart';
import '../../../listings/presentation/bloc/listings_bloc.dart';

class ListingDetailPage extends StatelessWidget {
  final String listingId;

  const ListingDetailPage({super.key, required this.listingId});

  @override
  Widget build(BuildContext context) {
    // We share the same BLoC from listings page
    // In a real app use GetListingById usecase with its own BLoC
    return BlocProvider(
      create: (_) =>
          sl<ListingsBloc>()..add(LoadListings(filter: const ListingFilter())),
      child: _DetailView(listingId: listingId),
    );
  }
}

class _DetailView extends StatelessWidget {
  final String listingId;

  const _DetailView({required this.listingId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ListingsBloc, ListingsState>(
      builder: (context, state) {
        if (state is ListingsLoading) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
          );
        }

        if (state is ListingsLoaded) {
          final listing = state.listings.firstWhere(
            (l) => l.id == listingId,
            orElse: () => state.listings.first,
          );
          return _DetailContent(listing: listing);
        }

        return const Scaffold(body: Center(child: Text('Not found')));
      },
    );
  }
}

class _DetailContent extends StatefulWidget {
  final Listing listing;
  const _DetailContent({required this.listing});

  @override
  State<_DetailContent> createState() => _DetailContentState();
}

class _DetailContentState extends State<_DetailContent> {
  int _currentImage = 0;

  @override
  Widget build(BuildContext context) {
    final listing = widget.listing;
    final isRent = listing.listingType == ListingType.rent;
    final formatted = NumberFormat('#,###').format(listing.price);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // Image gallery SliverAppBar
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            backgroundColor: AppColors.surface,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: CircleAvatar(
                backgroundColor: Colors.white.withOpacity(0.9),
                child: IconButton(
                  icon: const Icon(Icons.arrow_back,
                      color: AppColors.textPrimary),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  PageView.builder(
                    itemCount: listing.imageUrls.length,
                    onPageChanged: (i) => setState(() => _currentImage = i),
                    itemBuilder: (_, i) => CachedNetworkImage(
                      imageUrl: listing.imageUrls[i],
                      fit: BoxFit.cover,
                    ),
                  ),
                  // Page indicator
                  if (listing.imageUrls.length > 1)
                    Positioned(
                      bottom: 16,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(
                          listing.imageUrls.length,
                          (i) => AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            margin: const EdgeInsets.symmetric(horizontal: 3),
                            width: i == _currentImage ? 20 : 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: i == _currentImage
                                  ? Colors.white
                                  : Colors.white54,
                              borderRadius: BorderRadius.circular(3),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Type + Price
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color:
                              (isRent ? AppColors.rentTag : AppColors.saleTag)
                                  .withOpacity(0.12),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          isRent ? 'For Rent' : 'For Sale',
                          style: TextStyle(
                            color:
                                isRent ? AppColors.rentTag : AppColors.saleTag,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                      Text(
                        'ETB $formatted${isRent ? '/mo' : ''}',
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(listing.title,
                      style: Theme.of(context).textTheme.headlineMedium),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined,
                          size: 16, color: AppColors.textSecondary),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          '${listing.address}, ${listing.city}',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Feature stats
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _StatItem(
                            icon: Icons.bed_outlined,
                            value: '${listing.bedrooms}',
                            label: 'Beds'),
                        _dividerV(),
                        _StatItem(
                            icon: Icons.bathtub_outlined,
                            value: '${listing.bathrooms}',
                            label: 'Baths'),
                        _dividerV(),
                        _StatItem(
                            icon: Icons.straighten_outlined,
                            value: '${listing.squareFeet.toInt()}',
                            label: 'Sq Ft'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Description
                  Text('About this property',
                      style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 10),
                  Text(listing.description,
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge
                          ?.copyWith(height: 1.6)),
                  const SizedBox(height: 24),

                  // Agent
                  Text('Contact Agent',
                      style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  _AgentCard(listing: listing),

                  SizedBox(height: MediaQuery.of(context).padding.bottom + 100),
                ],
              ),
            ),
          ),
        ],
      ),

      // CTA
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            12,
            20,
            MediaQuery.of(context).padding.bottom + 16,
          ),
          child: Row(
            children: [
              // Favorite
              BlocBuilder<ListingsBloc, ListingsState>(
                builder: (context, state) {
                  final isFav = state is ListingsLoaded &&
                      state.listings
                          .any((l) => l.id == listing.id && l.isFavorite);
                  return GestureDetector(
                    onTap: () {
                      context
                          .read<ListingsBloc>()
                          .add(ToggleFavoriteEvent(listing.id));
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isFav
                            ? AppColors.accent.withOpacity(0.1)
                            : AppColors.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isFav ? AppColors.accent : AppColors.divider,
                        ),
                      ),
                      child: Icon(
                        isFav ? Icons.favorite : Icons.favorite_border,
                        color:
                            isFav ? AppColors.accent : AppColors.textSecondary,
                      ),
                    ),
                  );
                },
              ),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  child: Text(isRent ? 'Request a Tour' : 'Make an Offer'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dividerV() => Container(
        width: 1,
        height: 40,
        color: AppColors.divider,
      );
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _StatItem(
      {required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primary, size: 22),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 18,
            fontFamily: 'Poppins',
            color: AppColors.textPrimary,
          ),
        ),
        Text(label, style: Theme.of(context).textTheme.labelSmall),
      ],
    );
  }
}

class _AgentCard extends StatelessWidget {
  final Listing listing;
  const _AgentCard({required this.listing});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundImage: CachedNetworkImageProvider(listing.agentAvatarUrl),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(listing.agentName,
                    style: Theme.of(context).textTheme.titleMedium),
                Text(listing.agentPhone,
                    style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.call_outlined, color: AppColors.primary),
            onPressed: () {},
          ),
          IconButton(
            icon:
                const Icon(Icons.chat_bubble_outline, color: AppColors.primary),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
