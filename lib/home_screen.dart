import 'package:flutter/material.dart';
import 'friends_screen.dart';
import 'marketplace_screen.dart';
import 'menu_drawer.dart';
import 'notifications_screen.dart';
import 'post_card.dart';
import 'profile_screen.dart';
import 'story_card.dart';
import 'video_screen.dart';

class HomeScreen extends StatefulWidget {
  final ValueChanged<bool> onThemeChange;
  final bool isDark;

  const HomeScreen({
    super.key,
    required this.onThemeChange,
    required this.isDark,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final pages = [
      _buildHomePage(context),
      const VideoScreen(),
      FriendsScreen(
        isDark: isDark,
        onThemeChange: widget.onThemeChange,
      ),
      MarketplaceScreen(
        isDark: isDark,
        onThemeChange: widget.onThemeChange,
        onOpenProfile: () => setState(() => _selectedIndex = 5),
        onOpenVideos: () => setState(() => _selectedIndex = 1),
        onOpenMarketplace: () => setState(() => _selectedIndex = 3),
      ),
      const NotificationsScreen(),
      ProfileScreen(
        isDark: isDark,
        onThemeChange: widget.onThemeChange,
        onOpenProfile: () => setState(() => _selectedIndex = 5),
        onOpenVideos: () => setState(() => _selectedIndex = 1),
        onOpenMarketplace: () => setState(() => _selectedIndex = 3),
      ),
    ];

    return Scaffold(
      drawer: KhmerbookMenuDrawer(
        isDark: isDark,
        onThemeChange: widget.onThemeChange,
        onOpenProfile: () => setState(() => _selectedIndex = 5),
        onOpenVideos: () => setState(() => _selectedIndex = 1),
        onOpenMarketplace: () => setState(() => _selectedIndex = 3),
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF1877F2),
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.ondemand_video),
            label: 'Video',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Friends',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.storefront),
            label: 'Market',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Alerts',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  void _openCreateSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit_note),
              title: const Text('Create Post'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.auto_stories),
              title: const Text('Create Story'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.video_call),
              title: const Text('Create Reel'),
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCreateStoryCard(BuildContext context) {
    final surfaceColor = Theme.of(context).colorScheme.surface;

    return Container(
      width: 112,
      margin: const EdgeInsets.only(right: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: () => _openCreateSheet(context),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                'assets/profile.jpg',
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  alignment: Alignment.center,
                  child: const Icon(Icons.person, size: 36),
                ),
              ),
              Column(
                children: [
                  const Expanded(flex: 68, child: SizedBox()),
                  Expanded(
                    flex: 32,
                    child: Container(
                      width: double.infinity,
                      color: surfaceColor,
                      alignment: Alignment.bottomCenter,
                      padding: const EdgeInsets.only(bottom: 8),
                      child: const Text(
                        'Create Story',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Positioned(
                bottom: 26,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1877F2),
                      shape: BoxShape.circle,
                      border: Border.all(color: surfaceColor, width: 3),
                    ),
                    child: const Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHomePage(BuildContext context) {
    final sectionDivider = Container(
      height: 8,
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
    );

    return Scaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            onPressed: () => Scaffold.of(context).openDrawer(),
            icon: const Icon(Icons.menu),
          ),
        ),
        titleSpacing: 0,
        title: const Text(
          'Khmerbook',
          style: TextStyle(
            color: Color(0xFF1877F2),
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => _openCreateSheet(context),
            icon: const Icon(Icons.add_box_outlined),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.chat_bubble_outline),
          ),
        ],
      ),
      body: ListView(
        physics: const ClampingScrollPhysics(),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => setState(() => _selectedIndex = 5),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/profile.jpg',
                      width: 40,
                      height: 40,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        debugPrint('Home profile asset error: $error');
                        return const CircleAvatar(
                          child: Icon(Icons.person),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(24),
                    onTap: () => _openCreateSheet(context),
                    child: Container(
                      height: 42,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: Theme.of(context).colorScheme.outlineVariant,
                        ),
                      ),
                      child: const Text(
                        "What's on your mind?",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                IconButton(
                  onPressed: () => _openCreateSheet(context),
                  icon: const Icon(
                    Icons.photo_library,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
          ),
          sectionDivider,
          SizedBox(
            height: 196,
            child: ListView(
              scrollDirection: Axis.horizontal,
              physics: const ClampingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(12, 10, 4, 10),
              children: [
                _buildCreateStoryCard(context),
                const StoryCard(
                  name: 'Your story',
                  imageUrl: 'https://russinfo.in/wp-content/uploads/2020/04/03.jpg',
                  avatarAssetPath: 'assets/profile.jpg',
                  showAvatar: true,
                ),
                const StoryCard(
                  name: 'Sienna',
                  imageUrl:
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR5cjA0fG2wJTkSboII6CdBEmurORCwIJbDC_nJ2_IjOw&s=10.jpg',
                  avatarUrl:
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8v7n50gI6aT3GCu5jV7PFTU0k4hT9ko-SBMgOVSxkV33AJQSry8X2RiJo&s=10.jpg',
                  showAvatar: true,
                ),
                const StoryCard(
                  name: 'Dara',
                  imageUrl:
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSy376jforxMDSmeGDcAvT1aqpQ_BVNJLRSs_gakQnLNZxz7n8iX4kFfSA&s=10.jpg',
                  avatarUrl:
                      'https://images.pexels.com/photos/38490374/pexels-photo-38490374.jpeg?cs=srgb&dl=pexels-yoka-2162789112-38490374.jpg&fm=jpg',
                  showAvatar: true,
                ),
                const StoryCard(
                  name: 'Sopheak',
                  imageUrl:
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQhiRNwfVTF4CwManDaT0q-_X2bSaNi4zwfZsuTFSmNNw&s=10.jpg',
                  avatarUrl:
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT9KkOiED40DubwGwyUKvgWNVlhg_f3psqqOLKPxK7-gtyNqoTl3yP0j6M&s=10.jpg',
                  showAvatar: true,
                ),
                const StoryCard(
                  name: 'Sokha',
                  imageUrl:
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSnKgVXdEbrjVrA6AU7v4iBuJDgynD2_m0qYZGIJTihw17mBbozp573b0c&s=10.jpg',
                  avatarUrl:
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROQ0_KBhBBQU8VTuSaCW3clc4heOUYRiL8YgUrbzuhD4ykH9yGku2iKFFT&s=10.jpg',
                  showAvatar: true,
                ),
                const StoryCard(
                  name: 'Vicheka',
                  imageUrl:
                      'https://f.civitatis.com/camboya/nom-pen/galeria/big/generated_6adc306a306a2.jpg',
                  avatarUrl:
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSzWN9fUQL8ojsLZxw-n_qP2snkZX_q4kZvpCl5y9KBn8wZYKWmR4RIoNFq&s=10.jpg',
                  showAvatar: true,
                ),
              ],
            ),
          ),
          sectionDivider,
          const PostCard(
            name: 'Sokha',
            text: 'Morning coffee in Phnom Penh.',
            image:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSnKgVXdEbrjVrA6AU7v4iBuJDgynD2_m0qYZGIJTihw17mBbozp573b0c&s=10.jpg',
            avatar:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROQ0_KBhBBQU8VTuSaCW3clc4heOUYRiL8YgUrbzuhD4ykH9yGku2iKFFT&s=10.jpg',
          ),
          const PostCard(
            name: 'Dara',
            text: 'Beautiful nature!',
            image:
                'https://bbqboy.net/wp-content/uploads/2023/03/phnom-bokor-national.jpg',
            avatar:
                'https://images.pexels.com/photos/38490374/pexels-photo-38490374.jpeg?cs=srgb&dl=pexels-yoka-2162789112-38490374.jpg&fm=jpg',
          ),
          const PostCard(
            name: 'Jasmine',
            text: 'Study session done for today.',
            image: 'https://images.stockcake.com/public/d/8/c/d8cea77f-c2bc-4da9-a3d6-fc77f8049ba4_large/focused-study-session-stockcake.jpg',
            avatar: 'https://m.media-amazon.com/images/I/51jhoWRS6iL._AC_UF894,1000_QL80_.jpg',
          ),
          const PostCard(
            name: 'Vicheka',
            text: 'Sunset view by the river.',
            image:
                'https://f.civitatis.com/camboya/nom-pen/galeria/big/generated_6adc306a306a2.jpg',
            avatar:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSzWN9fUQL8ojsLZxw-n_qP2snkZX_q4kZvpCl5y9KBn8wZYKWmR4RIoNFq&s=10.jpg',
          ),
          const PostCard(
            name: 'Bora',
            text: 'Weekend trip!',
            image:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSqTrvz2WDRxr3IcwlRXHKbrys8zyGavIBDz9sAqxKHS02eitnXzXRVfSBC&s=10.jpg',
            avatar:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQMiKqOtqq-0VzacNO2--_OiRjN2OHbYAJzgz1a1f1g9mVb5D46ZUupJvo&s=10.jpg',
          ),
          const PostCard(
            name: 'Sienna',
            text: 'Lunch in the countryside!',
            image:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQoq4djouBVOn9SyG2YLGnEFjYRgSH3Tn9XQ9kTHMPQcA&s=10.jpg',
            avatar:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8v7n50gI6aT3GCu5jV7PFTU0k4hT9ko-SBMgOVSxkV33AJQSry8X2RiJo&s=10.jpg',
          ),
        ],
      ),
    );
  }
}