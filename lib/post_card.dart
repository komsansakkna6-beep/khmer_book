import 'package:flutter/material.dart';

class PostCard extends StatefulWidget {
  final String name;
  final String text;
  final String image;
  final String avatar;

  const PostCard({
    super.key,
    required this.name,
    required this.text,
    required this.image,
    required this.avatar,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(widget.avatar),
            ),
            title: Text(
              widget.name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: const Text('2 hours ago'),
            trailing: const Icon(Icons.more_horiz),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(widget.text),
          ),
          Image.network(
            widget.image,
            width: double.infinity,
            height: 230,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const SizedBox(
              height: 230,
              child: Center(child: Icon(Icons.image)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              '${isLiked ? 121 : 120} likes',
            ),
          ),
          const Divider(height: 1),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              TextButton.icon(
                onPressed: () {
                  setState(() {
                    isLiked = !isLiked;
                  });
                },
                icon: Icon(
                  isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                  color: isLiked ? Colors.blue : null,
                ),
                label: const Text('Like'),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.comment_outlined),
                label: const Text('Comment'),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.share_outlined),
                label: const Text('Share'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}