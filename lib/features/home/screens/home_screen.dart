import 'package:flutter/material.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

import '../../../shared/widgets/event_card.dart';
import '../../../shared/widgets/search_bar_widget.dart';
import '../../../shared/widgets/section_title.dart';

/// Home screen - main scrollable page with all sections.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          // Location Header
          SliverToBoxAdapter(child: _LocationHeader()),
          // Search bar
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: AppConstants.screenPaddingH,
                vertical: AppConstants.spacingSM,
              ),
              child: SearchBarWidget(),
            ),
          ),
          // Promo Banner
          SliverToBoxAdapter(child: _PromoBanner()),
          // Category Chips
          SliverToBoxAdapter(child: _CategoryChips()),
          // Trending this week
          SliverToBoxAdapter(child: _TrendingSection()),
          // Artists on Tixoo
          SliverToBoxAdapter(child: _ArtistsSection()),
          // All Events
          SliverToBoxAdapter(child: _AllEventsHeader()),
          // Event list
          _AllEventsList(),
          // Offers on Tixoo
          SliverToBoxAdapter(child: _OffersSection()),
          // Promoters on Tixoo
          SliverToBoxAdapter(child: _PromotersSection()),
          // Bottom padding
          const SliverToBoxAdapter(
            child: SizedBox(height: AppConstants.spacingHuge),
          ),
        ],
      ),
    );
  }
}

// ---------- Location Header ----------
class _LocationHeader extends StatelessWidget {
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
          // Location icon + text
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
          // Get Plus button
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
          // Profile avatar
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

// ---------- Promo Banner ----------
class _PromoBanner extends StatelessWidget {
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
            colors: [AppColors.bannerPinkLight, Color(0xFFFFE0E0)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(AppConstants.radiusLG),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'CENTRAL SQUAD',
              style: AppTextStyles.labelSmall.copyWith(
                letterSpacing: 1.2,
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            RichText(
              text: TextSpan(
                style: AppTextStyles.headline2.copyWith(
                  height: 1.2,
                  fontSize: 20,
                ),
                children: [
                  const TextSpan(text: 'YOUR NEW\nADDRESS '),
                  TextSpan(
                    text: 'FOR',
                    style: AppTextStyles.headline2.copyWith(
                      fontStyle: FontStyle.italic,
                      fontSize: 20,
                      color: AppColors.primary,
                    ),
                  ),
                  const TextSpan(text: '\nGROWTH'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------- Category Chips ----------
class _CategoryChips extends StatelessWidget {
  static const _categories = [
    {'icon': Icons.music_note, 'label': 'Music'},
    {'icon': Icons.mic, 'label': 'Stand-up'},
    {'icon': Icons.menu_book, 'label': 'Poetry'},
    {'icon': Icons.theater_comedy, 'label': 'Theatre'},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.screenPaddingH,
        vertical: AppConstants.spacingMD,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: BoxDecoration(
          color: AppColors.chipBgDark,
          borderRadius: BorderRadius.circular(AppConstants.radiusLG),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: _categories.map((cat) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              spacing: 6,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    cat['icon'] as IconData,
                    color: AppColors.textWhite,
                    size: 22,
                  ),
                ),
                Text(
                  cat['label'] as String,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.textWhite,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}

// ---------- Trending Section ----------
class _TrendingSection extends StatelessWidget {
  static const _trendingEvents = [
    {
      'title': 'Nelongso Bendung\nin Delhi 2025',
      'date': 'Sunday 2 August, 5:00PM onwards',
      'venue': 'Phoenix Palassio, Lucknow',
      'price': '₹ 1,999 Onwards',
      'image': 'assets/images/WhatsApp Image 2025-04-07 at 13.44.08.png',
    },
    {
      'title': 'Sunburn Arena\nDelhi Edition',
      'date': 'Saturday 8 August, 4:00PM onwards',
      'venue': 'JLN Stadium, New Delhi',
      'price': '₹ 2,499 Onwards',
      'image': 'assets/images/Rectangle 13.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppConstants.screenPaddingH,
            vertical: AppConstants.spacingMD,
          ),
          child: SectionTitle(title: 'Trending this week'),
        ),
        SizedBox(
          height: 500,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.screenPaddingH,
            ),
            itemCount: _trendingEvents.length,
            itemBuilder: (context, index) {
              final event = _trendingEvents[index];
              return _TrendingCard(
                title: event['title']!,
                date: event['date']!,
                venue: event['venue']!,
                price: event['price']!,
                imageUrl: event['image']!,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _TrendingCard extends StatelessWidget {
  const _TrendingCard({
    required this.title,
    required this.date,
    required this.venue,
    required this.price,
    required this.imageUrl,
  });

  final String title;
  final String date;
  final String venue;
  final String price;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 290,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image with padding inside card
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: SizedBox(
                height: 320,
                width: double.infinity,
                child: Image.asset(
                  imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: AppColors.primaryLight.withValues(alpha: 0.3),
                    child: const Icon(
                      Icons.event,
                      size: 48,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  date,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  title,
                  style: AppTextStyles.titleLarge.copyWith(fontSize: 15),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 14,
                      color: AppColors.textHint,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        venue,
                        style: AppTextStyles.bodySmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  price,
                  style: AppTextStyles.titleMedium.copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------- Artists Section ----------
class _ArtistsSection extends StatelessWidget {
  static const _artists = [
    {'name': 'Karan Aujla', 'image': 'assets/images/Rectangle 40.png'},
    {'name': 'Seedhe Maut', 'image': 'assets/images/Rectangle 41.png'},
    {'name': 'Arijit Singh', 'image': 'assets/images/Rectangle 42.png'},
    {'name': 'Diljit Dosanjh', 'image': 'assets/images/Rectangle 43.png'},
    {'name': 'Arpit Mor', 'image': 'assets/images/Rectangle 44.png'},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(
            horizontal: AppConstants.screenPaddingH,
            vertical: AppConstants.spacingMD,
          ),
          child: SectionTitle(title: 'Artists on Tixoo'),
        ),
        SizedBox(
          height: 130,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.screenPaddingH,
            ),
            itemCount: _artists.length,
            itemBuilder: (context, index) {
              final artist = _artists[index];
              return Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 8,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.asset(
                            artist['image']!,
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          top: -2,
                          right: -2,
                          child: Container(
                            padding: const EdgeInsets.all(3),
                            decoration: const BoxDecoration(
                              color: AppColors.cardBg,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.favorite,
                              color: AppColors.primary,
                              size: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 80,
                      child: Text(
                        artist['name']!,
                        style: AppTextStyles.labelSmall.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ---------- All Events Header with Filters ----------
class _AllEventsHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.screenPaddingH,
        vertical: AppConstants.spacingMD,
      ),
      child: Column(
        spacing: 12,
        children: [
          const SectionTitle(title: 'All Events'),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 8,
              children: [
                _FilterChip(
                  icon: Icons.tune,
                  label: 'Filters',
                  isActive: false,
                ),
                _FilterChip(label: 'Today', isActive: false),
                _FilterChip(label: 'Tomorrow', isActive: false),
                _FilterChip(
                  icon: Icons.near_me,
                  label: '0 km Far Away',
                  isActive: false,
                ),
                _FilterChip(label: 'Music', isActive: false),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({this.icon, required this.label, required this.isActive});

  final IconData? icon;
  final String label;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary : AppColors.cardBg,
        borderRadius: BorderRadius.circular(AppConstants.radiusRound),
        border: Border.all(
          color: isActive ? AppColors.primary : AppColors.border,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          if (icon != null)
            Icon(
              icon,
              size: 16,
              color: isActive ? AppColors.textWhite : AppColors.textPrimary,
            ),
          Text(
            label,
            style: AppTextStyles.bodySmall.copyWith(
              color: isActive ? AppColors.textWhite : AppColors.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------- All Events List (sliver) ----------
class _AllEventsList extends StatelessWidget {
  static const _events = [
    EventData(
      id: '1',
      title: 'Sartinder Sartaaj Live in Lucknow',
      venue: 'Ekana International Stadium',
      location: 'Lucknow',
      date: 'Sat, 25 July, 5:00PM',
      price: '1499',
      imageUrl: 'assets/images/Rectangle 59.png',
    ),
    EventData(
      id: '2',
      title: 'Sartinder Sartaaj Live in Lucknow',
      venue: 'Phoenix Palassio',
      location: 'Lucknow',
      date: 'Sat, 25 July, 5:00PM',
      price: '1499',
      imageUrl: 'assets/images/Rectangle 60.png',
    ),
    EventData(
      id: '3',
      title: 'Sartinder Sartaaj Live in Lucknow',
      venue: 'Ekana International Stadium',
      location: 'Lucknow',
      date: 'Sat, 25 July, 5:00PM',
      price: '1499',
      imageUrl: 'assets/images/Rectangle 62.png',
    ),
    EventData(
      id: '4',
      title: 'Sartinder Sartaaj Live in Lucknow',
      venue: 'Ekana International Stadium',
      location: 'Lucknow',
      date: 'Jul, 25 July, 5:00PM',
      price: '1499',
      imageUrl: 'assets/images/Rectangle 63.png',
    ),
    EventData(
      id: '5',
      title: 'Sartinder Sartaaj Live in Lucknow',
      venue: 'Ekana International Stadium',
      location: 'Lucknow',
      date: 'Sat, 25 July, 5:00PM',
      price: '1499',
      imageUrl: 'assets/images/Rectangle 59.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.screenPaddingH,
      ),
      sliver: SliverList.separated(
        itemCount: _events.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final event = _events[index];
          return EventCard(
            event: event,
            onTap: () {
              Navigator.of(
                context,
              ).pushNamed('/event-detail', arguments: event);
            },
          );
        },
      ),
    );
  }
}

// ---------- Offers Section ----------
class _OffersSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.screenPaddingH,
        vertical: AppConstants.spacingXL,
      ),
      child: Column(
        spacing: 12,
        children: [
          const SectionTitle(title: 'Offers On Tixoo'),
          Container(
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
              spacing: 4,
              children: [
                Text(
                  '10% Cashback',
                  style: AppTextStyles.headline2.copyWith(fontSize: 20),
                ),
                Text(
                  'on ICICI BANK DEBIT\nCARDS',
                  style: AppTextStyles.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------- Promoters Section ----------
class _PromotersSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.screenPaddingH,
        vertical: AppConstants.spacingSM,
      ),
      child: Column(
        spacing: 12,
        children: [
          const SectionTitle(title: 'Promoters On Tixoo'),
          // Promoter card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.cardBg,
              borderRadius: BorderRadius.circular(AppConstants.radiusLG),
              border: Border.all(
                color: AppColors.border.withValues(alpha: 0.5),
              ),
            ),
            child: Row(
              children: [
                // Logo
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppConstants.radiusMD),
                  child: Image.asset(
                    'assets/images/Group 33.jpg',
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 16),
                // Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Drix Entertainment',
                        style: AppTextStyles.titleLarge,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Drix entertainment media is an event company based in Lucknow.',
                        style: AppTextStyles.bodySmall,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(
                            Icons.star,
                            color: AppColors.starYellow,
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Text('4.9', style: AppTextStyles.titleMedium),
                          const SizedBox(width: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.bannerGreenLight,
                              borderRadius: BorderRadius.circular(
                                AppConstants.radiusRound,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              spacing: 4,
                              children: [
                                Text(
                                  'explore more',
                                  style: AppTextStyles.labelSmall.copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const Icon(
                                  Icons.arrow_forward,
                                  size: 12,
                                  color: AppColors.primary,
                                ),
                              ],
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
          // See All Promoters
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Center(
              child: Text(
                'See All Promoters',
                style: AppTextStyles.titleMedium.copyWith(
                  color: AppColors.primary,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
