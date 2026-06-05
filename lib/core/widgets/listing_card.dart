// lib/core/widgets/listing_card.dart
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../features/listings/domain/entities/listing.dart';
import '../theme/app_theme.dart';

class ListingCard extends StatelessWidget {
  final Listing listing;
  final VoidCallback? onTap;
  final VoidCallback? onFavorite;

  const ListingCard({
    super.key,
    required this.listing,
    this.onTap,
    this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.cardShadow,
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            _buildImage(context),
            // Info
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTypeAndPrice(theme),
                  const SizedBox(height: 6),
                  Text(
                    listing.title,
                    style: theme.textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined,
                          size: 14, color: AppColors.textSecondary),
                      const SizedBox(width: 2),
                      Expanded(
                        child: Text(
                          '${listing.address}, ${listing.city}',
                          style: theme.textTheme.bodyMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildFeatures(theme),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      child: Stack(
        children: [
          SizedBox(
            height: 200,
            width: double.infinity,
            child: listing.imageUrls.isNotEmpty
                ? CachedNetworkImage(
                    imageUrl: listing.imageUrls.first,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(
                      color: AppColors.shimmer,
                      child: const Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                    errorWidget: (_, __, ___) => Container(
                      color: AppColors.shimmer,
                      child: const Icon(Icons.home_outlined,
                          size: 48, color: AppColors.textSecondary),
                    ),
                  )
                : Container(
                    color: AppColors.shimmer,
                    child: const Icon(Icons.home_outlined,
                        size: 48, color: AppColors.textSecondary),
                  ),
          ),
          // Favorite button
          Positioned(
            top: 12,
            right: 12,
            child: GestureDetector(
              onTap: onFavorite,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: listing.isFavorite
                      ? AppColors.accent.withOpacity(0.15)
                      : Colors.white.withOpacity(0.9),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  listing.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: listing.isFavorite ? AppColors.accent : AppColors.textSecondary,
                  size: 20,
                ),
              ),
            ),
          ),
          // Featured badge
          if (listing.isFeatured)
            Positioned(
              top: 12,
              left: 12,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Featured',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTypeAndPrice(ThemeData theme) {
    final isRent = listing.listingType == ListingType.rent;
    final formatted = NumberFormat('#,###').format(listing.price);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: (isRent ? AppColors.rentTag : AppColors.saleTag)
                .withOpacity(0.12),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            isRent ? 'For Rent' : 'For Sale',
            style: TextStyle(
              color: isRent ? AppColors.rentTag : AppColors.saleTag,
              fontSize: 11,
              fontWeight: FontWeight.w600,
              fontFamily: 'Poppins',
            ),
          ),
        ),
        RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: 'ETB $formatted',
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  fontFamily: 'Poppins',
                ),
              ),
              if (isRent)
                const TextSpan(
                  text: '/mo',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                    fontFamily: 'Poppins',
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFeatures(ThemeData theme) {
    return Row(
      children: [
        _featureChip(Icons.bed_outlined, '${listing.bedrooms} bed'),
        const SizedBox(width: 12),
        _featureChip(Icons.bathtub_outlined, '${listing.bathrooms} bath'),
        const SizedBox(width: 12),
        _featureChip(
            Icons.straighten_outlined,
            '${listing.squareFeet.toStringAsFixed(0)} sqft'),
      ],
    );
  }

  Widget _featureChip(IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppColors.textSecondary),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 12,
            fontFamily: 'Poppins',
          ),
        ),
      ],
    );
  }
}
