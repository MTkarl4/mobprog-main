import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Reusable post card. It accepts both network URLs and local asset paths.
class PostCard extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? imageUrl;
  final String? profileImageUrl;
  final VoidCallback? onTap;

  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.hasImage = false,
    this.imageUrl,
    this.profileImageUrl,
    this.onTap,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

/// Backwards-compatible name used by the original newsfeed screen.
typedef NewsFeedCard = PostCard;

class _PostCardState extends State<PostCard> {
  late int likes;
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;
  }

  bool _isNetworkImage(String? path) {
    return path != null &&
        (path.startsWith('http://') || path.startsWith('https://'));
  }

  Widget _fallback({double size = 48}) {
    return Container(
      width: size,
      height: size,
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: Icon(Icons.person, color: Colors.grey, size: size * 0.65),
    );
  }

  Widget _profileAvatar() {
    final path = widget.profileImageUrl;
    if (path == null || path.trim().isEmpty) {
      return CircleAvatar(radius: 22.r, child: const Icon(Icons.person));
    }

    return CircleAvatar(
      radius: 22.r,
      backgroundColor: Colors.grey.shade200,
      child: ClipOval(
        child: _isNetworkImage(path)
            ? Image.network(
                path,
                width: 44.r,
                height: 44.r,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _fallback(size: 44.r),
              )
            : Image.asset(
                path,
                width: 44.r,
                height: 44.r,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => _fallback(size: 44.r),
              ),
      ),
    );
  }

  Widget _postImage() {
    final path = widget.imageUrl;
    if (path == null || path.trim().isEmpty) {
      return _fallback(size: 120.h);
    }

    return _isNetworkImage(path)
        ? Image.network(
            path,
            width: double.infinity,
            height: 210.h,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => _fallback(size: 120.h),
          )
        : Image.asset(
            path,
            width: double.infinity,
            height: 210.h,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => _fallback(size: 120.h),
          );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Card(
      margin: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _profileAvatar(),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.userName,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14.sp,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            widget.date,
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 11.sp,
                            ),
                          ),
                          SizedBox(width: 5.w),
                          Icon(Icons.public, size: 13.sp, color: Colors.grey),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz, color: Colors.grey),
              ],
            ),
            SizedBox(height: 12.h),
            Text(widget.postContent, style: TextStyle(fontSize: 13.sp)),
            SizedBox(height: 8.h),
            const Text('#hashtag', style: TextStyle(color: Colors.blue)),
            SizedBox(height: 10.h),
            if (widget.hasImage)
              ClipRRect(
                borderRadius: BorderRadius.circular(6.r),
                child: SizedBox(
                  width: double.infinity,
                  height: 210.h,
                  child: _postImage(),
                ),
              ),
            SizedBox(height: 10.h),
            Row(
              children: [
                const Icon(Icons.thumb_up, color: Colors.blue, size: 17),
                const Icon(Icons.favorite, color: Colors.red, size: 17),
                SizedBox(width: 5.w),
                Text('$likes', style: const TextStyle(color: Colors.grey)),
                const Spacer(),
                const Text(
                  '42 Comments 5 Shares',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
            const Divider(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      isLiked = !isLiked;
                      likes += isLiked ? 1 : -1;
                    });
                  },
                  icon: Icon(
                    Icons.thumb_up,
                    color: isLiked ? Colors.blue : Colors.grey,
                  ),
                  label: Text(
                    'Like',
                    style: TextStyle(
                      color: isLiked ? Colors.blue : Colors.grey,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.comment_outlined, color: Colors.grey),
                  label: const Text(
                    'Comment',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share_outlined, color: Colors.grey),
                  label: const Text(
                    'Share',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),
            const Divider(height: 10),
            Row(
              children: [
                CircleAvatar(
                  radius: 17.r,
                  child: const Icon(Icons.person, size: 18),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Write a comment...',
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 8.h,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.r),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
  }
}
