
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_font.dart';

class DetailScreen extends StatefulWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;

  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.imageUrl = '',
    this.profileImageUrl = '',
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int likes;
  bool isLiked = false;

  @override
  void initState() {
    super.initState();
    likes = widget.numOfLikes;
  }

  bool _isNetworkImage(String path) {
    return path.startsWith('http://') ||
        path.startsWith('https://');
  }

  Widget _avatarFallback() {
    return Container(
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: Icon(
        Icons.person,
        color: Colors.grey,
        size: 35.sp,
      ),
    );
  }

  Widget _profileAvatar() {
    final path = widget.profileImageUrl.trim();

    if (path.isEmpty) {
      return CircleAvatar(
        radius: 25.r,
        child: const Icon(Icons.person),
      );
    }

    final image = _isNetworkImage(path)
        ? Image.network(
            path,
            width: 50.r,
            height: 50.r,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => _avatarFallback(),
          )
        : Image.asset(
            path,
            width: 50.r,
            height: 50.r,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => _avatarFallback(),
          );

    return CircleAvatar(
      radius: 25.r,
      backgroundColor: Colors.grey.shade200,
      child: ClipOval(
        child: SizedBox(
          width: 50.r,
          height: 50.r,
          child: image,
        ),
      ),
    );
  }

  Widget _postImageFallback() {
    return Container(
      width: double.infinity,
      height: 280.h,
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: Icon(
        Icons.broken_image,
        size: 50.sp,
        color: Colors.grey,
      ),
    );
  }

  Widget _postImage() {
    final path = widget.imageUrl.trim();

    if (path.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      width: double.infinity,
      height: 280.h,
      child: _isNetworkImage(path)
          ? Image.network(
              path,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _postImageFallback(),
            )
          : Image.asset(
              path,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _postImageFallback(),
            ),
    );
  }

  void _toggleLike() {
    setState(() {
      isLiked = !isLiked;
      likes += isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: CustomFont(
          text: widget.userName,
          fontSize: 20.sp,
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // POST IMAGE
              if (widget.imageUrl.trim().isNotEmpty)
                _postImage(),

              SizedBox(height: 20.h),

              // USER INFORMATION
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Row(
                  children: [
                    _profileAvatar(),

                    SizedBox(width: 12.w),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomFont(
                            text: widget.userName,
                            fontSize: 17.sp,
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),

                          Row(
                            children: [
                              CustomFont(
                                text: widget.date,
                                fontSize: 13.sp,
                                color: Colors.grey,
                              ),

                              SizedBox(width: 5.w),

                              Icon(
                                Icons.public,
                                color: Colors.grey,
                                size: 15.sp,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    Icon(
                      Icons.more_horiz,
                      color: Colors.grey,
                      size: 22.sp,
                    ),
                  ],
                ),
              ),

              SizedBox(height: 25.h),

              // POST DESCRIPTION
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: CustomFont(
                  text: widget.postContent,
                  fontSize: 18.sp,
                  color: Colors.black,
                ),
              ),

              SizedBox(height: 30.h),

              const Divider(),

              // INTERACTIVE BUTTONS
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [

                    TextButton.icon(
                      onPressed: _toggleLike,
                      icon: Icon(
                        Icons.thumb_up,
                        color: isLiked
                            ? FB_PRIMARY
                            : FB_DARK_PRIMARY,
                      ),
                      label: CustomFont(
                        text: '$likes',
                        fontSize: 13.sp,
                        color: FB_DARK_PRIMARY,
                      ),
                    ),

                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.comment,
                        color: FB_DARK_PRIMARY,
                      ),
                      label: CustomFont(
                        text: 'Comment',
                        fontSize: 13.sp,
                        color: FB_DARK_PRIMARY,
                      ),
                    ),

                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.share,
                        color: FB_DARK_PRIMARY,
                      ),
                      label: CustomFont(
                        text: 'Share',
                        fontSize: 13.sp,
                        color: FB_DARK_PRIMARY,
                      ),
                    ),

                  ],
                ),
              ),

              const Divider(),

            ],
          ),
        ),
      ),
    );
  }
}
