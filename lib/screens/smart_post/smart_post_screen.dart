import 'dart:async';
import 'package:flutter/material.dart';
import 'package:brandie_assignment/screens/edit_caption/edit_caption_screen.dart';
import 'package:brandie_assignment/screens/smart_post/smart_post_loading_dialog.dart';
import 'package:brandie_assignment/screens/profile/profile_screen.dart';
import '../../core/colors.dart';
import '../../core/constants.dart';
import '../../core/dimensions.dart';
import '../../core/typography.dart';
import '../../widgets/music_overlay_card.dart';
import '../../widgets/smart_post_bottom_nav.dart';
import '../../widgets/social_share_icons.dart';

class SmartPostScreen extends StatefulWidget {
  const SmartPostScreen({super.key});

  @override
  State<SmartPostScreen> createState() => _SmartPostScreenState();
}

class _SmartPostScreenState extends State<SmartPostScreen> {
  int _currentNavIndex = 2;
  late final List<String> _captions;
  late final List<bool> _showProductInfo;
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    _captions = List.from(AppConstants.postCaptions);
    _showProductInfo = List.filled(3, false);
    for (int i = 0; i < 3; i++) {
      Timer(const Duration(seconds: 3), () {
        if (mounted) setState(() => _showProductInfo[i] = true);
      });
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onInstagramShare() {
    SmartPostLoadingDialog.show(context);
  }

  Future<void> _onEditCaption(int index) async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) => EditCaptionScreen(initialCaption: _captions[index]),
      ),
    );
    if (result != null && mounted) {
      setState(() => _captions[index] = result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          PageView.builder(
            controller: _pageController,
            scrollDirection: Axis.vertical,
            itemCount: 3,
            itemBuilder: (context, index) {
              return _PostPage(
                image: AppConstants.postImages[index],
                caption: _captions[index],
                musicTitle: AppConstants.postMusicTitles[index],
                showProductInfo: _showProductInfo[index],
                productName: AppConstants.productNames[index],
                productPrice: AppConstants.productPrices[index],
                productOldPrice: AppConstants.productOldPrices[index],
                productDiscount: AppConstants.productDiscounts[index],
                onInstagramShare: _onInstagramShare,
                onEditCaption: () => _onEditCaption(index),
              );
            },
          ),
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                const _TopBar(),
                const _TabSection(),
                const Spacer(),
                SafeArea(
                  top: false,
                  child: SmartPostBottomNav(
                    currentIndex: _currentNavIndex,
                    onTap: (index) {
                      if (index == 4) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ProfileScreen(),
                          ),
                        );
                      } else {
                        setState(() => _currentNavIndex = index);
                      }
                    },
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

class _PostPage extends StatelessWidget {
  final String image;
  final String caption;
  final String musicTitle;
  final bool showProductInfo;
  final String productName;
  final String productPrice;
  final String productOldPrice;
  final String productDiscount;
  final VoidCallback onInstagramShare;
  final VoidCallback onEditCaption;

  const _PostPage({
    required this.image,
    required this.caption,
    required this.musicTitle,
    required this.showProductInfo,
    required this.productName,
    required this.productPrice,
    required this.productOldPrice,
    required this.productDiscount,
    required this.onInstagramShare,
    required this.onEditCaption,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          image,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
          errorBuilder: (context, error, stackTrace) => Container(
            color: AppColors.dark,
            child: const Center(
              child: Icon(
                Icons.local_florist,
                size: 120,
                color: Colors.white12,
              ),
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: screenHeight * 0.55,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.3),
                  Colors.black.withValues(alpha: 0.7),
                ],
                stops: const [0.0, 0.4, 1.0],
              ),
            ),
          ),
        ),
        Positioned(
          left: AppDimensions.lg,
          right: AppDimensions.lg,
          bottom: AppDimensions.xxxl + 60,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedOpacity(
                opacity: showProductInfo ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 800),
                child: Transform.translate(
                  offset: Offset(0, showProductInfo ? 0 : 20),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.45,
                      child: Container(
                        padding: const EdgeInsets.all(AppDimensions.md),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusMd,
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(
                                AppDimensions.radiusSm,
                              ),
                              child: Image.asset(
                                image,
                                width: 48,
                                height: 48,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    Container(
                                      width: 48,
                                      height: 48,
                                      color: Colors.white.withValues(
                                        alpha: 0.1,
                                      ),
                                      child: Icon(
                                        Icons.local_florist,
                                        color: Colors.white.withValues(
                                          alpha: 0.4,
                                        ),
                                        size: 24,
                                      ),
                                    ),
                              ),
                            ),
                            const SizedBox(width: AppDimensions.sm),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    productName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTypography.caption.copyWith(
                                      color: Colors.white.withValues(
                                        alpha: 0.9,
                                      ),
                                      fontWeight: FontWeight.w600,
                                      fontSize: 11,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Row(
                                    children: [
                                      Text(
                                        productPrice,
                                        style: AppTypography.caption.copyWith(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 13,
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        productOldPrice,
                                        style: AppTypography.caption.copyWith(
                                          color: Colors.white.withValues(
                                            alpha: 0.4,
                                          ),
                                          fontSize: 10,
                                          decoration:
                                              TextDecoration.lineThrough,
                                          decorationColor: Colors.white
                                              .withValues(alpha: 0.4),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 3),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 2,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF2ECC71),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      productDiscount,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 9,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppDimensions.md),
              Align(
                alignment: Alignment.centerLeft,
                child: MusicOverlayCard(musicTitle: musicTitle),
              ),
              const SizedBox(height: AppDimensions.md),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  GestureDetector(
                    onTap: onEditCaption,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.only(
                        top: AppDimensions.xxxl,
                        bottom: AppDimensions.md,
                        left: AppDimensions.lg,
                        right: AppDimensions.lg,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusMd,
                        ),
                      ),
                      child: Text(
                        caption,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: AppTypography.bodySmall.copyWith(
                          color: Colors.white.withValues(alpha: 0.85),
                          height: 1.4,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: -6,
                    left: 0,
                    child: GestureDetector(
                      onTap: onEditCaption,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.md,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusSm,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.edit_outlined,
                              color: Colors.white.withValues(alpha: 0.9),
                              size: 12,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Edit caption',
                              style: AppTypography.whiteCaption.copyWith(
                                color: Colors.white.withValues(alpha: 0.9),
                                fontWeight: FontWeight.w500,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: -6,
                    right: 0,
                    child: GestureDetector(
                      onTap: () {},
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppDimensions.md,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(
                            AppDimensions.radiusSm,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.auto_awesome,
                              color: Colors.white.withValues(alpha: 0.9),
                              size: 12,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'AI Suggestion',
                              style: AppTypography.whiteCaption.copyWith(
                                color: Colors.white.withValues(alpha: 0.9),
                                fontWeight: FontWeight.w500,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.md),
              SocialShareIcons(
                onPlatformTap: (platform) {
                  if (platform == 'Instagram') {
                    onInstagramShare();
                  }
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.lg,
        vertical: AppDimensions.md,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const _AiAssistantButton(),
              const Spacer(),
              const Flexible(child: _BrandCenter()),
              const Spacer(),
              const _CameraIconButton(),
            ],
          ),
          const SizedBox(height: AppDimensions.sm),
          Align(
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.textHint, width: 1.5),
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/b27af4ae25c0109d75f90a6a74f54b24a0c14763.png',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          CircleAvatar(
                            radius: 15,
                            backgroundColor: AppColors.pink,
                            child: const Icon(
                              Icons.person,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                    ),
                  ),
                ),
                const SizedBox(width: AppDimensions.sm),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDimensions.md,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.pink,
                        borderRadius: BorderRadius.circular(
                          AppDimensions.radiusPill,
                        ),
                      ),
                      child: Text(
                        AppConstants.readyToShare,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      AppConstants.smartPostSubtitle,
                      style: AppTypography.caption.copyWith(
                        color: AppColors.textSecondary,
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AiAssistantButton extends StatelessWidget {
  const _AiAssistantButton();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: AppColors.dark,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Container(
                  width: 24,
                  height: 20,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 1.5),
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            Positioned(
              top: -4,
              right: -4,
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: const BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                ),
                child: const Text(
                  'AI',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 7,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          'Your Assistant',
          style: AppTypography.caption.copyWith(
            fontSize: 8,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _BrandCenter extends StatelessWidget {
  const _BrandCenter();

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Image.asset(
        AppConstants.logoImage,
        height: 28,
        errorBuilder: (context, error, stackTrace) => Text(
          AppConstants.brandName,
          style: AppTypography.titleMedium.copyWith(
            letterSpacing: 2,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _CameraIconButton extends StatelessWidget {
  const _CameraIconButton();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(
            color: AppColors.dark,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.camera_alt_outlined,
            color: Colors.white,
            size: 20,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          'Camera',
          style: AppTypography.caption.copyWith(
            fontSize: 8,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}

class _TabSection extends StatelessWidget {
  const _TabSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: AppConstants.tabLabels.asMap().entries.map((entry) {
          final isActive = entry.key == 0;
          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppDimensions.sm,
              vertical: AppDimensions.sm,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  entry.value,
                  style: isActive
                      ? AppTypography.tabActive
                      : AppTypography.tabInactive,
                ),
                const SizedBox(height: 4),
                if (isActive)
                  Container(
                    width: 40,
                    height: 2,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
