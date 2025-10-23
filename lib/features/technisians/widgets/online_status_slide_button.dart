import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnlineStatusSlideButton extends StatefulWidget {
  final bool isOnline;
  final ValueChanged<bool> onChanged;
  final String? onlineText;
  final String? offlineText;
  final bool enableVibration;
  final Duration vibrationDuration;

  const OnlineStatusSlideButton({
    super.key,
    required this.isOnline,
    required this.onChanged,
    this.onlineText,
    this.offlineText,
    this.enableVibration = true,
    this.vibrationDuration = const Duration(milliseconds: 50),
  });

  @override
  State<OnlineStatusSlideButton> createState() =>
      _OnlineStatusSlideButtonState();
}

class _OnlineStatusSlideButtonState extends State<OnlineStatusSlideButton>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late AnimationController _pulseController;
  late Animation<double> _slideAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();

    // Slide animation controller
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    // Pulse animation controller for the active state
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _slideAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.easeInOutCubic),
    );

    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    if (widget.isOnline) {
      _slideController.value = 1.0;
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(OnlineStatusSlideButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isOnline != oldWidget.isOnline) {
      if (widget.isOnline) {
        _slideController.forward();
        _pulseController.repeat(reverse: true);
        // Add subtle vibration when going online
        if (widget.enableVibration) {
          _triggerVibration();
        }
      } else {
        _slideController.reverse();
        _pulseController.stop();
        _pulseController.reset();
        // Add subtle vibration when going offline
        if (widget.enableVibration) {
          _triggerVibration();
        }
      }
    }
  }

  @override
  void dispose() {
    _slideController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  /// Trigger vibration feedback
  Future<void> _triggerVibration() async {
    try {
      if (widget.isOnline) {
        // Going offline - light vibration
        await HapticFeedback.lightImpact();
      } else {
        // Going online - medium vibration with success feel
        await HapticFeedback.mediumImpact();
        // Add a subtle second vibration for success feedback
        await Future.delayed(const Duration(milliseconds: 100));
        await HapticFeedback.lightImpact();
      }
    } catch (e) {
      // Vibration might not be available on all devices
      // Silently handle the error
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isOnline = widget.isOnline;

    return GestureDetector(
      onTap: () async {
        // Add vibration feedback
        if (widget.enableVibration) {
          await _triggerVibration();
        }
        // Trigger the callback
        widget.onChanged(!isOnline);
      },
      child: Container(
        width: context.r(140),
        height: context.r(48),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(context.r(24)),
          gradient: LinearGradient(
            colors: isOnline
                ? [
                    theme.colorScheme.primary.withOpacity(0.15),
                    theme.colorScheme.primary.withOpacity(0.25),
                  ]
                : [
                    theme.colorScheme.surfaceContainerHighest,
                    theme.colorScheme.surfaceContainerHighest.withOpacity(0.8),
                  ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          border: Border.all(
            color: isOnline
                ? theme.colorScheme.primary.withOpacity(0.3)
                : theme.colorScheme.outline.withOpacity(0.5),
            width: 1.0,
          ),
          boxShadow: [
            BoxShadow(
              color: theme.colorScheme.shadow.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Background text with perfect positioning
            Positioned.fill(
              child: Row(
                children: [
                  // Left side - OFFLINE text
                  Expanded(
                    child: Center(
                      child: _buildStatusText(
                        context,
                        widget.offlineText ?? 'OFFLINE',
                        isOnline ? 0.4 : 1.0,
                        isOnline
                            ? theme.colorScheme.onSurfaceVariant
                            : theme.colorScheme.onSurface,
                      ),
                    ),
                  ),
                  // Right side - ONLINE text
                  Expanded(
                    child: Center(
                      child: _buildStatusText(
                        context,
                        widget.onlineText ?? 'ONLINE',
                        isOnline ? 1.0 : 0.4,
                        isOnline
                            ? theme.colorScheme.primary
                            : theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Sliding indicator with perfect alignment
            AnimatedBuilder(
              animation: _slideAnimation,
              builder: (context, child) {
                // Calculate the exact position for perfect alignment
                final buttonWidth = context.r(56);
                final containerWidth = context.r(140);
                final availableSpace = containerWidth - buttonWidth;
                final leftPosition = _slideAnimation.value * availableSpace;

                return Positioned(
                  left: leftPosition,
                  top: context.r(4),
                  child: AnimatedBuilder(
                    animation: _pulseAnimation,
                    builder: (context, child) {
                      return Transform.scale(
                        scale: isOnline ? _pulseAnimation.value : 1.0,
                        child: Container(
                          width: buttonWidth,
                          height: context.r(40),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(context.r(20)),
                            gradient: LinearGradient(
                              colors: isOnline
                                  ? [
                                      theme.colorScheme.primary,
                                      theme.colorScheme.primary.withOpacity(
                                        0.8,
                                      ),
                                    ]
                                  : [
                                      theme.colorScheme.surface,
                                      theme.colorScheme.surface.withOpacity(
                                        0.9,
                                      ),
                                    ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: isOnline
                                    ? theme.colorScheme.primary.withOpacity(0.3)
                                    : theme.colorScheme.shadow.withOpacity(0.2),
                                blurRadius: isOnline ? 8 : 4,
                                offset: const Offset(0, 2),
                              ),
                              BoxShadow(
                                color: theme.colorScheme.shadow.withOpacity(
                                  0.1,
                                ),
                                blurRadius: 2,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Center(
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 200),
                              child: Icon(
                                isOnline
                                    ? Icons.check_rounded
                                    : Icons.close_rounded,
                                key: ValueKey(isOnline),
                                size: context.r(20),
                                color: isOnline
                                    ? theme.colorScheme.onPrimary
                                    : theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusText(
    BuildContext context,
    String text,
    double opacity,
    Color color,
  ) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: opacity,
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: color,
          fontSize: context.sp(11),
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
