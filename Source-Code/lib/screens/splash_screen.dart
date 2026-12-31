import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../theme/app_theme.dart';
import '../widgets/kolam_pattern.dart';

/// Heritage-inspired splash screen displaying the MarabuBridge lotus-mandala
/// logo, app name, and tagline before transitioning to the main shell.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.onFinished,
    this.duration = const Duration(milliseconds: 2200),
  });

  final VoidCallback onFinished;
  final Duration duration;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;
  Timer? _timer;
  bool _completed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _scaleAnimation = Tween<double>(begin: 0.86, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _controller.forward();
    _timer = Timer(widget.duration, _finish);
  }

  void _finish() {
    if (_completed || !mounted) {
      return;
    }
    _completed = true;
    widget.onFinished();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _finish,
        child: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppTheme.deepTerracotta,
                AppTheme.terracotta,
                AppTheme.peacockTeal,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: KolamBackdrop(
            patternColor: const Color(0xFFFFE7C2),
            opacity: 0.14,
            child: SafeArea(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: ScaleTransition(
                      scale: _scaleAnimation,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFFFFFAF2)
                                  .withValues(alpha: 0.14),
                              border: Border.all(
                                color: const Color(0xFFFFDF9B)
                                    .withValues(alpha: 0.55),
                                width: 1.5,
                              ),
                            ),
                            child: const MandalaBadge(
                              size: 96,
                              primaryColor: Color(0xFFFFFAF2),
                              accentColor: Color(0xFFF0C060),
                            ),
                          ),
                          const SizedBox(height: 28),
                          Text(
                            AppConstants.appName,
                            style: theme.textTheme.headlineLarge?.copyWith(
                              color: const Color(0xFFFFFAF2),
                              letterSpacing: 0.8,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const TempleBorderDivider(
                            color: Color(0xFFF0C060),
                            verticalPadding: 14,
                          ),
                          Text(
                            AppConstants.appTagline,
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: const Color(0xFFF7EADA),
                              fontWeight: FontWeight.w500,
                              height: 1.4,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 36),
                          Text(
                            'Tap to continue',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: const Color(0xFFFFE7C2)
                                  .withValues(alpha: 0.78),
                              letterSpacing: 1.1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
