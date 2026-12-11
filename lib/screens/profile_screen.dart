import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_info.dart';
import '../widgets/custom_text.dart';
import '../widgets/post_card.dart';
import 'detail_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Change these values to customize your profile.
  final String profileName = 'Karl Richard Miranda';
  final String profileImageUrl = 'asset/images/meprofile.jpg';
  final String coverImageUrl = 'https://picsum.photos/id/1018/1000/400';
  final int followers = 520;
  final int following = 410;

  final List<String> photoUrls = const [
    'https://picsum.photos/id/1011/400/400',
    'https://picsum.photos/id/1015/400/400',
    'https://picsum.photos/id/1016/400/400',
    'https://picsum.photos/id/1025/400/400',
    'https://picsum.photos/id/1035/400/400',
    'https://picsum.photos/id/1040/400/400',
    'https://picsum.photos/id/1043/400/400',
    'https://picsum.photos/id/1050/400/400',
    'https://picsum.photos/id/1060/400/400',
  ];

  bool _isNetworkImage(String path) =>
      path.startsWith('http://') || path.startsWith('https://');

  Widget _profilePicture() {
    return CircleAvatar(
      radius: 50.r,
      backgroundColor: Colors.white,
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          ClipOval(
            child: Image.asset(
              profileImageUrl,
              width: 92.r,
              height: 92.r,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                width: 92.r,
                height: 92.r,
                color: Colors.grey.shade200,
                alignment: Alignment.center,
                child: Icon(Icons.person, size: 48.sp, color: Colors.grey),
              ),
            ),
          ),
          CircleAvatar(
            radius: 15.r,
            backgroundColor: Colors.grey.shade300,
            child: Icon(Icons.camera_alt, size: 16.sp, color: Colors.black),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Cover image and overlapping profile photo (professor layout).
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      height: 200.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        image: DecorationImage(
                          image: NetworkImage(coverImageUrl),
                          fit: BoxFit.cover,
                          onError: (_, __) {},
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -50.h,
                      left: 20.w,
                      child: _profilePicture(),
                    ),
                  ],
                ),
                SizedBox(height: 55.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: profileName,
                        fontWeight: FontWeight.bold,
                        fontSize: 20.sp,
                        color: Colors.black,
                      ),
                      SizedBox(height: 5.h),
                      Row(
                        children: [
                          CustomInfo(
                            title: 'Followers',
                            value: '$followers',
                          ),
                          SizedBox(width: 20.w),
                          CustomInfo(
                            title: 'Following',
                            value: '$following',
                          ),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      Row(
                        children: [
                          Expanded(
                            child: CustomButton(
                              text: 'Follow',
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Follow tapped')),
                                );
                              },
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Expanded(
                            child: CustomButton(
                              text: 'Message',
                              outlined: true,
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Message tapped')),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 10.h),
                TabBar(
                  indicatorColor: FB_DARK_PRIMARY,
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.grey,
                  tabs: [
                    Tab(child: CustomText(text: 'Posts', fontSize: 15.sp, color: Colors.black)),
                    Tab(child: CustomText(text: 'About', fontSize: 15.sp, color: Colors.black)),
                    Tab(child: CustomText(text: 'Photos', fontSize: 15.sp, color: Colors.black)),
                  ],
                ),
                SizedBox(
                  height: 620.h,
                  child: TabBarView(
                    children: [
                      _posts(),
                      _about(),
                      _photos(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Reuse the existing post widget for profile wall posts.
  Widget _posts() {
    return ListView(
      padding: EdgeInsets.only(top: 8.h, bottom: 12.h),
      children: [

        PostCard(
          userName: profileName,
          postContent:
              'Kamusta! Working on my Mobile Programming project.',
          numOfLikes: 100,
          date: 'Today',
          hasImage: true,
          imageUrl: 'https://picsum.photos/id/237/600/400',
          profileImageUrl: profileImageUrl,

          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: profileName,
                  postContent:
                      'Kamusta! Working on my Mobile Programming project.',
                  numOfLikes: 100,
                  date: 'Today',
                  imageUrl:
                      'https://picsum.photos/id/237/600/400',
                  profileImageUrl: profileImageUrl,
                ),
              ),
            );
          },
        ),

        PostCard(
          userName: profileName,
          postContent:
              'Exploring Flutter network images and custom widgets!',
          numOfLikes: 100,
          date: 'Yesterday',
          hasImage: true,
          imageUrl: 'https://picsum.photos/id/1011/600/400',
          profileImageUrl: profileImageUrl,

          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: profileName,
                  postContent:
                      'Exploring Flutter network images and custom widgets!',
                  numOfLikes: 100,
                  date: 'Yesterday',
                  imageUrl:
                      'https://picsum.photos/id/1011/600/400',
                  profileImageUrl: profileImageUrl,
                ),
              ),
            );
          },
        ),

        PostCard(
          userName: profileName,
          postContent:
              'Testing local asset image in PostCard.',
          numOfLikes: 100,
          date: 'October 11',
          hasImage: true,
          imageUrl: 'asset/images/meprofile.jpg',
          profileImageUrl: profileImageUrl,

          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: profileName,
                  postContent:
                      'Testing local asset image in PostCard.',
                  numOfLikes: 100,
                  date: 'October 11',
                  imageUrl: 'asset/images/meprofile.jpg',
                  profileImageUrl: profileImageUrl,
                ),
              ),
            );
          },
        ),

      ],
    );
  }


  // About information follows the professor's CustomInformation pattern.
  Widget _about() {
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      children: const [
        AboutInformation(
          name: 'Works',
          post: 'Student',
          description: 'Learning and building mobile applications.',
          icon: Icons.work_outline,
        ),
        Divider(),
        AboutInformation(
          name: 'Graduated',
          post: 'National University',
          description: 'BSIT Student',
          icon: Icons.school,
        ),
        Divider(),
        AboutInformation(
          name: 'Location',
          post: 'Philippines',
          description: 'Based in the Philippines.',
          icon: Icons.location_on,
        ),
        Divider(),
        AboutInformation(
          name: 'Interests',
          post: 'Flutter and Mobile App Development',
          description: 'Interested in UI design and reusable widgets.',
          icon: Icons.code,
        ),
      ],
    );
  }

  // Photos tab uses GridView, as required by Enhancement 5.
  Widget _photos() {
    return GridView.count(
      primary: false,
      padding: EdgeInsets.all(12.w),
      crossAxisCount: 2,
      crossAxisSpacing: 10.w,
      mainAxisSpacing: 10.h,
      children: [
        for (final photo in photoUrls)
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: _isNetworkImage(photo)
                ? Image.network(
                    photo,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: Colors.grey.shade200,
                      child: const Icon(Icons.broken_image, color: Colors.grey),
                    ),
                  )
                : Image.asset(
                    photo,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: Colors.grey.shade200,
                      child: const Icon(Icons.broken_image, color: Colors.grey),
                    ),
                  ),
          ),
      ],
    );
  }
}
