import '../widgets/custom_info.dart';
import 'package:flutter/material.dart';
import '../constants.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationData {
  const NotificationData(this.name, this.post, this.description,
      [this.imageUrl = '']);

  final String name;
  final String post;
  final String description;
  final String imageUrl;
}

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final List<NotificationData> _notifications = const [
    NotificationData('Sam Chiong', 'a photo', 'Check out my new pic',
        'assets/icons/tiger.jpg'),
    NotificationData('Jacho Aberin', 'a status', 'Kicking off the holidays',
        'https://picsum.photos/id/1060/200/200'),
    NotificationData('Sam Chiong', 'a status', 'Kamusta everyone!'),
    NotificationData('Jacho Aberin', 'a photo', 'Santa came early'),
    NotificationData('Sam Chiong', 'a story', 'Rainy day in QC'),
    NotificationData('Jacho Aberin', 'a status', 'Study group tonight?'),
    NotificationData('Sam Chiong', 'a photo', 'Finished my Flutter lab'),
    NotificationData('Jacho Aberin', 'a story', 'Coffee break'),
    NotificationData('Sam Chiong', 'a status', 'Midterms are over'),
    NotificationData('Jacho Aberin', 'a photo', 'My desk setup'),
    NotificationData('Sam Chiong', 'a story', 'Late night coding'),
    NotificationData('Jacho Aberin', 'a status', 'Playlist for coding'),
    NotificationData('Sam Chiong', 'a photo', 'Campus sunset'),
    NotificationData('Jacho Aberin', 'a status', 'Need food suggestions'),
    NotificationData('Sam Chiong', 'a story', 'Weekend plans'),
    NotificationData('Jacho Aberin', 'a photo', 'Christmas lights'),
    NotificationData('Sam Chiong', 'a status', 'Thankful for friends'),
    NotificationData('Jacho Aberin', 'a story', 'Mall trip'),
    NotificationData('Sam Chiong', 'a photo', 'Throwback picture'),
    NotificationData('Jacho Aberin', 'a status', 'Break is near!'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: _notifications.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final item = _notifications[index];
          return CustomInformation(
            name: item.name,
            post: 'Posted: ${item.post}',
            description: item.description,
            imageUrl: avatarFor(item.name),
          );
        },
      ),
    );
  }
}