import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

// The newsfeed: a list of ten posts.
// TODO: Post 1 is YOUR post. Replace 'Your Name' with your own name
// and write your own post text.
// TODO: Post 2 is by a CLASSMATE you pick. Replace "Classmate's Name"
// with their name and write their post text.

// LABACT2 Enhancement 1: Each post has its own values and required date;
// imageAsset is optional, so posts can show an image or no image.
class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.imageAsset,
    this.avatarAsset,
    this.isLiked = false,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final String? imageAsset;
  final String? avatarAsset;
  bool isLiked;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  // The list builder below displays these posts in a scrollable feed.
  final List<Post> _posts = [
    // LABACT3 Enhancement 1: Profile name customized and image sources
    // accept asset paths or network URLs, with empty values as fallbacks.
    Post(
      authorName: 'Bernadette Ferrer',
      date: 'October 11',
      text: 'Hello everyone this is my first post in this app',
      likes: 100,
      imageAsset: null,
      // Uses the default person icon for this post.
      avatarAsset: 'assets/images/pfp.jpg',
    ),
    Post(
      authorName: "Noreen Moreno",
      date: 'December 2',
      text: 'Hiking is the best way to enjoy nature',
      likes: 200,
      // TODO: Add an image file named post_image.png to assets/images/,
      // or change this path to your own image. If the file is missing,
      // the card shows a grey placeholder instead of crashing.
      imageAsset: 'assets/images/nmore.jpg',
      // Uses the available asset as the profile image.
      avatarAsset: 'assets/images/pfp2.jpg',
    ),

    Post(
      authorName: 'Tambay Pro',
      date: 'December 3',
      text: 'Enjoyed a relaxing walk in the park today',
      likes: 34,
      imageAsset: 'assets/images/post3.jpg',
      avatarAsset: 'assets/images/pfp3.jpg',
    ),
    Post(
      authorName: 'Marites Mode',
      date: 'December 4',
      text: 'Trying a new recipe for dinner tonight',
      likes: 27,
      imageAsset: 'assets/images/post4.jpg',
      avatarAsset: 'assets/images/pfp4.jpg',
    ),
    Post(
      authorName: 'Chika Master',
      date: 'December 5',
      text: 'A little progress every day adds up',
      likes: 51,
      imageAsset: 'assets/images/post5.jpg',
      avatarAsset: 'assets/images/pfp5.jpg',
    ),
    Post(
      authorName: 'Puyat Gamer',
      date: 'December 6',
      text: 'Spent the afternoon catching up with friends',
      likes: 42,
      imageAsset: 'assets/images/post6.jpg',
      avatarAsset: 'assets/images/pfp6.jpg',
    ),
    Post(
      authorName: 'Sana All',
      date: 'December 7',
      text: 'Listening to my favorite songs on repeat',
      likes: 19,
      avatarAsset: 'assets/images/pfp7.jpg',
    ),
    Post(
      authorName: 'Load Please',
      date: 'December 8',
      text: 'Looking forward to a fresh start this week',
      likes: 63,
      avatarAsset: 'assets/images/pfp8.jpg',
    ),
    Post(
      authorName: 'Gala Expert',
      date: 'December 9',
      text: 'Found a new book that I cannot put down',
      likes: 38,
      avatarAsset: 'assets/images/pfp9.jpg',
    ),
    Post(
      authorName: 'Lowbat Lagi',
      date: 'December 10',
      text: 'Taking some time to enjoy the little things',
      likes: 46,
      avatarAsset: 'assets/images/pfp10.jpg',
    ),
  ];

  void _likePost(int index) {
    setState(() {
      final post = _posts[index];
      if (post.isLiked) {
        post.likes -= 1;
      } else {
        post.likes += 1;
      }
      post.isLiked = !post.isLiked;
    });
  }

  @override
  Widget build(BuildContext context) {
    // LABACT2 Enhancement 1: Build one card for every post in the data list.
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          isLiked: post.isLiked,
          imageAsset: post.imageAsset,
          // Passes the optional profile image to the card.
          avatarAsset: post.avatarAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
