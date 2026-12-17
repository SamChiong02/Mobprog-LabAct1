import 'package:flutter/material.dart';
import '../widgets/post_card.dart';
import '../constants.dart';

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.comments = 0,
    this.shares = 0,
    this.imageAsset,
    this.iconavatar,
    this.isliked = false,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final int comments;
  final int shares;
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
      comments: 12,
      shares: 3,
      imageAsset: "",
      iconavatar: "assets/icons/tiger.jpg",
    ),
    Post(
      authorName: "Jacho Aberin",
      date: 'December 2',
      text: 'Kicking off the holiday season!',
      likes: 200,
      comments: 42,
      shares: 5,
      imageAsset: 'assets/images/santa.jpg',
    ),
    Post(
      authorName: 'Sam Chiong',
      date: 'October 15',
      text: 'Midterms are over. Time to sleep.',
      likes: 85,
      comments: 9,
      shares: 1,
      iconavatar: "assets/icons/tiger.jpg",
    ),
    Post(
      authorName: 'Jacho Aberin',
      date: 'October 20',
      text: 'Coffee first, code later.',
      likes: 64,
      comments: 6,
      shares: 0,
      imageAsset: "",
    ),
    Post(
      authorName: 'Sam Chiong',
      date: 'October 28',
      text: 'Finally finished my Flutter lab!',
      likes: 120,
      comments: 18,
      shares: 4,
      imageAsset: 'assets/images/santa.jpg',
      iconavatar: "assets/icons/tiger.jpg",
    ),
    Post(
      authorName: 'Jacho Aberin',
      date: 'November 3',
      text: 'Anyone up for a study group tonight?',
      likes: 47,
      comments: 15,
      shares: 2,
    ),
    Post(
      authorName: 'Sam Chiong',
      date: 'November 9',
      text: 'Rainy Monday in Quezon City.',
      likes: 73,
      comments: 7,
      shares: 1,
      imageAsset: "",
      iconavatar: "assets/icons/tiger.jpg",
    ),
    Post(
      authorName: 'Jacho Aberin',
      date: 'November 18',
      text: 'Sharing my favorite playlist for coding.',
      likes: 91,
      comments: 11,
      shares: 6,
    ),
    Post(
      authorName: 'Sam Chiong',
      date: 'November 25',
      text: 'Thankful for good friends and good grades.',
      likes: 156,
      comments: 22,
      shares: 3,
      imageAsset: 'assets/images/santa.jpg',
      iconavatar: "assets/icons/tiger.jpg",
    ),
    Post(
      authorName: 'Jacho Aberin',
      date: 'December 3',
      text: 'Only a few weeks until the break!',
      likes: 133,
      comments: 20,
      shares: 5,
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
        return PostCard(
          userName: post.authorName,
          date: post.date,
          shares: post.shares,
          postContent: post.text,
          numOfLikes: post.likes,
          comments: post.comments,
          isliked: post.isliked,
          imageUrl: post.imageAsset,
          profileImageUrl: avatarFor(post.authorName),
          onLike: () => _likePost(index),
        );
      },
    );
  }
}