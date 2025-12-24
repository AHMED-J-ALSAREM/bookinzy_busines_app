import 'package:flutter/material.dart';
import 'package:bookinzy/config/app_config.dart';
import 'package:bookinzy/providers/font_provider.dart';
import 'package:provider/provider.dart';
import 'package:easy_localization/easy_localization.dart';

class FontSelector extends StatelessWidget {
  final Function()? onFontChanged;
  
  const FontSelector({super.key, this.onFontChanged});

  @override
  Widget build(BuildContext context) {
    final fontProvider = Provider.of<FontProvider>(context);
    final selectedFont = fontProvider.currentFont;
    
    final List<Map<String, String>> fonts = [
      {'name': 'Readex Pro', 'family': 'ReadexPro'},
      {'name': 'IBM Plex Arabic', 'family': 'IBMPlex'},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: getCardColor(context),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(Icons.text_fields, color: primaryColor, size: 24),
              const SizedBox(width: 8),
              Text(
                'fonts'.tr(),
                style: TextStyle(
                  fontFamily: selectedFont,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: getTextColor(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...fonts.map((font) {
            final isSelected = selectedFont == font['family'];
            return GestureDetector(
              onTap: () async {
                await fontProvider.changeFont(font['family']!);
                if (onFontChanged != null) {
                  onFontChanged!();
                }
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isSelected 
                      ? primaryColor.withOpacity(0.1) 
                      : Theme.of(context).brightness == Brightness.dark
                          ? const Color(0xFF2A2A2A)
                          : Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: isSelected ? primaryColor : Colors.grey.shade300,
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
                      color: isSelected ? primaryColor : Colors.grey,
                      size: 20,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            font['name']!,
                            style: TextStyle(
                              fontFamily: font['family'],
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: isSelected ? primaryColor : getTextColor(context),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'fontExample'.tr(),
                            style: TextStyle(
                              fontFamily: font['family'],
                              fontSize: 14,
                              color: getSecondaryTextColor(context),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

// Widget for showing font selector in a bottom sheet
void showFontSelector(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return Container(
        decoration: BoxDecoration(
          color: getCardColor(context),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: FontSelector(
          onFontChanged: () {
            Navigator.of(context).pop();
          },
        ),
      );
    },
  );
}

