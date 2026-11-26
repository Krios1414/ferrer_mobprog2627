import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

// The newsfeed: a list of two posts.
// TODO: Post 1 is YOUR post. Replace 'Your Name' with your own name
// and write your own post text.
// TODO: Post 2 is by a CLASSMATE you pick. Replace "Classmate's Name"
// with their name and write their post text.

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
  final List<Post> _posts = [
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
