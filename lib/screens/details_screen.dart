import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class DetailsScreen extends StatefulWidget {
  final String title;
  final String image;
  final Object heroTag;

  const DetailsScreen({
    super.key,
    required this.title,
    required this.image,
    required this.heroTag,
  });

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  int _selectedTab = 0;
  bool _showGuestCount = false;

  static const _tabs = ['Information', 'Guest List'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldLight,
      body: Stack(
        children: [
          ListView(
            padding: EdgeInsets.zero,
            children: [
              _buildHeaderImage(),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 110),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildTabs(),
                    const SizedBox(height: 18),
                    Text(widget.title, style: AppTextStyles.heading),
                    const SizedBox(height: 16),
                    _buildDateRow(),
                    const SizedBox(height: 20),
                    _buildHostInfo(),
                    const SizedBox(height: 16),
                    _buildHostCoverageCard(),
                    const SizedBox(height: 24),
                    const Text('Details', style: AppTextStyles.sectionTitle),
                    const SizedBox(height: 10),
                    Text(
                      'Will be staying and sailing on the only yacht around '
                      'Maldives islands. Activities: water sports, snorkeling, '
                      'visiting islands, party on the yacht, long table '
                      'dinners, photo and video shoots',
                      style: AppTextStyles.body.copyWith(height: 1.5),
                    ),
                    const SizedBox(height: 16),
                    _buildDetailRow(
                      icon: 'assets/icons/discover.svg',
                      label: 'Type',
                      value: 'Sightseeing',
                    ),
                    _buildDetailRow(
                      icon: 'assets/icons/hanger.svg',
                      label: 'Dress Code',
                      value: 'Swim wear',
                    ),
                    _buildDetailRow(
                      icon: 'assets/icons/instagram.svg',
                      label: 'Instagram',
                      value: '@whitebeach',
                    ),
                    _buildDetailRow(
                      icon: 'assets/icons/location.svg',
                      label: 'Location',
                      value: '123 Palm Oasis Street, Dubai, UAE',
                    ),
                    const SizedBox(height: 16),
                    _buildMapPreview(),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            left: 20,
            right: 20,
            bottom: 24,
            child: _buildCancelButton(),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderImage() {
    return SizedBox(
      height: 320,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(28),
              bottomRight: Radius.circular(28),
            ),
            child: Hero(
              tag: widget.heroTag,
              child: Image.asset(widget.image, fit: BoxFit.cover),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _RoundIconButton(
                    onTap: () => Navigator.of(context).maybePop(),
                    child: SvgPicture.asset(
                      'assets/icons/chevron-right.svg',
                      width: 20,
                      height: 20,
                      colorFilter: const ColorFilter.mode(
                        AppColors.navy,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  _RoundIconButton(
                    onTap: () {},
                    child: SvgPicture.asset(
                      'assets/icons/more.svg',
                      width: 20,
                      height: 20,
                      colorFilter: const ColorFilter.mode(
                        AppColors.navy,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return Row(
      children: List.generate(_tabs.length, (index) {
        final isActive = index == _selectedTab;
        return Padding(
          padding: const EdgeInsets.only(right: 28),
          child: GestureDetector(
            onTap: () => setState(() => _selectedTab = index),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _tabs[index],
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isActive
                        ? AppColors.primaryBlue
                        : AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  height: 3,
                  width: 28,
                  decoration: BoxDecoration(
                    color: isActive
                        ? AppColors.primaryBlue
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildDateRow() {
    return Row(
      children: [
        Expanded(
          child: _DateCard(
            icon: 'assets/icons/start-date.svg',
            label: 'Start',
            value: '23 Jun 10PM',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _DateCard(
            icon: 'assets/icons/end-date.svg',
            label: 'End',
            value: '24 Jun 4AM',
          ),
        ),
      ],
    );
  }

  Widget _buildHostInfo() {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          padding: const EdgeInsets.all(10),
          decoration: const BoxDecoration(
            color: AppColors.primaryBlue,
            shape: BoxShape.circle,
          ),
          child: SvgPicture.asset(
            'assets/icons/profile.svg',
            colorFilter: const ColorFilter.mode(
              AppColors.white,
              BlendMode.srcIn,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Jacob Jones', style: AppTextStyles.sectionTitle),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.star_rounded, size: 16, color: Colors.amber),
                  const SizedBox(width: 4),
                  Text('4.8 (95)', style: AppTextStyles.bodyMuted),
                ],
              ),
            ],
          ),
        ),
        Text('Host Info', style: AppTextStyles.bodyMuted),
        const SizedBox(width: 4),
        const Icon(
          Icons.chevron_right,
          size: 20,
          color: AppColors.textSecondary,
        ),
      ],
    );
  }

  Widget _buildHostCoverageCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Experience is covered by the host',
            style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text('Show guest count', style: AppTextStyles.bodyMuted),
              ),
              Switch(
                value: _showGuestCount,
                activeThumbColor: AppColors.primaryBlue,
                onChanged: (value) => setState(() => _showGuestCount = value),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow({
    required String icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(icon, width: 20, height: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTextStyles.label),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: AppTextStyles.body.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapPreview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Container(
            height: 140,
            width: double.infinity,
            color: const Color(0xFFE3EAF6),
            child: Stack(
              children: [
                CustomPaint(size: Size.infinite, painter: _MapGridPainter()),
                Center(
                  child: SvgPicture.asset(
                    'assets/icons/location.svg',
                    width: 32,
                    height: 32,
                    colorFilter: const ColorFilter.mode(
                      AppColors.primaryBlue,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Text(
              'View on map',
              style: AppTextStyles.body.copyWith(
                color: AppColors.primaryBlue,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Icon(
              Icons.chevron_right,
              size: 18,
              color: AppColors.primaryBlue,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCancelButton() {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          colors: [AppColors.cancelRedStart, AppColors.cancelRedEnd],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.cancelRedEnd.withValues(alpha: 0.35),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(28),
          onTap: () {},
          child: const Center(
            child: Text(
              'Cancel The Experience',
              style: TextStyle(
                color: AppColors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;

  const _RoundIconButton({required this.child, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.white.withValues(alpha: 0.9),
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }
}

class _DateCard extends StatelessWidget {
  final String icon;
  final String label;
  final String value;

  const _DateCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          SvgPicture.asset(icon, width: 28, height: 28),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: AppTextStyles.label),
              const SizedBox(height: 2),
              Text(
                value,
                style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primaryBlue.withValues(alpha: 0.08)
      ..strokeWidth = 1;

    const step = 24.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
