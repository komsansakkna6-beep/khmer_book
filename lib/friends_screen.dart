import 'package:flutter/material.dart';
import 'menu_drawer.dart';

class FriendsScreen extends StatefulWidget {
  final bool isDark;
  final ValueChanged<bool> onThemeChange;
  final VoidCallback? onOpenProfile;
  final VoidCallback? onOpenVideos;
  final VoidCallback? onOpenMarketplace;

  const FriendsScreen({
    super.key,
    required this.isDark,
    required this.onThemeChange,
    this.onOpenProfile,
    this.onOpenVideos,
    this.onOpenMarketplace,
  });

  @override
  State<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends State<FriendsScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  bool _isSearching = false;
  String _searchQuery = '';

  final List<({String name, String image, bool online, int mutuals})> _friends = [
    (
      name: 'Both',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRGC0bKXscv9lgEmfVupQWcWN4Y_TQO-ta6GgNedjfH2ahqGah0Ky0xAm6u&s=10.jpg',
      online: true,
      mutuals: 12,
    ),
    (
      name: 'Smey',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRiRrPxWFeIxzXqkBEGzAixogNjf7fDatr1fRPdt_bXLJ04C7_QdditZk1a&s=10.jpg',
      online: true,
      mutuals: 8,
    ),
    (
      name: 'Sothy',
      image:
          'https://t4.ftcdn.net/jpg/11/30/99/09/360_F_1130990961_Zf9f5Vu8LhxKshdJ93a21MSRGltgemRn.jpg',
      online: false,
      mutuals: 5,
    ),
    (
      name: 'Ravann',
      image:
          'https://m.media-amazon.com/images/S/pv-target-images/b89a1ebcb4fc0e81e3002cb625c58ed42fc5b8707f1c7d74eec751f18622315c.jpg',
      online: true,
      mutuals: 19,
    ),
    (
      name: 'Phearun',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTXpAZ2UVgx9qUcwB9g3IVfaG3kxrTYoS2Otirx9iMZX-3PF4QzLQT0iXo&s=10.jpg',
      online: false,
      mutuals: 3,
    ),
  ];

  final List<({String name, String image, bool online})> _suggestions = [
    (
      name: 'Mochi',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSyGsTKqgBbL2jAuTb05SF4YstHhJQmxKmm1Q5Q9B0Ks1vQdXR0ocqo7Ao&s=10.jpg',
      online: false,
    ),
    (
      name: 'Cherry',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTsoQbdFiUK9Lt6rdE0WI0D_LKEn9LUxQiyh5UWoqs1eQRA2zMIhtKSHoA&s=10',
      online: true,
    ),
    (
      name: 'Nana',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSNRuAocAC8fCP0mIBr4wqArDYI7MMKDd1__KkNTIYF9Q&s.jpg',
      online: false,
    ),
    (
      name: 'Pippa',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS1L5y-kU-Ze3ddNA1ALHfirZJXY3b3fmUKW2u8uDh560nWQ6BXPRt4hmI&s=10.jpg',
      online: false,
    ),
    (
      name: 'Lulu',
      image:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRZDdAdBLYIv4V4ru_7Au_w05b79JML59upsgdqCR0DTlajEzhjstekgFOl&s=10.jpg',
      online: true,
    ),
  ];

  final Set<String> _confirmed = {};
  final Set<String> _requested = {};
  final Set<String> _imageFailed = {};

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Widget _buildAvatar(String name, String imageUrl, Color fallbackColor) {
    final imageFailed = _imageFailed.contains(name);
    return CircleAvatar(
      radius: 28,
      backgroundColor: fallbackColor,
      backgroundImage: imageFailed ? null : NetworkImage(imageUrl),
      onBackgroundImageError: imageFailed
          ? null
          : (_, _) {
              if (mounted && !_imageFailed.contains(name)) {
                setState(() {
                  _imageFailed.add(name);
                });
              }
            },
      child: imageFailed ? Text(name[0]) : null,
    );
  }

  bool _matchesQuery(String name) {
    if (_searchQuery.isEmpty) return true;
    return name.toLowerCase().contains(_searchQuery.toLowerCase());
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final pillColor =
        isDark ? const Color(0xFF3A3B3C) : const Color(0xFFE4E6EB);
    final grayButton = pillColor;
    final textColor = isDark ? Colors.white : Colors.black;
    const fbBlue = Color(0xFF1877F2);

    final filteredFriends = _friends
        .where((item) => _matchesQuery(item.name))
        .toList();

    final filteredSuggestions = _suggestions
        .where((item) => _matchesQuery(item.name))
        .toList();

    const pills = [
      (label: '195 online', dotColor: Color(0xFF31A24C)),
      (label: 'Friend requests', dotColor: null),
      (label: 'Your friends', dotColor: null),
    ];

    return Scaffold(
      drawer: KhmerbookMenuDrawer(
        isDark: widget.isDark,
        onThemeChange: widget.onThemeChange,
        onOpenProfile: widget.onOpenProfile,
        onOpenVideos: widget.onOpenVideos,
        onOpenMarketplace: widget.onOpenMarketplace,
      ),
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            onPressed: () => Scaffold.of(context).openDrawer(),
            icon: const Icon(Icons.menu),
          ),
        ),
        titleSpacing: 0,
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                onChanged: (value) => setState(() => _searchQuery = value.trim()),
                decoration: const InputDecoration(
                  hintText: 'Search friends...',
                  border: InputBorder.none,
                ),
              )
            : const Text(
                'Friends',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
              ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                if (_isSearching) {
                  _searchController.clear();
                  _searchQuery = '';
                }
                _isSearching = !_isSearching;
              });
            },
            icon: Icon(_isSearching ? Icons.close : Icons.search, size: 26),
          ),
        ],
      ),
      body: ListView(
        controller: _scrollController,
        physics: const ClampingScrollPhysics(),
        children: [
          SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              itemCount: pills.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final pill = pills[index];
                return Material(
                  color: pillColor,
                  borderRadius: BorderRadius.circular(20),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      alignment: Alignment.center,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (pill.dotColor != null) ...[
                            Container(
                              width: 9,
                              height: 9,
                              decoration: BoxDecoration(
                                color: pill.dotColor,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                          ],
                          Text(
                            pill.label,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: textColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const Divider(height: 12),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Row(
              children: [
                const Text(
                  'Friend Requests',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '${_friends.length}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              ],
            ),
          ),
          ...filteredFriends.map((friend) {
            final name = friend.name;
            final imageUrl = friend.image;
            final isConfirmed = _confirmed.contains(name);

            return ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 6,
              ),
              leading: _buildAvatar(name, imageUrl, grayButton),
              title: Text(
                name,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                isConfirmed ? 'Friends' : '2 mutual friends',
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!isConfirmed) ...[
                    FilledButton(
                      onPressed: () {
                        setState(() {
                          _friends.removeWhere((f) => f.name == name);
                        });
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: grayButton,
                        foregroundColor: textColor,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Remove'),
                    ),
                    const SizedBox(width: 6),
                  ],
                  FilledButton(
                    onPressed: isConfirmed
                        ? null
                        : () {
                            setState(() {
                              _confirmed.add(name);
                            });
                          },
                    style: FilledButton.styleFrom(
                      backgroundColor: fbBlue,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: grayButton,
                      disabledForegroundColor: textColor.withValues(alpha: 0.7),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(isConfirmed ? 'Added' : 'Confirm'),
                  ),
                ],
              ),
            );
          }),
          const Divider(height: 24),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Text(
              'People You May Know',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ...filteredSuggestions.map((person) {
            final name = person.name;
            final imageUrl = person.image;
            final isRequested = _requested.contains(name);

            return ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 6,
              ),
              leading: _buildAvatar(name, imageUrl, grayButton),
              title: Text(
                name,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text(
                isRequested ? 'Request sent' : '5 mutual friends',
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!isRequested) ...[
                    FilledButton(
                      onPressed: () {
                        setState(() {
                          _suggestions.removeWhere((p) => p.name == name);
                        });
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: grayButton,
                        foregroundColor: textColor,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Remove'),
                    ),
                    const SizedBox(width: 6),
                  ],
                  FilledButton(
                    onPressed: isRequested
                        ? null
                        : () {
                            setState(() {
                              _requested.add(name);
                            });
                          },
                    style: FilledButton.styleFrom(
                      backgroundColor: fbBlue,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: grayButton,
                      disabledForegroundColor: textColor.withValues(alpha: 0.7),
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(isRequested ? 'Requested' : 'Add friend'),
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}