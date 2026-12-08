import 'package:flutter/material.dart';

/// Compact profile statistic used for Followers and Following.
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

/// Information row used by the About tab, matching the professor's
/// name/post/description/image information pattern.
class CustomInformation extends StatelessWidget {
  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final IconData? icon;

  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
  });

  bool get _isNetworkImage =>
      imageUrl != null &&
      (imageUrl!.startsWith('http://') || imageUrl!.startsWith('https://'));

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
        child: Icon(icon ?? Icons.info_outline, color: Colors.grey.shade700),
      );
    }

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: leading,
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text('$post\n$description'),
      isThreeLine: true,
    );
  }
}
