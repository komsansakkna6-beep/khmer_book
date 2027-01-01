import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class _ReelItem {
  final String creator;
  final String audio;
  final String caption;
  final String videoUrl;
  final String avatarUrl;
  final String likes;
  final String comments;
  final String shares;
  final String saves;

  const _ReelItem({
    required this.creator,
    required this.audio,
    required this.caption,
    required this.videoUrl,
    required this.avatarUrl,
    required this.likes,
    required this.comments,
    required this.shares,
    required this.saves,
  });
}

class VideoScreen extends StatefulWidget {
  const VideoScreen({super.key});

  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen> {
  final PageController _pageController = PageController();
  int _activeIndex = 0;

  static const List<_ReelItem> _reels = [
    _ReelItem(
      creator: 'Sokha',
      audio: 'Sunset Drive - Phnom Penh',
      caption: 'Evening cruise by the riverfront.',
      videoUrl:
          'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
      avatarUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROQ0_KBhBBQU8VTuSaCW3clc4heOUYRiL8YgUrbzuhD4ykH9yGku2iKFFT&s=10.jpg',
      likes: '143.8K',
      comments: '1.4K',
      shares: '14.3K',
      saves: '15.6K',
    ),
    _ReelItem(
      creator: 'Dara Travel',
      audio: 'Bokor Breeze - Original Audio',
      caption: 'Clouds rolling over the highlands.',
      videoUrl:
          'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscapes.mp4',
      avatarUrl:
          'https://images.pexels.com/photos/38490374/pexels-photo-38490374.jpeg?cs=srgb&dl=pexels-yoka-2162789112-38490374.jpg&fm=jpg',
      likes: '89.2K',
      comments: '940',
      shares: '6.1K',
      saves: '9.4K',
    ),
    _ReelItem(
      creator: 'Jasmine ',
      audio: 'Lo-Fi Study - Mix',
      caption: 'Quick break before the next lab.',
      videoUrl:
          'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerFun.mp4',
      avatarUrl:
          'https://m.media-amazon.com/images/I/51jhoWRS6iL._AC_UF894,1000_QL80_.jpg',
      likes: '54.6K',
      comments: '612',
      shares: '3.8K',
      saves: '7.2K',
    ),
  ];

  late final Set<String> _followedCreators = {
    for (final reel in _reels) reel.creator,
  };

  void _toggleFollow(String creator) {
    setState(() {
      if (!_followedCreators.add(creator)) {
        _followedCreators.remove(creator);
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          PageView.builder(
            controller: _pageController,
            scrollDirection: Axis.vertical,
            itemCount: _reels.length,
            onPageChanged: (index) {
              setState(() => _activeIndex = index);
            },
            itemBuilder: (context, index) {
              final reel = _reels[index];
              return _ReelPlayerPage(
                item: reel,
                isActive: index == _activeIndex,
                isFollowing: _followedCreators.contains(reel.creator),
                onToggleFollow: () => _toggleFollow(reel.creator),
              );
            },
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.menu, color: Colors.white, size: 26),
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    'Reels',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.search, color: Colors.white, size: 26),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.more_horiz,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReelPlayerPage extends StatefulWidget {
  final _ReelItem item;
  final bool isActive;
  final bool isFollowing;
  final VoidCallback onToggleFollow;

  const _ReelPlayerPage({
    required this.item,
    required this.isActive,
    required this.isFollowing,
    required this.onToggleFollow,
  });

  @override
  State<_ReelPlayerPage> createState() => _ReelPlayerPageState();
}

class _ReelPlayerPageState extends State<_ReelPlayerPage> {
  late final VideoPlayerController _controller;
  bool _initialized = false;
  bool _liked = false;
  bool _saved = false;
  bool _expandedCaption = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.item.videoUrl))
      ..setLooping(true)
      ..initialize().then((_) {
        if (!mounted) return;
        setState(() => _initialized = true);
        if (widget.isActive) {
          _controller.play();
        }
      });
  }

  @override
  void didUpdateWidget(covariant _ReelPlayerPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_initialized) return;
    if (widget.isActive && !oldWidget.isActive) {
      _controller.play();
    } else if (!widget.isActive && oldWidget.isActive) {
      _controller.pause();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _togglePlayPause() {
    if (!_initialized) return;
    setState(() {
      if (_controller.value.isPlaying) {
        _controller.pause();
      } else {
        _controller.play();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _togglePlayPause,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (_initialized)
            FittedBox(
              fit: BoxFit.cover,
              child: SizedBox(
                width: _controller.value.size.width,
                height: _controller.value.size.height,
                child: VideoPlayer(_controller),
              ),
            )
          else
            const Center(
              child: CircularProgressIndicator(color: Colors.white),
            ),
          if (_initialized && !_controller.value.isPlaying)
            Center(
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: const BoxDecoration(
                  color: Colors.black54,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.play_arrow,
                  color: Colors.white,
                  size: 44,
                ),
              ),
            ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 240,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.78),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            right: 12,
            bottom: 24,
            child: Column(
              children: [
                _ActionButton(
                  icon: Icons.thumb_up_alt_rounded,
                  label: widget.item.likes,
                  active: _liked,
                  onTap: () => setState(() => _liked = !_liked),
                ),
                const SizedBox(height: 18),
                _ActionButton(
                  icon: Icons.chat_bubble_outline_rounded,
                  label: widget.item.comments,
                  onTap: () {},
                ),
                const SizedBox(height: 18),
                _ActionButton(
                  icon: Icons.reply,
                  label: widget.item.shares,
                  onTap: () {},
                ),
                const SizedBox(height: 18),
                _ActionButton(
                  icon: _saved ? Icons.bookmark : Icons.bookmark_border,
                  label: widget.item.saves,
                  active: _saved,
                  onTap: () => setState(() => _saved = !_saved),
                ),
                const SizedBox(height: 14),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.more_horiz, color: Colors.white),
                ),
              ],
            ),
          ),
          Positioned(
            left: 14,
            right: 78,
            bottom: 22,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 18,
                      backgroundImage: NetworkImage(widget.item.avatarUrl),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Text(
                        widget.item.creator,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    OutlinedButton(
                      onPressed: widget.onToggleFollow,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white70),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 2,
                        ),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: Text(
                        widget.isFollowing ? 'Following' : 'Follow',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.music_note, color: Colors.white, size: 15),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        widget.item.audio,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () =>
                      setState(() => _expandedCaption = !_expandedCaption),
                  child: Text(
                    widget.item.caption,
                    maxLines: _expandedCaption ? 5 : 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool active;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(
            icon,
            color: active ? const Color(0xFF1877F2) : Colors.white,
            size: 28,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}