import 'package:flutter/material.dart';
import '../core/dimensions.dart';

class QuickShareRow extends StatelessWidget {
  final VoidCallback onEditCaption;

  const QuickShareRow({super.key, required this.onEditCaption});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.lg,
        vertical: AppDimensions.sm,
      ),
      child: Row(
        children: [
          _ShareIcon(icon: Icons.edit_outlined, onTap: onEditCaption),
          const SizedBox(width: AppDimensions.lg),
          _ShareIcon(icon: Icons.link),
          const SizedBox(width: AppDimensions.lg),
          _ShareIcon(icon: Icons.share_outlined),
          const Spacer(),
          _ShareIcon(icon: Icons.bookmark_border),
        ],
      ),
    );
  }
}

class _ShareIcon extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _ShareIcon({required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.sm),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }
}
