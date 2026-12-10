import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/post_card.dart';
import '../widgets/custom_text.dart';

import '../constants.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // LABACT3 Enhancement 1: Customized profile identity.
  static const String _profileName = 'Bernadette Ferrer';
  static const String _profileImage = 'assets/images/pfp.jpg';
  static const String _coverImage = 'https://picsum.photos/id/1018/800/400';

  // LABACT3 Enhancement: Profile wall posts keep their like state in the
  // screen so tapping Like updates the count and selected button state.
  final List<_ProfilePost> _profilePosts = [
    _ProfilePost(
      text: 'Kamusta! Welcome to my profile.',
      date: 'October 11',
      likes: 100,
    ),
    _ProfilePost(
      text: 'Exploring Flutter network images and custom widgets!',
      date: 'October 11',
      likes: 100,
      imageSource: 'https://picsum.photos/id/237/600/400',
    ),
    _ProfilePost(
      text: 'Enjoying a local photo from my gallery.',
      date: 'October 11',
      likes: 100,
      imageSource: 'assets/images/post6.jpg',
    ),
    // Exactly five additional profile posts; text and photo posts alternate.
    _ProfilePost(
      text: 'A little sunshine, a slower day, and time to recharge.',
      date: 'December 6',
      likes: 42,
    ),
    _ProfilePost(
      text: 'Vacay today with a beautiful view. Needed this getaway!',
      date: 'December 7',
      likes: 86,
      imageSource: 'assets/images/post3.jpg',
    ),
    _ProfilePost(
      text: 'Grateful for good food and even better company.',
      date: 'December 8',
      likes: 57,
    ),
    _ProfilePost(
      text: 'More vacation memories to keep forever.',
      date: 'December 9',
      likes: 103,
      imageSource: 'assets/images/post4.jpg',
    ),
    _ProfilePost(
      text: 'Back home, already planning the next adventure!',
      date: 'December 10',
      likes: 64,
    ),
  ];

  void _togglePostLike(int index) {
    setState(() {
      final post = _profilePosts[index];
      post.isLiked = !post.isLiked;
      post.likes += post.isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      image: const DecorationImage(
                        image: NetworkImage(_coverImage),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -58,
                    left: ScreenUtil().setWidth(20),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        CircleAvatar(
                          radius: 58,
                          backgroundImage: _profileImage.startsWith('http')
                              ? NetworkImage(_profileImage)
                              : AssetImage(_profileImage),
                          backgroundColor: Colors.grey[300],
                        ),
                        Positioned(
                          bottom: 8,
                          right: 8,
                          child: CircleAvatar(
                            radius: 15,
                            backgroundColor: Colors.grey[300],
                            child: const Icon(
                              Icons.camera_alt,
                              size: 16,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(55)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: _profileName,
                      fontWeight: FontWeight.bold,
                      fontSize: ScreenUtil().setSp(20),
                      color: Colors.black,
                    ),
                    SizedBox(height: ScreenUtil().setHeight(5)),
                    Row(
                      children: [
                        CustomText(
                          text: '850',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'followers',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        Icon(
                          Icons.circle,
                          size: ScreenUtil().setSp(5),
                          color: Colors.grey,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(5)),
                        CustomText(
                          text: '320',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomText(
                          text: 'following',
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.grey,
                          fontWeight: FontWeight.w100,
                        ),
                      ],
                    ),
                    SizedBox(height: ScreenUtil().setHeight(10)),
                    Row(
                      children: [
                        CustomButton(buttonName: 'Follow', onPressed: () {}),
                        SizedBox(width: ScreenUtil().setWidth(10)),
                        CustomButton(
                          buttonName: 'Message',
                          onPressed: () {},
                          buttonType: 'outlined',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              TabBar(
                indicatorColor: AppColors.facebookBlue,
                tabs: [
                  Tab(
                    child: CustomText(
                      text: 'Posts',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'About',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                  Tab(
                    child: CustomText(
                      text: 'Photos',
                      fontSize: ScreenUtil().setSp(15),
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: ScreenUtil().setHeight(2000),
                child: TabBarView(children: [_posts(), _about(), _photos()]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _posts() {
    // LABACT3 Enhancement 3: The profile wall reuses NewsFeedCard,
    // formerly used in the newsfeed, for profile posts.
    return Column(
      children: List<Widget>.generate(_profilePosts.length, (index) {
        final post = _profilePosts[index];
        return NewsFeedCard(
          key: ValueKey('profile-post-$index'),
          authorName: _profileName,
          text: post.text,
          likes: post.likes,
          isLiked: post.isLiked,
          date: post.date,
          imageAsset: post.imageSource,
          avatarAsset: _profileImage,
          onLike: () => _togglePostLike(index),
        );
      }),
    );
  }

  Widget _about() {
    // LABACT3 Enhancement 4: Personal About tab based on my profile.
    return Column(
      children: [
        CustomInformation(
          name: 'Works',
          post: 'Student at National University',
          description: 'BSIT - Mobile and Web Applications',
          imageUrl: 'assets/images/nu.png',
        ),
        CustomInformation(
          name: 'Graduated',
          post: 'National University',
          description: 'BSIT MWA',
          imageUrl: 'assets/images/nu.png',
        ),
        CustomInformation(
          name: 'In a relationship',
          post: 'Manila',
          description: 'since 2026',
          icon: Icon(Icons.favorite, size: ScreenUtil().setSp(35)),
        ),
      ],
    );
  }

  Widget _photos() {
    // LABACT3 Enhancement 5: Use GridView.builder from the widgets library
    // to create the Photos tab in a responsive two-column gallery.
    const photoSources = <String>[
      'https://picsum.photos/id/237/400/400',
      'assets/images/post5.jpg',
      'https://picsum.photos/id/1074/400/400',
      'assets/images/post7.jpg',
      'assets/images/post2.jpg',
      'assets/images/post4.jpg',
    ];

    return GridView.builder(
      primary: false,
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: photoSources.length,
      itemBuilder: (context, index) {
        final source = photoSources[index];
        final isNetworkImage =
            source.startsWith('http://') || source.startsWith('https://');

        return ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: isNetworkImage
              ? Image.network(
                  source,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      _photoFallback(),
                )
              : Image.asset(
                  source,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      _photoFallback(),
                ),
        );
      },
    );
  }

  Widget _photoFallback() {
    return Container(
      color: AppColors.lightGrey,
      alignment: Alignment.center,
      child: const Icon(Icons.broken_image_outlined, color: AppColors.grey),
    );
  }
}

class _ProfilePost {
  _ProfilePost({
    required this.text,
    required this.date,
    required this.likes,
    this.imageSource,
  });

  final String text;
  final String date;
  final String? imageSource;
  int likes;
  bool isLiked = false;
}
