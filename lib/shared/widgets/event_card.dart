import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Data model for an event (used across screens).
class EventData {
  const EventData({
    required this.id,
    required this.title,
    required this.venue,
    required this.location,
    required this.date,
    required this.price,
    required this.imageUrl,
  });

  final String id;
  final String title;
  final String venue;
  final String location;
  final String date;
  final String price;
  final String imageUrl;
}

/// Reusable event card for the "All Events" list.
/// Displays event image, date badge, title, venue, price, and "Book Now" button.
class EventCard extends StatelessWidget {
  const EventCard({super.key, required this.event, this.onTap, this.onBookNow});

  final EventData event;
  final VoidCallback? onTap;
  final VoidCallback? onBookNow;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.cardBg,
              borderRadius: BorderRadius.circular(AppConstants.radiusLG),
              border: Border.all(
                color: AppColors.border.withValues(alpha: 0.5),
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: Row(
              children: [
                // Event image
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(AppConstants.radiusLG),
                    bottomLeft: Radius.circular(AppConstants.radiusLG),
                  ),
                  child: SizedBox(
                    width: 110,
                    height: 120,
                    child: event.imageUrl.startsWith('assets/')
                        ? Image.asset(
                            event.imageUrl,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                Container(
                                  color: AppColors.primaryLight.withValues(
                                    alpha: 0.2,
                                  ),
                                  child: const Icon(
                                    Icons.event,
                                    color: AppColors.primary,
                                  ),
                                ),
                          )
                        : CachedNetworkImage(
                            imageUrl: event.imageUrl,
                            fit: BoxFit.cover,
                            errorWidget: (context, url, error) => Container(
                              color: AppColors.primaryLight.withValues(
                                alpha: 0.2,
                              ),
                              child: const Icon(
                                Icons.event,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                  ),
                ),
                // Event details
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Date
                        Text(
                          event.date,
                          style: AppTextStyles.labelSmall.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        // Title
                        Text(
                          event.title,
                          style: AppTextStyles.titleMedium,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        // Venue & Location
                        Text(
                          '${event.venue}, ${event.location}',
                          style: AppTextStyles.bodySmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 6),
                        // Price + Book Now
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '₹ ${event.price} Onwards',
                              style: AppTextStyles.bodySmall.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            GestureDetector(
                              onTap: onBookNow,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.bannerGreenLight,
                                  borderRadius: BorderRadius.circular(
                                    AppConstants.radiusRound,
                                  ),
                                  border: Border.all(
                                    color: AppColors.primary.withValues(
                                      alpha: 0.3,
                                    ),
                                  ),
                                ),
                                child: Text(
                                  'Book Now',
                                  style: AppTextStyles.labelSmall.copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Like icon — top-right of the entire card
          Positioned(
            top: 8,
            right: 8,
            child: GestureDetector(
              onTap: () {},
              child: const Icon(
                Icons.favorite_border_rounded,
                size: 20,
                color: AppColors.textHint,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
