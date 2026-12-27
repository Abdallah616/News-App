import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:news_app/core/config/constants/app_assets.dart';
import 'package:news_app/core/config/constants/app_strings.dart';
import 'package:news_app/core/config/theme/app_colors.dart';
import 'package:news_app/core/models/category_model.dart';

class CategoryCardItem extends StatelessWidget {
  final CategoryModel category;
  final bool isDark;
  final bool isImageLeft;
  final VoidCallback? onTap;

  const CategoryCardItem({
    super.key,
    required this.category,
    required this.isDark,
    required this.isImageLeft,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardFg = isDark ? AppColors.black : AppColors.white;
    final circleIconColor = isDark ? AppColors.white : AppColors.black;
    final radius = BorderRadius.circular(24);

    final labelText = Padding(
      padding: .only(left: isImageLeft ? 16 : 10, right: isImageLeft ? 10 : 16),
      child: Text(
        AppStrings.viewAll,
        style: theme.textTheme.headlineSmall?.copyWith(color: cardFg),
      ),
    );

    final arrowCircle = Container(
      width: 48,
      height: 48,
      alignment: .center,
      decoration: BoxDecoration(color: cardFg, shape: BoxShape.circle),
      child: SvgPicture.asset(
        isImageLeft
            ? AppAssets.arrowRightIcon(isDark)
            : AppAssets.arrowLeftIcon(isDark),
        width: 24,
        height: 24,
        colorFilter: ColorFilter.mode(circleIconColor, .srcIn),
      ),
    );

    final viewAllPill = Container(
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.black.withValues(alpha: .5)
            : AppColors.white.withValues(alpha: .5),
        borderRadius: BorderRadius.circular(85),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: isImageLeft
            ? [labelText, arrowCircle]
            : [arrowCircle, labelText],
      ),
    );

    final contentColumn = Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: isImageLeft
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        Padding(
          padding: .only(
            left: isImageLeft ? 0 : 30,
            right: isImageLeft ? 30 : 0,
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              category.title,
              maxLines: 1,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontSize: 30,
                fontWeight: FontWeight.w700,
                color: cardFg,
              ),
            ),
          ),
        ),
        viewAllPill,
      ],
    );

    return Bounceable(
      onTap: onTap,
      child: AspectRatio(
        aspectRatio: 1.83,
        child: ClipRRect(
          borderRadius: radius,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(category.image(isDark), fit: BoxFit.cover),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  children: isImageLeft
                      ? [
                          const Spacer(flex: 42),
                          Expanded(flex: 58, child: contentColumn),
                        ]
                      : [
                          Expanded(flex: 58, child: contentColumn),
                          const Spacer(flex: 42),
                        ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
