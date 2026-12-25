class StoryModel {
  final String storyImage;
  final String avatarImage;
  final bool isCreateStory;

  const StoryModel({
    required this.storyImage,
    required this.avatarImage,
    this.isCreateStory = false,
  });
}
