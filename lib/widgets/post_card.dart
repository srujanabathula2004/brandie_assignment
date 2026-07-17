import 'package:flutter/material.dart';
import '../core/colors.dart';
import '../core/dimensions.dart';
import '../core/typography.dart';
import '../models/post.dart';
import 'gradient_overlay.dart';
import 'product_card.dart';
import 'profile_chip.dart';
import 'quick_share_row.dart';

class PostCard extends StatelessWidget {
  final Post post;
  final VoidCallback onEditCaption;

  const PostCard({super.key, required this.post, required this.onEditCaption});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.65,
      child: Stack(
        fit: StackFit.expand,
        children: [
          _PostBackground(imageIndex: post.imageIndex),
          const GradientOverlay(),
          _PostContent(post: post, onEditCaption: onEditCaption),
        ],
      ),
    );
  }
}

class _PostBackground extends StatelessWidget {
  final int imageIndex;

  const _PostBackground({required this.imageIndex});

  @override
  Widget build(BuildContext context) {
    final colors = [
      const Color(0xFF2D5016),
      const Color(0xFF1A237E),
      const Color(0xFF4A148C),
    ];
    final icons = [Icons.local_florist, Icons.nightlight_round, Icons.spa];
    final labels = ['Summer Glow', 'Midnight Elegance', 'Radiant Skin'];

    return Container(
      color: colors[imageIndex % colors.length],
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icons[imageIndex % icons.length],
              size: 80,
              color: Colors.white.withValues(alpha: 0.3),
            ),
            const SizedBox(height: AppDimensions.md),
            Text(
              labels[imageIndex % labels.length],
              style: AppTypography.headlineLarge.copyWith(
                color: Colors.white.withValues(alpha: 0.4),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PostContent extends StatelessWidget {
  final Post post;
  final VoidCallback onEditCaption;

  const _PostContent({required this.post, required this.onEditCaption});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Spacer(flex: 3),
          ProfileChip(name: post.profileName),
          const Spacer(flex: 2),
          ProductCard(
            productName: post.productName,
            recommendation: post.recommendation,
          ),
          const SizedBox(height: AppDimensions.md),
          _CaptionSection(caption: post.caption),
          const SizedBox(height: AppDimensions.sm),
          QuickShareRow(onEditCaption: onEditCaption),
        ],
      ),
    );
  }
}

class _CaptionSection extends StatelessWidget {
  final String caption;

  const _CaptionSection({required this.caption});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          caption,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: AppTypography.whiteCaption.copyWith(
            color: Colors.white.withValues(alpha: 0.9),
            height: 1.4,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          'Read More',
          style: AppTypography.whiteCaption.copyWith(
            color: AppColors.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
