import 'package:flutter/material.dart';
import 'settings_screen.dart';

class KhmerbookMenuDrawer extends StatefulWidget {
  final bool isDark;
  final ValueChanged<bool> onThemeChange;
  final VoidCallback? onOpenProfile;
  final VoidCallback? onOpenMarketplace;
  final VoidCallback? onOpenVideos;

  const KhmerbookMenuDrawer({
    super.key,
    required this.isDark,
    required this.onThemeChange,
    this.onOpenProfile,
    this.onOpenMarketplace,
    this.onOpenVideos,
  });

  @override
  State<KhmerbookMenuDrawer> createState() => _KhmerbookMenuDrawerState();
}

class _KhmerbookMenuDrawerState extends State<KhmerbookMenuDrawer> {
  bool _showMore = false;
  bool _helpExpanded = false;
  bool _settingsExpanded = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF18191A) : const Color(0xFFF0F2F5);
    final cardColor = isDark ? const Color(0xFF242526) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF050505);
    final subtleColor =
        isDark ? const Color(0xFF3A3B3C) : const Color(0xFFE4E6EB);
    final borderColor =
        isDark ? const Color(0xFF3E4042) : const Color(0xFFDADDE1);

    return Drawer(
      backgroundColor: bgColor,
      width: MediaQuery.of(context).size.width * 0.86,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 24),
          children: [
            Container(
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: borderColor),
              ),
              child: Column(
                children: [
                  ListTile(
                    onTap: () {
                      Navigator.pop(context);
                      widget.onOpenProfile?.call();
                    },
                    leading: ClipOval(
                      child: Image.asset(
                        'assets/profile.jpg',
                        width: 40,
                        height: 40,
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                        errorBuilder: (context, error, stackTrace) =>
                            const CircleAvatar(
                          radius: 20,
                          child: Icon(Icons.person),
                        ),
                      ),
                    ),
                    title: Text(
                      'Komsan Sakkana',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: textColor,
                      ),
                    ),
                    trailing: Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: subtleColor,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.keyboard_arrow_down,
                        color: textColor,
                        size: 20,
                      ),
                    ),
                  ),
                  Divider(height: 1, color: borderColor),
                  ListTile(
                    onTap: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Create Khmerbook Page coming soon.'),
                        ),
                      );
                    },
                    leading: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: subtleColor,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.add, color: textColor),
                    ),
                    title: Text(
                      'Create Khmerbook Page',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: textColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Your shortcuts',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: textColor,
              ),
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerLeft,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {
                  Navigator.pop(context);
                  widget.onOpenProfile?.call();
                },
                child: SizedBox(
                  width: 78,
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              'assets/profile.jpg',
                              width: 64,
                              height: 64,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  Container(
                                width: 64,
                                height: 64,
                                color: subtleColor,
                                child: const Icon(Icons.pets),
                              ),
                            ),
                          ),
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                color: cardColor,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.groups,
                                size: 14,
                                color: textColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Komsa...',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12.5, color: textColor),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            _MenuItemRow(
              icon: Icons.history,
              label: 'Memories',
              color: textColor,
              onTap: () => Navigator.pop(context),
            ),
            _MenuItemRow(
              icon: Icons.bookmark_border,
              label: 'Saved',
              color: textColor,
              onTap: () => Navigator.pop(context),
            ),
            _MenuItemRow(
              icon: Icons.groups_outlined,
              label: 'Groups',
              color: textColor,
              onTap: () => Navigator.pop(context),
            ),
            _MenuItemRow(
              icon: Icons.movie_creation_outlined,
              label: 'Reels',
              color: textColor,
              onTap: () {
                Navigator.pop(context);
                widget.onOpenVideos?.call();
              },
            ),
            _MenuItemRow(
              icon: Icons.storefront_outlined,
              label: 'Marketplace',
              color: textColor,
              onTap: () {
                Navigator.pop(context);
                widget.onOpenMarketplace?.call();
              },
            ),
            if (_showMore) ...[
              _MenuItemRow(
                icon: Icons.event_outlined,
                label: 'Events',
                color: textColor,
                onTap: () => Navigator.pop(context),
              ),
              _MenuItemRow(
                icon: Icons.flag_outlined,
                label: 'Pages',
                color: textColor,
                onTap: () => Navigator.pop(context),
              ),
            ],
            const SizedBox(height: 8),
            SizedBox(
              height: 40,
              child: FilledButton(
                onPressed: () => setState(() => _showMore = !_showMore),
                style: FilledButton.styleFrom(
                  backgroundColor: subtleColor,
                  foregroundColor: textColor,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  _showMore ? 'See less' : 'See more',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Divider(color: borderColor),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.help_outline, color: textColor),
              title: Text(
                'Help & support',
                style: TextStyle(fontWeight: FontWeight.w600, color: textColor),
              ),
              trailing: Icon(
                _helpExpanded
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,
                color: textColor,
              ),
              onTap: () => setState(() => _helpExpanded = !_helpExpanded),
            ),
            if (_helpExpanded)
              Padding(
                padding: const EdgeInsets.only(left: 44, bottom: 8),
                child: Text(
                  'Help Center • Report a problem',
                  style: TextStyle(color: textColor.withValues(alpha: 0.75)),
                ),
              ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(Icons.settings_outlined, color: textColor),
              title: Text(
                'Settings & privacy',
                style: TextStyle(fontWeight: FontWeight.w600, color: textColor),
              ),
              trailing: Icon(
                _settingsExpanded
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,
                color: textColor,
              ),
              onTap: () =>
                  setState(() => _settingsExpanded = !_settingsExpanded),
            ),
            if (_settingsExpanded) ...[
              SwitchListTile(
                contentPadding: const EdgeInsets.only(left: 40),
                title: Text('Dark Mode', style: TextStyle(color: textColor)),
                value: widget.isDark,
                onChanged: widget.onThemeChange,
              ),
              ListTile(
                contentPadding: const EdgeInsets.only(left: 40),
                title: Text('Settings', style: TextStyle(color: textColor)),
                trailing: Icon(Icons.chevron_right, color: textColor),
                onTap: () {
                  Navigator.pop(context);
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
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MenuItemRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _MenuItemRow({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: color, size: 26),
      title: Text(
        label,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
      onTap: onTap,
    );
  }
}