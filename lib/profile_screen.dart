import 'package:flutter/material.dart';
import 'menu_drawer.dart';
import 'settings_screen.dart';

class ProfileScreen extends StatefulWidget {
  final bool isDark;
  final ValueChanged<bool> onThemeChange;
  final VoidCallback? onOpenProfile;
  final VoidCallback? onOpenVideos;
  final VoidCallback? onOpenMarketplace;

  const ProfileScreen({
    super.key,
    required this.isDark,
    required this.onThemeChange,
    this.onOpenProfile,
    this.onOpenVideos,
    this.onOpenMarketplace,
  });

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _FriendItem {
  final String name;
  final String subtitle;
  final bool online;
  final bool hasStory;
  final String avatar;

  const _FriendItem({
    required this.name,
    required this.subtitle,
    required this.online,
    required this.hasStory,
    required this.avatar,
  });
}

class _ProfileScreenState extends State<ProfileScreen> {
  static const String _coverUrl =
      'https://img.magnific.com/free-photo/three-adorable-kittens-playing-flowery-meadow_23-2152029037.jpg?semt=ais_hybrid&w=740&q=80.jpg';

  int _selectedTabIndex = 0;
  bool _likedNewYearPost = false;
  int _likeCount = 48;
  final List<String> _tabs = ['All', 'Photos', 'Reels', 'Memories'];

  static const List<_FriendItem> _friends = [
    _FriendItem(
      name: 'Sienna',
      subtitle: '1 mutual\nfriend',
      online: true,
      hasStory: true,
      avatar:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8v7n50gI6aT3GCu5jV7PFTU0k4hT9ko-SBMgOVSxkV33AJQSry8X2RiJo&s=10.jpg',
    ),
    _FriendItem(
      name: 'Dara',
      subtitle: '6 new',
      online: true,
      hasStory: true,
      avatar:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8v7n50gI6aT3GCu5jV7PFTU0k4hT9ko-SBMgOVSxkV33AJQSry8X2RiJo&s=10.jpg',
    ),
    _FriendItem(
      name: 'Sopheak',
      subtitle: '12 mutual\nfriends',
      online: false,
      hasStory: true,
      avatar:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT9KkOiED40DubwGwyUKvgWNVlhg_f3psqqOLKPxK7-gtyNqoTl3yP0j6M&s=10.jpg',
    ),
    _FriendItem(
      name: 'Sokha',
      subtitle: '3 new',
      online: true,
      hasStory: true,
      avatar:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROQ0_KBhBBQU8VTuSaCW3clc4heOUYRiL8YgUrbzuhD4ykH9yGku2iKFFT&s=10.jpg',
    ),
    _FriendItem(
      name: 'Vicheka',
      subtitle: '4 mutual\nfriends',
      online: false,
      hasStory: true,
      avatar:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSzWN9fUQL8ojsLZxw-n_qP2snkZX_q4kZvpCl5y9KBn8wZYKWmR4RIoNFq&s=10.jpg',
    ),
    _FriendItem(
      name: 'Jasmine',
      subtitle: '2 new',
      online: true,
      hasStory: false,
      avatar:
          'https://m.media-amazon.com/images/I/51jhoWRS6iL._AC_UF894,1000_QL80_.jpg',
    ),
    _FriendItem(
      name: 'Bora',
      subtitle: '9 mutual\nfriends',
      online: false,
      hasStory: false,
      avatar:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQMiKqOtqq-0VzacNO2--_OiRjN2OHbYAJzgz1a1f1g9mVb5D46ZUupJvo&s=10.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = Theme.of(context).scaffoldBackgroundColor;
    final cardColor = isDark ? const Color(0xFF242526) : Colors.white;
    final surfaceVariant =
        isDark ? const Color(0xFF3A3B3C) : const Color(0xFFE4E6EB);
    final textColor = isDark ? Colors.white : Colors.black;
    final subTextColor = isDark ? Colors.grey[400]! : const Color(0xFF65676B);
    final dividerColor =
        isDark ? const Color(0xFF3E4042) : const Color(0xFFDADDE1);
    const fbBlue = Color(0xFF1877F2);

    return Scaffold(
      backgroundColor: bgColor,
      drawer: KhmerbookMenuDrawer(
        isDark: widget.isDark,
        onThemeChange: widget.onThemeChange,
        onOpenProfile: widget.onOpenProfile,
        onOpenVideos: widget.onOpenVideos,
        onOpenMarketplace: widget.onOpenMarketplace,
      ),
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            onPressed: () => Scaffold.of(context).openDrawer(),
            icon: Icon(Icons.menu, color: textColor),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (_) => SettingsScreen(
                    isDark: widget.isDark,
                    onThemeChange: widget.onThemeChange,
                  ),
                ),
              );
            },
            icon: Icon(Icons.settings, color: textColor),
          ),
        ],
      ),
      body: ListView(
        physics: const ClampingScrollPhysics(),
        children: [
          SizedBox(
            height: 214,
            child: Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.topCenter,
              children: [
                Stack(
                  children: [
                    Container(
                      height: 150,
                      width: double.infinity,
                      color: surfaceVariant,
                      child: Image.network(
                        _coverUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: surfaceVariant,
                          alignment: Alignment.center,
                          child: const Icon(Icons.image, size: 40),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 12,
                      bottom: 10,
                      child: GestureDetector(
                        onTap: () {},
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: surfaceVariant,
                            shape: BoxShape.circle,
                            border: Border.all(color: bgColor, width: 2),
                          ),
                          child: Icon(
                            Icons.camera_alt,
                            size: 18,
                            color: textColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  bottom: 0,
                  child: Stack(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(2.5),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: bgColor,
                          border: Border.all(color: fbBlue, width: 2.5),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: bgColor,
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              'assets/profile.jpg',
                              width: 114,
                              height: 114,
                              fit: BoxFit.cover,
                              alignment: Alignment.topCenter,
                              errorBuilder: (context, error, stackTrace) =>
                                  const CircleAvatar(
                                radius: 57,
                                child: Icon(Icons.person, size: 48),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 4,
                        bottom: 4,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: surfaceVariant,
                            shape: BoxShape.circle,
                            border: Border.all(color: bgColor, width: 2),
                          ),
                          child: Icon(
                            Icons.camera_alt,
                            size: 18,
                            color: textColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Text(
                  'Komsan Sakkana',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: surfaceVariant,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.keyboard_arrow_down,
                      color: textColor,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '444 friends',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            '😘🍓',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: FilledButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add_circle_outline, size: 18),
                    label: const Text(
                      'Add to story',
                      style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: fbBlue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: FilledButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => SettingsScreen(
                            isDark: widget.isDark,
                            onThemeChange: widget.onThemeChange,
                          ),
                        ),
                      );
                    },
                    icon: Icon(Icons.edit, size: 18, color: textColor),
                    label: Text(
                      'Edit profile',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        color: textColor,
                      ),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: surfaceVariant,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: List.generate(_tabs.length, (index) {
                final isSelected = _selectedTabIndex == index;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: InkWell(
                    onTap: () => setState(() => _selectedTabIndex = index),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? fbBlue.withValues(alpha: isDark ? 0.25 : 0.12)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        _tabs[index],
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                          color: isSelected ? fbBlue : subTextColor,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'At a glance',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                Text(
                  'See all',
                  style: TextStyle(
                    fontSize: 15,
                    color: fbBlue,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          ListTile(
            dense: true,
            visualDensity: const VisualDensity(vertical: -2),
            leading: Icon(Icons.cake_outlined, color: textColor),
            title: Text(
              'Born November 8, 2008',
              style: TextStyle(fontSize: 15, color: textColor),
            ),
          ),
          ListTile(
            dense: true,
            visualDensity: const VisualDensity(vertical: -2),
            leading: Icon(Icons.person_outline, color: textColor),
            title: Text(
              'Female',
              style: TextStyle(fontSize: 15, color: textColor),
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Friends',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                Text(
                  'See all',
                  style: TextStyle(
                    fontSize: 15,
                    color: fbBlue,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 155,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _friends.length,
              separatorBuilder: (context, index) => const SizedBox(width: 14),
              itemBuilder: (context, index) {
                final friend = _friends[index];

                return SizedBox(
                  width: 78,
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(2.5),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: friend.hasStory
                                  ? Border.all(color: fbBlue, width: 2.5)
                                  : null,
                            ),
                            child: ClipOval(
                              child: Image.network(
                                friend.avatar,
                                width: 68,
                                height: 68,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
                                    CircleAvatar(
                                  radius: 34,
                                  backgroundColor: surfaceVariant,
                                  child: Icon(
                                    Icons.person,
                                    size: 32,
                                    color: subTextColor,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          if (friend.online)
                            Positioned(
                              right: 2,
                              bottom: 2,
                              child: Container(
                                width: 16,
                                height: 16,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF31A24C),
                                  shape: BoxShape.circle,
                                  border: Border.all(color: bgColor, width: 2.5),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        friend.name,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          color: textColor,
                          height: 1.15,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        friend.subtitle,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: subTextColor,
                          height: 1.15,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Container(height: 8, color: surfaceVariant),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Posts',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: textColor,
                  ),
                ),
                Text(
                  'Manage posts',
                  style: TextStyle(
                    fontSize: 14,
                    color: fbBlue,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Container(
            color: cardColor,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 12, 8, 8),
                  child: Row(
                    children: [
                      ClipOval(
                        child: Image.asset(
                          'assets/profile.jpg',
                          width: 42,
                          height: 42,
                          fit: BoxFit.cover,
                          alignment: Alignment.topCenter,
                          errorBuilder: (context, error, stackTrace) =>
                              const CircleAvatar(
                            radius: 21,
                            child: Icon(Icons.person),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Komsan Sakkana',
                              style: TextStyle(
                                fontSize: 15.5,
                                fontWeight: FontWeight.w600,
                                color: textColor,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Row(
                              children: [
                                Text(
                                  '1h · ',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    color: subTextColor,
                                  ),
                                ),
                                Icon(
                                  Icons.public,
                                  size: 13.5,
                                  color: subTextColor,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.more_horiz, color: subTextColor),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.close, color: subTextColor, size: 20),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                  child: Text(
                    'Happy New Year 2027! Wishing everyone health, happiness, and success in the new year.',
                    style: TextStyle(
                      fontSize: 15.5,
                      height: 1.4,
                      color: textColor,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                  child: Row(
                    children: [
                      Container(
                        width: 18,
                        height: 18,
                        decoration: const BoxDecoration(
                          color: fbBlue,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.thumb_up,
                          size: 11,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '$_likeCount',
                        style: TextStyle(fontSize: 13, color: subTextColor),
                      ),
                      const Spacer(),
                      Text(
                        '9 comments · 3 shares',
                        style: TextStyle(fontSize: 13, color: subTextColor),
                      ),
                    ],
                  ),
                ),
                Divider(height: 1, color: dividerColor),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextButton.icon(
                          onPressed: () {
                            setState(() {
                              _likedNewYearPost = !_likedNewYearPost;
                              _likeCount += _likedNewYearPost ? 1 : -1;
                            });
                          },
                          icon: Icon(
                            _likedNewYearPost
                                ? Icons.thumb_up
                                : Icons.thumb_up_outlined,
                            size: 19,
                            color: _likedNewYearPost ? fbBlue : subTextColor,
                          ),
                          label: Text(
                            'Like',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: _likedNewYearPost ? fbBlue : subTextColor,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: TextButton.icon(
                          onPressed: () {},
                          icon: Icon(
                            Icons.mode_comment_outlined,
                            size: 19,
                            color: subTextColor,
                          ),
                          label: Text(
                            'Comment',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: subTextColor,
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: TextButton.icon(
                          onPressed: () {},
                          icon: Icon(
                            Icons.share_outlined,
                            size: 19,
                            color: subTextColor,
                          ),
                          label: Text(
                            'Share',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: subTextColor,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}