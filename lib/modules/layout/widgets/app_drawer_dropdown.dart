import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_app/core/config/constants/app_assets.dart';
import 'package:news_app/core/config/theme/app_colors.dart';

class AppDrawerDropdown<T> extends StatelessWidget {
  final T value;
  final Map<T, String> items;
  final ValueChanged<T> onChanged;

  const AppDrawerDropdown({
    super.key,
    required this.value,
    required this.onChanged,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: .symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: .circular(16),
        border: .all(color: AppColors.white, width: 1),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          isExpanded: true,
          dropdownColor: AppColors.black,
          borderRadius: .circular(16),
          icon: SvgPicture.asset(AppAssets.dropDownIcon),
          style: theme.textTheme.bodyLarge?.copyWith(color: AppColors.white),
          items: items.entries
              .map(
                (entry) => DropdownMenuItem<T>(
                  value: entry.key,
                  child: Text(entry.value),
                ),
              )
              .toList(),
          onChanged: (selected) {
            if (selected != null) onChanged(selected);
          },
        ),
      ),
    );
  }
}
