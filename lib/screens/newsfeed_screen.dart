import 'package:flutter/material.dart';

import '../widgets/post_card.dart';
import 'detail_screen.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  static const List<Map<String, dynamic>> posts = [
    {
      'userName': 'Karl Miranda',
      'postContent': 'Learning Flutter is fun!',
      'likes': 120,
      'date': 'December 1',
      'hasImage': true,
      'imageUrl': 'https://picsum.photos/id/1011/800/500',
      'profileImageUrl': 'asset/images/meprofile.jpg',
    },
    {
      'userName': 'Roben Juanatas',
      'postContent': 'Finished my mobile programming task.',
      'likes': 95,
      'date': 'December 2',
      'hasImage': false,
      'imageUrl': '',
      'profileImageUrl': 'https://i.pravatar.cc/100?img=3',
    },
    {
      'userName': 'Chris Robles',
      'postContent': 'Good morning everyone.',
      'likes': 200,
      'date': 'December 3',
      'hasImage': true,
      'imageUrl': 'https://picsum.photos/id/1025/800/500',
      'profileImageUrl': '',
    },
    {
      'userName': 'Mary Cruz',
      'postContent': 'Working on our final project.',
      'likes': 155,
      'date': 'December 4',
      'hasImage': false,
      'imageUrl': '',
      'profileImageUrl': 'https://i.pravatar.cc/100?img=5',
    },
    {
      'userName': 'John Reyes',
      'postContent': 'Excited for our presentation.',
      'likes': 88,
      'date': 'December 5',
      'hasImage': true,
      'imageUrl': 'https://picsum.photos/id/1035/800/500',
      'profileImageUrl': '',
    },
    {
      'userName': 'James Dela Cruz',
      'postContent': 'Just finished learning how to create reusable widgets in Flutter. Every day is a new learning experience!',
      'likes': 143,
      'date': 'December 6',
      'hasImage': true,
      'imageUrl': 'https://picsum.photos/id/1043/800/500',
      'profileImageUrl': 'https://i.pravatar.cc/100?img=6',
    },
    {
      'userName': 'Alyssa Ramos',
      'postContent': 'Enjoying my day with friends. Creating memories that will last forever!',
      'likes': 210,
      'date': 'December 7',
      'hasImage': false,
      'imageUrl': '',
      'profileImageUrl': 'https://i.pravatar.cc/100?img=7',
    },
    {
      'userName': 'Paolo Garcia',
      'postContent': 'Our group project is finally coming together. Teamwork really makes everything easier!',
      'likes': 178,
      'date': 'December 8',
      'hasImage': true,
      'imageUrl': 'https://picsum.photos/id/1050/800/500',
      'profileImageUrl': 'https://i.pravatar.cc/100?img=8',
    },
    {
      'userName': 'Mia Santos',
      'postContent': 'Small progress is still progress. Keep learning, stay motivated, and never give up!',
      'likes': 96,
      'date': 'December 9',
      'hasImage': false,
      'imageUrl': '',
      'profileImageUrl': 'https://i.pravatar.cc/100?img=9',
    },
    {
      'userName': 'Nathan Lim',
      'postContent': 'Exploring new ideas and improving my programming skills. Looking forward to learning more about mobile app development!',
      'likes': 125,
      'date': 'December 10',
      'hasImage': true,
      'imageUrl': 'https://picsum.photos/id/1060/800/500',
      'profileImageUrl': 'https://i.pravatar.cc/100?img=10',
    },
  ];


  @override
  Widget build(BuildContext context) {
  return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];

        final userName = post['userName'] as String;
        final postContent = post['postContent'] as String;
        final date = post['date'] as String;
        final likes = post['likes'] as int;
        final hasImage = post['hasImage'] as bool;

        final imageUrl =
          (post['imageUrl'] as String?) ?? '';

        final avatarUrl =
          (post['profileImageUrl'] as String?) ?? '';

        return PostCard(
          userName: userName,
          postContent: postContent,
          numOfLikes: likes,
          date: date,
          hasImage: hasImage,
          imageUrl: imageUrl.isEmpty ? null : imageUrl,
          profileImageUrl:
            avatarUrl.isEmpty ? null : avatarUrl,

          // OPEN DETAIL SCREEN WHEN POST IS CLICKED
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailScreen(
                  userName: userName,
                  postContent: postContent,
                  date: date,
                  numOfLikes: likes,
                  imageUrl: hasImage ? imageUrl : '',
                  profileImageUrl: avatarUrl,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
