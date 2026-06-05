// lib/features/listings/presentation/widgets/filter_bar.dart
import 'package:flutter/material.dart';
import '../../domain/entities/listing.dart';
import '../../domain/entities/listing_filter.dart';
import '../../../../core/theme/app_theme.dart';

class FilterBar extends StatelessWidget {
  final ListingFilter activeFilter;
  final ValueChanged<ListingFilter> onFilterChanged;

  const FilterBar({
    super.key,
    required this.activeFilter,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _FilterChip(
            label: 'All',
            isSelected: activeFilter.listingType == null,
            onTap: () => onFilterChanged(
              activeFilter.copyWith(clearListingType: true),
            ),
          ),
          const SizedBox(width: 8),
          _FilterChip(
            label: 'For Rent',
            isSelected: activeFilter.listingType == ListingType.rent,
            onTap: () => onFilterChanged(
              activeFilter.copyWith(listingType: ListingType.rent),
            ),
          ),
          const SizedBox(width: 8),
          _FilterChip(
            label: 'For Sale',
            isSelected: activeFilter.listingType == ListingType.sale,
            onTap: () => onFilterChanged(
              activeFilter.copyWith(listingType: ListingType.sale),
            ),
          ),
          const SizedBox(width: 8),
          _FilterChip(
            label: 'Apartment',
            isSelected: activeFilter.propertyType == PropertyType.apartment,
            onTap: () => onFilterChanged(
              activeFilter.copyWith(propertyType: PropertyType.apartment),
            ),
          ),
          const SizedBox(width: 8),
          _FilterChip(
            label: 'Villa',
            isSelected: activeFilter.propertyType == PropertyType.villa,
            onTap: () => onFilterChanged(
              activeFilter.copyWith(propertyType: PropertyType.villa),
            ),
          ),
          const SizedBox(width: 8),
          _FilterChip(
            label: 'House',
            isSelected: activeFilter.propertyType == PropertyType.house,
            onTap: () => onFilterChanged(
              activeFilter.copyWith(propertyType: PropertyType.house),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.divider,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.textSecondary,
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            fontFamily: 'Poppins',
          ),
        ),
      ),
    );
  }
}
