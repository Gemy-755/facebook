import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:train/core/app_assets.dart';
import 'package:train/core/app_colors.dart';

class CreateStoryCard extends StatelessWidget {
  final VoidCallback? onTap;

  const CreateStoryCard({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 112,
        height: 178,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Stack(
            children: [
              Column(
                children: [
                  Expanded(
                    flex: 3,
                    child: Image.asset(
                      AppAssets.createStoryBg,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const Expanded(
                    flex: 1,
                    child: ColoredBox(
                      color: AppColors.white,
                      child: SizedBox(
                        width: double.infinity,
                        child: Padding(
                          padding: EdgeInsets.only(top: 12),
                          child: Text(
                            'Create a\nStory',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: AppColors.black,
                              height: 1.15,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Positioned(
                top: 120.5,
                left: 43,
                child: SizedBox(
                  width: 26,
                  height: 26,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SvgPicture.asset(
                        AppAssets.createStoryCircle,
                        width: 26,
                        height: 26,
                      ),
                      SvgPicture.asset(
                        AppAssets.createStoryPlus,
                        width: 26,
                        height: 26,
                      ),
                    ],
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
