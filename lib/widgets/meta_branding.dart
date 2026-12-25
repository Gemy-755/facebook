import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:train/core/app_assets.dart';
import 'package:train/core/app_colors.dart';

class MetaBranding extends StatelessWidget {
  final bool showFrom;

  const MetaBranding({super.key, this.showFrom = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (showFrom)
          const Text(
            'From',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.gray,
            ),
          ),
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Transform.flip(
              flipX: true,
              child: SvgPicture.asset(
                AppAssets.metaLogo,
                width: 40,
                height: 40,
              ),
            ),
            const Text(
              'Meta',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w400,
                color: AppColors.blue,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
