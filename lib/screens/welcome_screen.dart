import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/colors.dart';

class WelcomeScreen extends StatelessWidget {
  final VoidCallback onStart;
  final VoidCallback onAddInterests;

  const WelcomeScreen({
    super.key,
    required this.onStart,
    required this.onAddInterests,
  });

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
              // Logo
              Image.network(
                'https://uploadthingy.s3.us-west-1.amazonaws.com/w67UabWbXfxs9ar6SmJwsh/Gemini_Generated_Image_grsnizgrsnizgrsn.png',
                width: 128,
                height: 128,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 48),

              // Title
              Text(
                'ChatLink',
                style: GoogleFonts.caveat(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: AppColors.zenTextDark,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 16),

              // Subtitle
              Text(
                'Talk to a stranger instantly.',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w300,
                  color: AppColors.zenText,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 80),

              // Primary CTA
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: onStart,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.zenTextDark,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Start',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Secondary link
              TextButton(
                onPressed: onAddInterests,
                child: Text(
                  'Add your interests',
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
}
