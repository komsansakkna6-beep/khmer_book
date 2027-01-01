import 'package:flutter/material.dart';

class StoryCard extends StatelessWidget {
  final String name;
  final int? image;
  final String? assetPath;
  final String? imageUrl;
  final String? avatarUrl;
  final String? avatarAssetPath;
  final bool showAvatar;

  const StoryCard({
    super.key,
    required this.name,
    this.image,
    this.assetPath,
    this.imageUrl,
    this.avatarUrl,
    this.avatarAssetPath,
    this.showAvatar = true,
  });

  static const Map<String, String> _defaultAvatars = {
    'Sienna':
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8v7n50gI6aT3GCu5jV7PFTU0k4hT9ko-SBMgOVSxkV33AJQSry8X2RiJo&s=10.jpg',
    'Dara':
        'https://images.pexels.com/photos/38490374/pexels-photo-38490374.jpeg?cs=srgb&dl=pexels-yoka-2162789112-38490374.jpg&fm=jpg',
    'Jasmine':
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTFve0nkWSCEyE07FgYHgueqjEZ1uDdVVTaRgAh3oYfLZkKmmEYekOCVe0&s=10.jpg',
  };

  @override
  Widget build(BuildContext context) {
    final resolvedUrl =
        imageUrl ?? 'https://picsum.photos/id/${image ?? 3}/300/500';
    final resolvedAvatarUrl = _defaultAvatars[name] ?? avatarUrl;
    final surfaceColor = Theme.of(context).colorScheme.surface;
    final hasAvatarSource =
        avatarAssetPath != null || resolvedAvatarUrl != null;

    return Container(
      width: 112,
      margin: const EdgeInsets.only(right: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (assetPath != null)
              Image.asset(
                assetPath!,
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  alignment: Alignment.center,
                  child: const Icon(Icons.person, size: 36),
                ),
              )
            else
              Image.network(
                resolvedUrl,
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  alignment: Alignment.center,
                  child: const Icon(Icons.broken_image),
                ),
              ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.65),
                  ],
                ),
              ),
            ),
            if (showAvatar && hasAvatarSource)
              Positioned(
                top: 8,
                left: 8,
                child: Container(
                  width: 38,
                  height: 38,
                  padding: const EdgeInsets.all(2.5),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF1877F2),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(1.5),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: surfaceColor,
                    ),
                    child: ClipOval(
                      child: avatarAssetPath != null
                          ? Image.asset(
                              avatarAssetPath!,
                              fit: BoxFit.cover,
                              alignment: Alignment.center,
                              errorBuilder: (context, error, stackTrace) =>
                                  Container(
                                color: Colors.grey.shade400,
                                child: const Icon(
                                  Icons.person,
                                  size: 16,
                                  color: Colors.white,
                                ),
                              ),
                            )
                          : Image.network(
                              resolvedAvatarUrl!,
                              fit: BoxFit.cover,
                              alignment: Alignment.center,
                              errorBuilder: (context, error, stackTrace) =>
                                  Container(
                                color: Colors.grey.shade400,
                                child: const Icon(
                                  Icons.person,
                                  size: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                    ),
                  ),
                ),
              ),
            Positioned(
              left: 8,
              right: 8,
              bottom: 8,
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}