import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../constants/colors.dart';

class FindingScreen extends StatefulWidget {
  final VoidCallback onCancel;

  const FindingScreen({super.key, required this.onCancel});

  @override
  State<FindingScreen> createState() => _FindingScreenState();
}

class _FindingScreenState extends State<FindingScreen>
    with TickerProviderStateMixin {
  late AnimationController _radarController;
  late AnimationController _pulseController1;
  late AnimationController _pulseController2;
  late AnimationController _pulseController3;
  late AnimationController _messageController;

  int _currentMessageIndex = 0;
  bool _messageVisible = true;

  final List<String> _warningMessages = [
    "Don't share personal information",
    'Be respectful to others',
    'Report inappropriate behavior',
    'You can disconnect anytime',
    'Keep conversations friendly',
    'Stay safe online',
  ];

  @override
  void initState() {
    super.initState();

    // Radar sweep animation
    _radarController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();

    // Pulse animations with delays
    _pulseController1 = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();

    _pulseController2 = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    Future.delayed(const Duration(milliseconds: 700), () {
      if (mounted) _pulseController2.repeat();
    });

    _pulseController3 = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    Future.delayed(const Duration(milliseconds: 1400), () {
      if (mounted) _pulseController3.repeat();
    });

    // Message rotation
    _messageController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _startMessageRotation();
  }

  void _startMessageRotation() {
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (!mounted) return;

      setState(() => _messageVisible = false);
      _messageController.reverse();

      Future.delayed(const Duration(milliseconds: 500), () {
        if (!mounted) return;
        setState(() {
          _currentMessageIndex =
              (_currentMessageIndex + 1) % _warningMessages.length;
        });

        Future.delayed(const Duration(milliseconds: 100), () {
          if (!mounted) return;
          setState(() => _messageVisible = true);
          _messageController.forward();
          _startMessageRotation();
        });
      });
    });
  }

  @override
  void dispose() {
    _radarController.dispose();
    _pulseController1.dispose();
    _pulseController2.dispose();
    _pulseController3.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.zenWhite,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Radar animation
              SizedBox(
                width: 128,
                height: 128,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Static circles
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.zenBorder.withOpacity(0.3),
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.zenBorder.withOpacity(0.4),
                        ),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.zenBorder.withOpacity(0.5),
                        ),
                      ),
                    ),

                    // Pulsing rings
                    _buildPulseRing(_pulseController1, 0),
                    _buildPulseRing(_pulseController2, 0),
                    _buildPulseRing(_pulseController3, 0),

                    // Radar sweep
                    AnimatedBuilder(
                      animation: _radarController,
                      builder: (context, child) {
                        return Transform.rotate(
                          angle: _radarController.value * 2 * math.pi,
                          child: ClipOval(
                            child: Container(
                              width: 128,
                              height: 128,
                              decoration: BoxDecoration(
                                gradient: SweepGradient(
                                  colors: [
                                    Colors.transparent,
                                    AppColors.zenBorder.withOpacity(0.2),
                                    Colors.transparent,
                                  ],
                                  stops: const [0.0, 0.1, 0.2],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),

                    // Center dot - much smaller and subtle
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade800,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 64),

              // Warning message
              AnimatedOpacity(
                opacity: _messageVisible ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 500),
                child: AnimatedSlide(
                  offset: _messageVisible ? Offset.zero : const Offset(0, -0.2),
                  duration: const Duration(milliseconds: 500),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.pastelPeach,
                      border: Border.all(color: AppColors.zenBorder),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          LucideIcons.alertCircle,
                          size: 16,
                          color: AppColors.zenText,
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            _warningMessages[_currentMessageIndex],
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w300,
                              color: AppColors.zenTextDark,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Text
              Text(
                'Finding a stranger…',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w300,
                  color: AppColors.zenTextDark,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Matching people with similar preferences',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w300,
                  color: AppColors.zenText,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 80),

              // Cancel button
              OutlinedButton(
                onPressed: widget.onCancel,
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 12,
                  ),
                  side: const BorderSide(color: AppColors.zenBorder),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Cancel',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w300,
                    color: AppColors.zenText,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPulseRing(AnimationController controller, double delay) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final scale = Tween<double>(
          begin: 0.8,
          end: 1.2,
        ).evaluate(CurvedAnimation(parent: controller, curve: Curves.easeOut));
        final opacity = Tween<double>(
          begin: 0.3,
          end: 0.0,
        ).evaluate(CurvedAnimation(parent: controller, curve: Curves.easeOut));

        return Transform.scale(
          scale: scale,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.zenBorder.withOpacity(opacity * 0.8),
                width: 1.5,
              ),
            ),
          ),
        );
      },
    );
  }
}
