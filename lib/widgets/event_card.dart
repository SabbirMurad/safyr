import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../models/event_item.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

/// A large image card showing an event's date, title, tags and host.
class EventCard extends StatelessWidget {
  final EventItem event;
  final Object heroTag;
  final VoidCallback? onTap;

  const EventCard({
    super.key,
    required this.event,
    required this.heroTag,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: SizedBox(
          height: 210,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Hero(
                tag: heroTag,
                child: Image.asset(event.image, fit: BoxFit.cover),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.0),
                      Colors.black.withValues(alpha: 0.65),
                    ],
                    stops: const [0.4, 1.0],
                  ),
                ),
              ),
              Positioned(
                top: 14,
                left: 14,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _InfoPill(
                      icon: 'assets/icons/calendar-circle.svg',
                      label: event.date,
                    ),
                    const SizedBox(height: 8),
                    _InfoPill(
                      icon: 'assets/icons/start-date.svg',
                      label: event.time,
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 14,
                right: 14,
                child: _FavoriteButton(count: event.favoriteCount),
              ),
              Positioned(
                left: 16,
                right: 16,
                bottom: 14,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(event.title, style: AppTextStyles.cardTitle),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              for (var i = 0; i < event.tags.length; i++)
                                Padding(
                                  padding: EdgeInsets.only(
                                    right: i == event.tags.length - 1 ? 0 : 6,
                                  ),
                                  child: _TagChip(
                                    label: event.tags[i],
                                    color: i.isEven
                                        ? AppColors.chipGreen
                                        : AppColors.chipBlue,
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    _HostAvatar(image: event.hostAvatar),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  final String icon;
  final String label;

  const _InfoPill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(icon, width: 14, height: 14),
          const SizedBox(width: 6),
          Text(label, style: AppTextStyles.cardMeta),
        ],
      ),
    );
  }
}

class _FavoriteButton extends StatelessWidget {
  final int count;

  const _FavoriteButton({required this.count});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 40,
      height: 40,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.white.withValues(alpha: 0.9),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.favorite_border,
              size: 18,
              color: AppColors.navy,
            ),
          ),
          if (count > 0)
            Positioned(
              top: -2,
              right: -2,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                decoration: BoxDecoration(
                  color: AppColors.badgeRed,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.white, width: 1.5),
                ),
                child: Text(
                  '$count',
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  final String label;
  final Color color;

  const _TagChip({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.white,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _HostAvatar extends StatelessWidget {
  final String image;

  const _HostAvatar({required this.image});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.primaryBlue,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.white, width: 2),
      ),
      child: SvgPicture.asset(
        image,
        colorFilter: const ColorFilter.mode(AppColors.white, BlendMode.srcIn),
      ),
    );
  }
}
