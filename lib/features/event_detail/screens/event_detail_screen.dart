import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/event_card.dart';

/// Event Detail screen — shows full event information
/// with a sticky bottom bar for booking.
class EventDetailScreen extends StatelessWidget {
  const EventDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final event = ModalRoute.of(context)?.settings.arguments as EventData?;

    // Fallback data if no arguments passed
    final title =
        event?.title ?? 'Casa Bacardi on Tour | Lucknow\nft. Aditya Rikhari';
    final imageUrl = event?.imageUrl ?? 'assets/images/Group 25.png';
    final date = event?.date ?? 'Sun, 21 Sept, 5:00 PM';
    final venue = event?.venue ?? 'Phoenix Palassio';
    final location = event?.location ?? 'Lucknow';
    final price = event?.price ?? '699';

    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: Column(
        children: [
          // Scrollable content
          Expanded(
            child: CustomScrollView(
              slivers: [
                // Custom app bar with image
                _EventAppBar(imageUrl: imageUrl),
                // Event info
                SliverToBoxAdapter(
                  child: _EventInfo(
                    title: title,
                    date: date,
                    venue: venue,
                    location: location,
                  ),
                ),
              ],
            ),
          ),
          // Sticky bottom bar
          _StickyBottomBar(price: price),
        ],
      ),
    );
  }
}

// ---------- Custom SliverAppBar with Event Image ----------
class _EventAppBar extends StatelessWidget {
  const _EventAppBar({required this.imageUrl});

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    // Use ~60% of screen height for the poster, matching the Figma design
    final screenHeight = MediaQuery.sizeOf(context).height;
    final imageHeight = screenHeight * 0.58;

    return SliverAppBar(
      expandedHeight: imageHeight,
      pinned: true,
      leading: _AppBarButton(
        icon: Icons.arrow_back,
        onTap: () => Navigator.of(context).pop(),
      ),
      actions: [
        _AppBarButton(icon: Icons.favorite_border_rounded, onTap: () {}),
        const SizedBox(width: 4),
        _AppBarButton(icon: Icons.ios_share_rounded, onTap: () {}),
        const SizedBox(width: 8),
      ],
      backgroundColor: AppColors.scaffoldBg,
      flexibleSpace: FlexibleSpaceBar(
        background: Padding(
          padding: const EdgeInsets.only(
            top: kToolbarHeight + 60,
            left: AppConstants.screenPaddingH,
            right: AppConstants.screenPaddingH,
            bottom: 16,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppConstants.radiusXL),
            child: imageUrl.startsWith('assets/')
                ? Image.asset(
                    imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: AppColors.primaryLight.withValues(alpha: 0.3),
                      child: const Icon(
                        Icons.event,
                        size: 64,
                        color: AppColors.primary,
                      ),
                    ),
                  )
                : CachedNetworkImage(
                    imageUrl: imageUrl,
                    fit: BoxFit.cover,
                    errorWidget: (context, url, error) => Container(
                      color: AppColors.primaryLight.withValues(alpha: 0.3),
                      child: const Icon(
                        Icons.event,
                        size: 64,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}

class _AppBarButton extends StatelessWidget {
  const _AppBarButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Icon(icon, color: AppColors.textPrimary, size: 24),
      ),
    );
  }
}

// ---------- Event Info Section ----------
class _EventInfo extends StatelessWidget {
  const _EventInfo({
    required this.title,
    required this.date,
    required this.venue,
    required this.location,
  });

  final String title;
  final String date;
  final String venue;
  final String location;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.screenPaddingH,
        vertical: AppConstants.spacingLG,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(title, style: AppTextStyles.headline2),
          const SizedBox(height: 20),
          // Divider
          Divider(color: AppColors.border.withValues(alpha: 0.5), thickness: 1),
          const SizedBox(height: 16),
          // Date & Time row
          _InfoRow(
            icon: Icons.calendar_today_outlined,
            label: 'Date and Time',
            value: date,
          ),
          const SizedBox(height: 20),
          // Location row
          _InfoRow(
            icon: Icons.location_on_outlined,
            label: 'Location',
            value: '$venue,\n$location',
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Icon container
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.surfaceBg,
            borderRadius: BorderRadius.circular(AppConstants.radiusMD),
          ),
          child: Icon(icon, color: AppColors.textSecondary, size: 20),
        ),
        const SizedBox(width: 14),
        // Label + Value
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.textHint,
                ),
              ),
              const SizedBox(height: 2),
              Text(value, style: AppTextStyles.titleMedium),
            ],
          ),
        ),
        // Arrow icon
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Icon(Icons.arrow_outward, color: AppColors.primary, size: 18),
        ),
      ],
    );
  }
}

// ---------- Sticky Bottom Bar ----------
class _StickyBottomBar extends StatelessWidget {
  const _StickyBottomBar({required this.price});

  final String price;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: AppConstants.screenPaddingH,
        right: AppConstants.screenPaddingH,
        top: 16,
        bottom: MediaQuery.paddingOf(context).bottom + 16,
      ),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Price
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Base Price',
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.textHint,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '₹ $price',
                style: AppTextStyles.priceText.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          // Book Now button
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
            ),
            child: const Text('Book Now'),
          ),
        ],
      ),
    );
  }
}
