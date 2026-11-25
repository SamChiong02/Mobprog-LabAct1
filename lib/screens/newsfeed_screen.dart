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
    this.iconavatar,
    this.isliked =false,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final String? imageAsset;
  final String? iconavatar;
  bool isliked;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<Post> _posts = [
    Post(
      authorName: 'Sam Chiong',
      date: 'October 11',
      text: 'Kamusta!',
      likes: 100,
      imageAsset: "",
      iconavatar: "assets/icons/tiger.jpg",
    ),
    Post(
      authorName: "Jacho Aberin",
      date: 'December 2',
      text: 'Kicking off the holiday season!',
      likes: 200,
      // TODO: Add an image file named post_image.png to assets/images/,
      // or change this path to your own image. If the file is missing,
      // the card shows a grey placeholder instead of crashing.
      imageAsset: 'assets/images/santa.jpg',
    ),
  ];

  void _likePost(int index) {
    setState(() {
      final post = _posts[index];
      post.isliked = !post.isliked;
      post.likes += post.isliked ? 1 : -1; 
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
          isliked: post.isliked,
          imageAsset: post.imageAsset,
          iconavatar:post.iconavatar,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
