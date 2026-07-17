import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../core/dimensions.dart';
import '../core/typography.dart';

class SocialShareIcons extends StatefulWidget {
  final Function(String platform)? onPlatformTap;

  const SocialShareIcons({super.key, this.onPlatformTap});

  @override
  State<SocialShareIcons> createState() => _SocialShareIconsState();
}

class _SocialShareIconsState extends State<SocialShareIcons>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _slideAnimation;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.3, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Text(
                  AppConstants.quickShareLabel,
                  style: AppTypography.whiteCaption.copyWith(
                    color: Colors.white.withValues(alpha: 0.8),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: AppDimensions.sm),
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _SocialIcon(
                          icon: Icons.camera_alt,
                          label: 'Instagram',
                          color: const Color(0xFFE1306C),
                          onTap: () => widget.onPlatformTap?.call('Instagram'),
                        ),
                        _SocialIcon(
                          icon: Icons.camera_alt,
                          label: 'Instagram',
                          color: const Color(0xFFE1306C),
                          isOutlined: true,
                          onTap: () => widget.onPlatformTap?.call('Instagram'),
                        ),
                        _SocialIcon(
                          icon: Icons.facebook,
                          label: 'Facebook',
                          color: const Color(0xFF1877F2),
                          onTap: () => widget.onPlatformTap?.call('Facebook'),
                        ),
                        _SocialIcon(
                          icon: Icons.facebook,
                          label: 'Facebook',
                          color: const Color(0xFF1877F2),
                          isOutlined: true,
                          onTap: () => widget.onPlatformTap?.call('Facebook'),
                        ),
                        _SocialIcon(
                          icon: Icons.music_note,
                          label: 'TikTok',
                          color: const Color(0xFF010101),
                          onTap: () => widget.onPlatformTap?.call('TikTok'),
                        ),
                        _SocialIcon(
                          icon: Icons.chat,
                          label: 'WhatsApp',
                          color: const Color(0xFF25D366),
                          onTap: () => widget.onPlatformTap?.call('WhatsApp'),
                        ),
                        _SocialIcon(
                          icon: Icons.send,
                          label: 'Telegram',
                          color: const Color(0xFF0088CC),
                          onTap: () => widget.onPlatformTap?.call('Telegram'),
                        ),
                        _SocialIcon(
                          icon: Icons.mail,
                          label: 'Mail',
                          color: const Color(0xFFEA4335),
                          onTap: () => widget.onPlatformTap?.call('Mail'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SocialIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final bool isOutlined;
  final VoidCallback? onTap;

  const _SocialIcon({
    required this.icon,
    required this.label,
    required this.color,
    this.isOutlined = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppDimensions.sm),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            isOutlined
                ? Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: color, width: 1.5),
                    ),
                    child: Icon(icon, color: color, size: 15),
                  )
                : Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Icon(icon, color: Colors.white, size: 15),
                  ),
            const SizedBox(height: 1),
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 8),
            ),
          ],
        ),
      ),
    );
  }
}
