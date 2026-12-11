import 'package:flutter/material.dart';
import '../widgets/custom_info.dart';
import 'detail_screen.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<Map<String, String>> notifications = [
    {
      'name': 'Karl Miranda',
      'post': 'Flutter Post',
      'message': 'received 10 likes',
      'image': 'asset/images/meprofile.jpg',
    },
    {
      'name': 'Roben Juanatas',
      'post': 'Holiday Post',
      'message': 'received 20 likes',
      'image': 'https://i.pravatar.cc/100?img=3',
    },
    {
      'name': 'Chris Robles',
      'post': 'Programming Tips',
      'message': 'shared a new update',
      'image': '',
    },
    {
      'name': 'Mary Cruz',
      'post': 'Daily Blog',
      'message': 'commented on a post',
      'image': 'https://i.pravatar.cc/100?img=5',
    },
    {
      'name': 'John Reyes',
      'post': 'Travel Post',
      'message': 'received 5 comments',
      'image': '',
    },
    {
      'name': 'Lisa Santos',
      'post': 'Food Post',
      'message': 'received 15 likes',
      'image': 'https://i.pravatar.cc/100?img=9',
    },
    {
      'name': 'Angel Garcia',
      'post': 'Profile Picture',
      'message': 'liked your photo',
      'image': 'https://i.pravatar.cc/100?img=10',
    },
    {
      'name': 'Miguel Torres',
      'post': 'Flutter Project',
      'message': 'commented: Nice work!',
      'image': 'https://i.pravatar.cc/100?img=11',
    },
    {
      'name': 'Sofia Lim',
      'post': 'Your Profile',
      'message': 'started following you',
      'image': 'https://i.pravatar.cc/100?img=12',
    },
    {
      'name': 'Daniel Flores',
      'post': 'Travel Post',
      'message': 'shared your post',
      'image': 'https://i.pravatar.cc/100?img=13',
    },
    {
      'name': 'Andrea Reyes',
      'post': 'School Activities',
      'message': 'received 8 likes',
      'image': 'https://i.pravatar.cc/100?img=14',
    },
    {
      'name': 'Joshua Tan',
      'post': 'Mobile Programming',
      'message': 'commented on your post',
      'image': 'https://i.pravatar.cc/100?img=15',
    },
    {
      'name': 'Patricia Gomez',
      'post': 'Your Profile',
      'message': 'started following you',
      'image': 'https://i.pravatar.cc/100?img=16',
    },
    {
      'name': 'Kevin Cruz',
      'post': 'Group Project',
      'message': 'mentioned you in a comment',
      'image': 'https://i.pravatar.cc/100?img=17',
    },
    {
      'name': 'Nicole Ramos',
      'post': 'Weekend Memories',
      'message': 'loved your photo',
      'image': 'https://i.pravatar.cc/100?img=18',
    },
    {
      'name': 'Ethan David',
      'post': 'Flutter Development',
      'message': 'shared a new update',
      'image': 'https://i.pravatar.cc/100?img=19',
    },
    {
      'name': 'Hannah Lee',
      'post': 'Class Activities',
      'message': 'tagged you in a post',
      'image': 'https://i.pravatar.cc/100?img=20',
    },
    {
      'name': 'Marco Villanueva',
      'post': 'Programming Tips',
      'message': 'received 12 likes',
      'image': 'https://i.pravatar.cc/100?img=21',
    },
    {
      'name': 'Bianca Mendoza',
      'post': 'Profile Update',
      'message': 'commented: Congratulations!',
      'image': 'https://i.pravatar.cc/100?img=22',
    },
    {
      'name': 'Gabriel Santos',
      'post': 'New Post',
      'message': 'started following you',
      'image': 'https://i.pravatar.cc/100?img=23',
    },
  ];

  bool _isNetworkImage(String path) =>
      path.startsWith('http://') || path.startsWith('https://');

  Widget _notificationAvatar(String path) {
    if (path.trim().isEmpty) {
      return const CircleAvatar(child: Icon(Icons.person));
    }

    return CircleAvatar(
      backgroundColor: Colors.grey.shade200,
      child: ClipOval(
        child: _isNetworkImage(path)
            ? Image.network(
                path,
                width: 44,
                height: 44,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(Icons.person),
              )
            : Image.asset(
                path,
                width: 44,
                height: 44,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(Icons.person),
              ),
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: notifications.length,
      separatorBuilder: (_, __) => const Divider(height: 1),

      itemBuilder: (context, index) {
        final item = notifications[index];

        final name = item['name'] ?? 'Unknown';
        final post = item['post'] ?? 'Post';
        final description = item['message'] ?? '';

        final profileImageUrl = item['image'] ?? '';

        final date = item['date'] ?? 'Today';

        final numOfLikes =
            int.tryParse(item['numOfLikes'] ?? '') ?? 0;

        final postImageUrl = item['postImage'] ?? '';

        return CustomInformation(
          name: name,
          post: post,
          description: description,
          date: date,
          profileImageUrl: profileImageUrl,

          // CLICK NOTIFICATION TO OPEN DETAIL SCREEN
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: name,
                  postContent: description,
                  date: date,
                  numOfLikes: numOfLikes,
                  imageUrl: postImageUrl,
                  profileImageUrl: profileImageUrl,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
