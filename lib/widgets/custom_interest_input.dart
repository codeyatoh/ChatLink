import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../constants/colors.dart';

class CustomInterestInput extends StatefulWidget {
  final Function(String) onAddInterest;
  final List<String> customInterests;
  final Function(String) onRemoveInterest;

  const CustomInterestInput({
    super.key,
    required this.onAddInterest,
    required this.customInterests,
    required this.onRemoveInterest,
  });

  @override
  State<CustomInterestInput> createState() => _CustomInterestInputState();
}

class _CustomInterestInputState extends State<CustomInterestInput> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Listen to controller changes to update button state
    _controller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleAdd() {
    if (_controller.text.trim().isNotEmpty) {
      widget.onAddInterest(_controller.text.trim());
      _controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Custom interests display
        if (widget.customInterests.isNotEmpty) ...[
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: widget.customInterests.map((interest) {
              return GestureDetector(
                onTap: () => widget.onRemoveInterest(interest),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.pastelPeach,
                    border: Border.all(color: AppColors.zenTextDark),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        interest,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w300,
                          color: AppColors.zenTextDark,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        LucideIcons.x,
                        size: 12,
                        color: AppColors.zenTextDark,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
        ],

        // Input field
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                onSubmitted: (_) => _handleAdd(),
                decoration: InputDecoration(
                  hintText: 'Add custom interest...',
                  hintStyle: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w300,
                    color: AppColors.zenText,
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: const BorderSide(color: AppColors.zenBorder),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: const BorderSide(color: AppColors.zenBorder),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: const BorderSide(color: AppColors.zenText),
                  ),
                ),
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w300,
                  color: AppColors.zenTextDark,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: _controller.text.trim().isEmpty
                    ? AppColors.zenTextDark.withOpacity(0.3)
                    : AppColors.zenTextDark,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.zenTextDark),
              ),
              child: IconButton(
                onPressed: _controller.text.trim().isEmpty ? null : _handleAdd,
                icon: const Icon(
                  LucideIcons.plus,
                  size: 16,
                  color: Colors.white,
                ),
                padding: EdgeInsets.zero,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
