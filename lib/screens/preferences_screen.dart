import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../constants/colors.dart';
import '../models/preferences.dart';
import '../widgets/custom_interest_input.dart';

class PreferencesScreen extends StatefulWidget {
  final Function(Preferences) onStartChatting;

  const PreferencesScreen({super.key, required this.onStartChatting});

  @override
  State<PreferencesScreen> createState() => _PreferencesScreenState();
}

class _PreferencesScreenState extends State<PreferencesScreen> {
  final List<String> _selectedInterests = [];
  final List<String> _customInterests = [];
  final List<int> _ageRange = [18, 35];

  final List<Map<String, dynamic>> _presetInterests = [
    {'id': 'music', 'label': 'Music', 'icon': LucideIcons.music},
    {'id': 'tech', 'label': 'Tech', 'icon': LucideIcons.code},
    {'id': 'books', 'label': 'Books', 'icon': LucideIcons.bookOpen},
    {'id': 'gaming', 'label': 'Gaming', 'icon': LucideIcons.gamepad2},
    {'id': 'coffee', 'label': 'Coffee', 'icon': LucideIcons.coffee},
    {'id': 'art', 'label': 'Art', 'icon': LucideIcons.palette},
  ];

  void _toggleInterest(String id) {
    setState(() {
      if (_selectedInterests.contains(id)) {
        _selectedInterests.remove(id);
      } else {
        _selectedInterests.add(id);
      }
    });
  }

  void _handleAddCustomInterest(String interest) {
    if (!_customInterests.contains(interest)) {
      setState(() {
        _customInterests.add(interest);
      });
    }
  }

  void _handleRemoveCustomInterest(String interest) {
    setState(() {
      _customInterests.remove(interest);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.zenWhite,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 64),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                'Preferences',
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.w300,
                  color: AppColors.zenTextDark,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Optional — helps find better matches',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w300,
                  color: AppColors.zenText,
                ),
              ),
              const SizedBox(height: 64),

              // Interests
              Text(
                'INTERESTS',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.zenText,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: _presetInterests.map((interest) {
                  final isSelected = _selectedInterests.contains(
                    interest['id'],
                  );
                  return GestureDetector(
                    onTap: () => _toggleInterest(interest['id']),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.pastelBlue
                            : Colors.transparent,
                        border: Border.all(
                          color: isSelected
                              ? AppColors.zenTextDark
                              : AppColors.zenBorder,
                        ),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            interest['icon'],
                            size: 14,
                            color: isSelected
                                ? AppColors.zenTextDark
                                : AppColors.zenText,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            interest['label'],
                            style: GoogleFonts.poppins(
                              fontSize: 14,
                              fontWeight: FontWeight.w300,
                              color: isSelected
                                  ? AppColors.zenTextDark
                                  : AppColors.zenText,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 32),

              // Custom Interests
              Text(
                'CUSTOM INTERESTS',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.zenText,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              CustomInterestInput(
                customInterests: _customInterests,
                onAddInterest: _handleAddCustomInterest,
                onRemoveInterest: _handleRemoveCustomInterest,
              ),
              const SizedBox(height: 64),

              // Age Range
              Text(
                'AGE RANGE',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.zenText,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: Slider(
                      value: _ageRange[0].toDouble(),
                      min: 18,
                      max: 65,
                      activeColor: AppColors.zenTextDark,
                      inactiveColor: AppColors.zenBorder,
                      onChanged: (value) {
                        setState(() {
                          _ageRange[0] = value.toInt();
                        });
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  SizedBox(
                    width: 80,
                    child: Text(
                      '${_ageRange[0]}–${_ageRange[1]}',
                      textAlign: TextAlign.right,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w300,
                        color: AppColors.zenText,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 80),

              // CTA
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    widget.onStartChatting(
                      Preferences(
                        interests: _selectedInterests,
                        customInterests: _customInterests,
                        ageRange: _ageRange,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.zenTextDark,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Start Chatting',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
