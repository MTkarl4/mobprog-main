
import 'package:flutter/material.dart';

// FOLLOWERS AND FOLLOWING INFORMATION
class CustomInfo extends StatelessWidget {
  final String title;
  final String value;

  const CustomInfo({
    super.key,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        Text(title),
      ],
    );
  }
}

// ABOUT INFORMATION
// Renamed so CustomInformation can be used for notifications.
class AboutInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final IconData? icon;

  const AboutInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
  });

  bool get _isNetworkImage =>
      imageUrl != null &&
      (imageUrl!.startsWith('http://') ||
          imageUrl!.startsWith('https://'));

  @override
  Widget build(BuildContext context) {
    Widget leading;

    if (imageUrl != null && imageUrl!.trim().isNotEmpty) {
      leading = CircleAvatar(
        backgroundColor: Colors.grey.shade200,
        child: ClipOval(
          child: _isNetworkImage
              ? Image.network(
                  imageUrl!,
                  width: 48,
                  height: 48,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Icon(
                    icon ?? Icons.info_outline,
                    color: Colors.grey,
                  ),
                )
              : Image.asset(
                  imageUrl!,
                  width: 48,
                  height: 48,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Icon(
                    icon ?? Icons.info_outline,
                    color: Colors.grey,
                  ),
                ),
        ),
      );
    } else {
      leading = CircleAvatar(
        backgroundColor: Colors.grey.shade200,
        child: Icon(
          icon ?? Icons.info_outline,
          color: Colors.grey.shade700,
        ),
      );
    }

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: leading,
      title: Text(
        name,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text('$post\n$description'),
      isThreeLine: true,
    );
  }
}

// CLICKABLE NOTIFICATION WIDGET
class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String date;
  final String profileImageUrl;
  final VoidCallback onTap;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    required this.onTap,
    this.date = 'Today',
    this.profileImageUrl = '',
  });

  bool _isNetworkImage(String path) {
    return path.startsWith('http://') ||
        path.startsWith('https://');
  }

  Widget _fallbackAvatar() {
    return Container(
      color: Colors.grey.shade200,
      alignment: Alignment.center,
      child: const Icon(
        Icons.person,
        color: Colors.grey,
      ),
    );
  }

  Widget _profileAvatar() {
    final path = profileImageUrl.trim();

    if (path.isEmpty) {
      return const CircleAvatar(
        radius: 24,
        child: Icon(Icons.person),
      );
    }

    final image = _isNetworkImage(path)
        ? Image.network(
            path,
            width: 48,
            height: 48,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => _fallbackAvatar(),
          )
        : Image.asset(
            path,
            width: 48,
            height: 48,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => _fallbackAvatar(),
          );

    return CircleAvatar(
      radius: 24,
      backgroundColor: Colors.grey.shade200,
      child: ClipOval(
        child: SizedBox(
          width: 48,
          height: 48,
          child: image,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      elevation: 1,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              _profileAvatar(),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.black,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      'Posted: $post',
                      style: const TextStyle(fontSize: 13),
                    ),

                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 12,
                        fontStyle: FontStyle.italic,
                        color: Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      date,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              const Icon(
                Icons.more_horiz,
                color: Colors.grey,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
