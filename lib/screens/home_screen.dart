import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:safyr/widgets/custom_glass_wrapper.dart';

import '../models/event_item.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/event_card.dart';
import 'details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTab = 0;
  int _navIndex = 0;

  static const _tabs = ['All', 'Following', 'Favorites'];

  static const _events = [
    EventItem(
      title: 'Nahate',
      image: 'assets/image/banner_2.jpg',
      date: 'MON, APRIL 6',
      time: '10:00 AM - 14:00 PM',
      tags: ['Party', 'Dinner'],
      hostAvatar: 'assets/icons/profile.svg',
      favoriteCount: 3,
    ),
    EventItem(
      title: 'Tea Party',
      image: 'assets/image/banner_3.jpg',
      date: 'MONDAY, APRIL 6',
      time: '10:00 AM - 14:00 PM',
      tags: ['Lunch', 'Yacht Day'],
      hostAvatar: 'assets/icons/profile.svg',
      favoriteCount: 3,
    ),
    EventItem(
      title: 'Tea Party',
      image: 'assets/image/banner_1.jpg',
      date: 'MONDAY, APRIL 6',
      time: '10:00 AM - 14:00 PM',
      tags: ['Lunch', 'Yacht Day'],
      hostAvatar: 'assets/icons/profile.svg',
      favoriteCount: 3,
    ),
    EventItem(
      title: 'White Beach',
      image: 'assets/image/banner_2.jpg',
      date: 'TUE, APRIL 7',
      time: '09:00 AM - 17:00 PM',
      tags: ['Sightseeing', 'Yacht Day'],
      hostAvatar: 'assets/icons/profile.svg',
      favoriteCount: 5,
    ),
    EventItem(
      title: 'Garden Brunch',
      image: 'assets/image/banner_3.jpg',
      date: 'WED, APRIL 8',
      time: '11:00 AM - 15:00 PM',
      tags: ['Brunch', 'Garden'],
      hostAvatar: 'assets/icons/profile.svg',
      favoriteCount: 2,
    ),
    EventItem(
      title: 'Night Social',
      image: 'assets/image/banner_1.jpg',
      date: 'THU, APRIL 9',
      time: '19:00 PM - 23:00 PM',
      tags: ['Party', 'Music'],
      hostAvatar: 'assets/icons/profile.svg',
      favoriteCount: 8,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              children: [
                _buildTopBar(),
                const SizedBox(height: 20),
                _buildSearchBar(),
                const SizedBox(height: 16),
                _buildFilterTabs(),
                const SizedBox(height: 16),
                _buildTotalRow(),
                const SizedBox(height: 12),
                for (var i = 0; i < _events.length; i++)
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: i == _events.length - 1 ? 0 : 16,
                    ),
                    child: EventCard(
                      event: _events[i],
                      heroTag: 'event-image-$i',
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => DetailsScreen(
                              title: _events[i].title,
                              image: _events[i].image,
                              heroTag: 'event-image-$i',
                            ),
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
            BottomNavBar(
              currentIndex: _navIndex,
              onTap: (index) => setState(() => _navIndex = index),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      children: [
        _CircleIconButton(icon: 'assets/icons/profile.svg'),
        const Spacer(),
        _CircleIconButton(icon: 'assets/icons/message-text.svg'),
        const SizedBox(width: 12),
        _CircleIconButton(icon: 'assets/icons/notification.svg'),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            'assets/icons/search.svg',
            width: 20,
            height: 20,
            colorFilter: const ColorFilter.mode(
              AppColors.textSecondary,
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text('Search...', style: AppTextStyles.bodyMuted)),
          Container(width: 1, height: 24, color: AppColors.divider),
          const SizedBox(width: 12),
          SvgPicture.asset(
            'assets/icons/filter-lines.svg',
            width: 20,
            height: 20,
            colorFilter: const ColorFilter.mode(
              AppColors.navy,
              BlendMode.srcIn,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterTabs() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: List.generate(_tabs.length, (index) {
          final isActive = index == _selectedTab;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedTab = index),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isActive ? AppColors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: isActive
                      ? [
                          BoxShadow(
                            color: AppColors.navy.withValues(alpha: 0.08),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                alignment: Alignment.center,
                child: Text(
                  _tabs[index],
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isActive ? AppColors.navy : AppColors.textSecondary,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTotalRow() {
    return Row(
      children: [
        const Text('Total (78)', style: AppTextStyles.sectionTitle),
        const Spacer(),
        _CircleIconButton(icon: 'assets/icons/sort.svg', size: 40),
      ],
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final String icon;
  final double size;

  const _CircleIconButton({required this.icon, this.size = 44});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: EdgeInsets.all(size * 0.26),
      decoration: const BoxDecoration(
        color: AppColors.white,
        shape: BoxShape.circle,
      ),
      child: SvgPicture.asset(icon),
    );
  }
}
