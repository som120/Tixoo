import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/category_card.dart';
import '../../../shared/widgets/search_bar_widget.dart';

/// Discover/Base screen — the exploration tab.
class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Location header
            const _LocationHeader(),
            // Search bar
            const Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppConstants.screenPaddingH,
                vertical: AppConstants.spacingSM,
              ),
              child: SearchBarWidget(),
            ),
            // Assured cashback banner
            const _CashbackBanner(),
            const SizedBox(height: AppConstants.spacingMD),
            // Category grid: Events + Sports
            const _CategoryGrid(),
            const SizedBox(height: AppConstants.spacingMD),
            // Club Events wide banner
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.screenPaddingH,
              ),
              child: CategoryCard(
                title: 'Club Events',
                subtitle: 'Browse all Club events',
                imageUrl: 'assets/images/Rectangle 12.png',
                height: 140,
              ),
            ),
            // Spacer
            const SizedBox(height: AppConstants.spacingHuge * 2),
            // Footer "Live Everyday" banner
            const _FooterBanner(),
            const SizedBox(height: AppConstants.spacingHuge),
          ],
        ),
      ),
    );
  }
}

// ---------- Location Header ----------
class _LocationHeader extends StatelessWidget {
  const _LocationHeader();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppConstants.screenPaddingH,
        AppConstants.spacingLG,
        AppConstants.screenPaddingH,
        AppConstants.spacingSM,
      ),
      child: Row(
        children: [
          Icon(
            Icons.location_on_outlined,
            size: 20,
            color: AppColors.textPrimary,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Haldwani', style: AppTextStyles.titleMedium),
                Text('Uttarakhand, India', style: AppTextStyles.labelSmall),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(AppConstants.radiusRound),
            ),
            child: Text(
              'Get Plus',
              style: AppTextStyles.buttonText.copyWith(fontSize: 12),
            ),
          ),
          const SizedBox(width: 10),
          const CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.surfaceBg,
            child: Icon(Icons.person, color: AppColors.textHint, size: 20),
          ),
        ],
      ),
    );
  }
}

// ---------- Cashback Banner ----------
class _CashbackBanner extends StatelessWidget {
  const _CashbackBanner();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.screenPaddingH,
        vertical: AppConstants.spacingSM,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.bannerGreenLight, Color(0xFFB9F6CA)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(AppConstants.radiusLG),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Assured badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.assuredGreen,
                borderRadius: BorderRadius.circular(AppConstants.radiusRound),
              ),
              child: Text(
                'Assured',
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.textWhite,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '10% cashback',
              style: AppTextStyles.headline2.copyWith(fontSize: 22),
            ),
            const SizedBox(height: 4),
            Text(
              'On every purchase\nwith Tixoo+',
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            // Arrow icon
            Align(
              alignment: Alignment.topRight,
              child: Icon(
                Icons.arrow_outward,
                color: AppColors.textPrimary.withValues(alpha: 0.6),
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------- Category Grid ----------
class _CategoryGrid extends StatelessWidget {
  const _CategoryGrid();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.screenPaddingH,
      ),
      child: Row(
        spacing: 12,
        children: [
          Expanded(
            child: CategoryCard(
              title: 'Events',
              subtitle: 'Browse all events',
              imageUrl: 'assets/images/Rectangle 10.png',
              height: 140,
            ),
          ),
          Expanded(
            child: CategoryCard(
              title: 'Sports',
              subtitle: 'Browse all Sports events',
              imageUrl: 'assets/images/Rectangle 11.png',
              height: 140,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------- Footer "Live Everyday" Banner ----------
class _FooterBanner extends StatelessWidget {
  const _FooterBanner();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.screenPaddingH,
      ),
      child: Container(
        width: double.infinity,
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppConstants.radiusLG),
          gradient: const LinearGradient(
            colors: [Color(0xFF1B5E20), Color(0xFF2E7D32)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Background image
            Transform.scale(
              scale: 1.15,
              child: Image.asset(
                'assets/images/Rectangle 13.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                    const SizedBox.shrink(),
              ),
            ),
            // Text content
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    'Live Everyday !',
                    style: AppTextStyles.headline2.copyWith(
                      color: AppColors.textWhite,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        'Created with ',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textWhite.withValues(alpha: 0.8),
                        ),
                      ),
                      const Icon(
                        Icons.favorite,
                        color: AppColors.primaryLight,
                        size: 14,
                      ),
                      Text(
                        ' in Lucknow, India',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textWhite.withValues(alpha: 0.8),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
