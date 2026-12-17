import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import 'custom_text.dart';

class PostCard extends StatefulWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.date,
    required this.postContent,
    required this.numOfLikes,
    this.comments = 0,
    this.shares = 0,
    this.imageUrl,
    this.profileImageUrl,
    this.onLike,
    this.isliked = false,
  });

  final String userName;
  final String date;
  final String postContent;
  final int numOfLikes;
  final int comments;
  final int shares;
  final String? imageUrl;
  final String? profileImageUrl;
  final VoidCallback? onLike;
  final bool isliked;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool _liked = false;

  void _toggleLike() {
    if (widget.onLike != null) {
      widget.onLike!();
    } else {
      setState(() => _liked = !_liked);
    }
  }

  ImageProvider? _provider(String? path) {
    if (path == null || path.isEmpty) return null;
    if (path.startsWith('http')) return NetworkImage(path);
    return AssetImage(path);
  }

  @override
  Widget build(BuildContext context) {
    final avatar = _provider(widget.profileImageUrl);
    final image = _provider(widget.imageUrl);
    final isLiked = widget.onLike != null ? widget.isliked : _liked;
    final likes = widget.numOfLikes + (widget.onLike == null && _liked ? 1 : 0);

    return Card(
      margin: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      color: AppColors.white,
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 20.r,
                  backgroundColor: AppColors.lightGrey,
                  backgroundImage: avatar,
                  child: avatar == null ? const Icon(Icons.person, color: AppColors.grey) : null,
                ),
                SizedBox(width: 10.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: widget.userName,
                      fontWeight: FontWeight.bold,
                    ),
                    CustomText(
                      text: widget.date,
                      fontSize: 13,
                      color: AppColors.grey,
                    ),
                  ],
                ),
                const Spacer(),
                const Icon(Icons.more_horiz, color: AppColors.grey),
              ],
            ),
            SizedBox(height: 10.h),
            CustomText(text: widget.postContent),
            SizedBox(height: 10.h),
            if (image != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: Image(
                  image: image,
                  width: double.infinity,
                  height: 200.h,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: double.infinity,
                      height: 200.h,
                      color: AppColors.lightGrey,
                      alignment: Alignment.center,
                      child: const CustomText(
                        text: 'Post image',
                        color: AppColors.grey,
                      ),
                    );
                  },
                ),
              ),
            SizedBox(height: 10.h),
            Row(
              children: [
                const Icon(
                  Icons.thumb_up,
                  color: AppColors.facebookBlue,
                  size: 18,
                ),
                SizedBox(width: 4.w),
                CustomText(text: '$likes'),
                const Spacer(),
                CustomText(
                  text: '${widget.comments} Comments   ${widget.shares} Shares',
                  fontSize: 13,
                  color: AppColors.grey,
                ),
              ],
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _ActionButton(
                  icon: isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                  label: 'Like',
                  onTap: _toggleLike,
                  isActive: isLiked,
                ),
                _ActionButton(
                  icon: Icons.comment_outlined,
                  label: 'Comment',
                  onTap: () {},
                ),
                _ActionButton(
                  icon: Icons.share_outlined,
                  label: 'Share',
                  onTap: () {},
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: AppColors.lightGrey,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: const CustomText(
                text: 'Write a comment...',
                color: AppColors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isActive = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final color = isActive ? AppColors.facebookBlue : AppColors.grey;
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          SizedBox(width: 6.w),
          CustomText(text: label, color: color),
        ],
      ),
    );
  }
}