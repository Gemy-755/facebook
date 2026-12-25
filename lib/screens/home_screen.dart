import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:train/core/app_assets.dart';
import 'package:train/core/app_colors.dart';
import 'package:train/models/post_model.dart';
import 'package:train/models/story_model.dart';
import 'package:train/widgets/create_story_card.dart';
import 'package:train/widgets/post_card.dart';
import 'package:train/widgets/story_card.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = '/home';

  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final TextEditingController _mindController = TextEditingController();

  static const List<StoryModel> _stories = [
    StoryModel(
      storyImage: AppAssets.story1,
      avatarImage: AppAssets.story1Avatar,
    ),
    StoryModel(
      storyImage: AppAssets.story2,
      avatarImage: AppAssets.story2Avatar,
    ),
    StoryModel(
      storyImage: AppAssets.story3,
      avatarImage: AppAssets.story3Avatar,
    ),
  ];

  static const List<PostModel> _posts = [
    PostModel(
      authorName: 'Route',
      authorAvatar: AppAssets.routeAvatar,
      timeAgo: '8h .',
      postImage: AppAssets.routePost,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 6, vsync: this);
    _tabController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _mindController.dispose();
    super.dispose();
  }

  Widget _buildSvgTab(String asset, int index, double width, double height) {
    final isActive = _tabController.index == index;
    return Tab(
      icon: SvgPicture.asset(
        asset,
        width: width,
        height: height,
        colorFilter: ColorFilter.mode(
          isActive ? AppColors.blue : AppColors.gray,
          BlendMode.srcIn,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 11,
        title: const Text(
          'Facebook',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            color: AppColors.blue,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset(AppAssets.plus, width: 26, height: 26),
          ),
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset(AppAssets.search, width: 22, height: 22),
          ),
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset(AppAssets.messenger, width: 22, height: 22),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: AppColors.blue,
          indicatorWeight: 2,
          indicatorSize: TabBarIndicatorSize.tab,
          dividerColor: AppColors.gray,
          dividerHeight: 1,
          labelPadding: EdgeInsets.zero,
          overlayColor: const WidgetStatePropertyAll(Colors.transparent),
          tabs: [
            _buildSvgTab(AppAssets.homeTab, 0, 24, 25),
            _buildSvgTab(AppAssets.watchTab, 1, 30, 25.5),
            _buildSvgTab(AppAssets.storeTab, 2, 26, 26),
            _buildSvgTab(AppAssets.profileTab, 3, 30, 30),
            _buildSvgTab(AppAssets.notificationTab, 4, 28, 28),
            const Tab(
              icon: CircleAvatar(
                radius: 15.5,
                backgroundColor: AppColors.lightGray,
                backgroundImage: AssetImage(AppAssets.userAvatarSmall),
              ),
            ),
          ],
        ),
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 14),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 21.5,
                  backgroundColor: AppColors.lightGray,
                  backgroundImage: AssetImage(AppAssets.userAvatar),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _mindController,
                    cursorColor: AppColors.blue,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: AppColors.black,
                    ),
                    decoration: const InputDecoration(
                      hintText: 'What\u2019s in Your Mind?',
                      hintStyle: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AppColors.gray,
                      ),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: SvgPicture.asset(
                    AppAssets.photos,
                    width: 28,
                    height: 28,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 2, thickness: 1.5, color: AppColors.gray),
          SizedBox(
            height: 210,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 16),
              itemCount: _stories.length + 1,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                if (index == 0) {
                  return const CreateStoryCard();
                }
                return StoryCard(story: _stories[index - 1]);
              },
            ),
          ),
          const Divider(height: 2, thickness: 1.5, color: AppColors.gray),
          for (final post in _posts) PostCard(post: post),
        ],
      ),
    );
  }
}
