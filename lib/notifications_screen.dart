import 'package:flutter/material.dart';

enum _NotificationType {
  pageInvite,
  metaUpdate,
  reaction,
  friendRequest,
}

class _NotificationItem {
  final String id;
  final String title;
  final String time;
  final _NotificationType type;
  final String? avatarUrl;
  final bool isMeta;
  bool unread;
  String? actionStatus;

  _NotificationItem({
    required this.id,
    required this.title,
    required this.time,
    required this.type,
    this.avatarUrl,
    this.isMeta = false,
    this.unread = false,
    // ignore: unused_element_parameter
    this.actionStatus,
  });
}

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<_NotificationItem> _items = [
    _NotificationItem(
      id: '1',
      title: 'Sokha invited you to follow Weird Daily Stories. 9h',
      time: '9h',
      type: _NotificationType.pageInvite,
      avatarUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcROQ0_KBhBBQU8VTuSaCW3clc4heOUYRiL8YgUrbzuhD4ykH9yGku2iKFFT&s=10.jpg',
      unread: true,
    ),
    _NotificationItem(
      id: '2',
      title:
          'We updated your account in Meta Accounts Center for easier sign-in and settings management. 3d',
      time: '3d',
      type: _NotificationType.metaUpdate,
      isMeta: true,
      unread: true,
    ),
    _NotificationItem(
      id: '3',
      title: 'Brown Eye invited you to follow VSN CAFE. 6d',
      time: '6d',
      type: _NotificationType.pageInvite,
      unread: false,
    ),
    _NotificationItem(
      id: '4',
      title:
          'Meta accounts are coming to Facebook. You will need to update your account soon. 8d',
      time: '8d',
      type: _NotificationType.metaUpdate,
      isMeta: true,
      unread: false,
    ),
    _NotificationItem(
      id: '5',
      title: 'Sienna reacted to your comment: "Sienna". 8d',
      time: '8d',
      type: _NotificationType.reaction,
      avatarUrl:
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR8v7n50gI6aT3GCu5jV7PFTU0k4hT9ko-SBMgOVSxkV33AJQSry8X2RiJo&s=10.jpg',
      unread: false,
    ),
    _NotificationItem(
      id: '6',
      title: 'Punnil Car Rental invited you to follow Phnom Penh Cars. 12d',
      time: '12d',
      type: _NotificationType.friendRequest,
      unread: false,
    ),
  ];

  Widget _buildBadgeIcon(_NotificationItem item) {
    IconData icon;
    Color bgColor;

    switch (item.type) {
      case _NotificationType.pageInvite:
      case _NotificationType.friendRequest:
        icon = Icons.flag;
        bgColor = const Color(0xFFF08A24);
        break;
      case _NotificationType.metaUpdate:
        icon = Icons.notifications;
        bgColor = const Color(0xFF65676B);
        break;
      case _NotificationType.reaction:
        icon = Icons.sentiment_dissatisfied;
        bgColor = const Color(0xFFEAB308);
        break;
    }

    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Icon(icon, size: 13, color: Colors.white),
    );
  }

  Widget _buildAvatar(_NotificationItem item) {
    final surfaceVariant =
        Theme.of(context).colorScheme.surfaceContainerHighest;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: item.isMeta ? Colors.white : surfaceVariant,
          backgroundImage:
              item.avatarUrl != null ? NetworkImage(item.avatarUrl!) : null,
          child: item.avatarUrl == null
              ? Icon(
                  item.isMeta ? Icons.all_inclusive : Icons.person,
                  size: 30,
                  color: item.isMeta
                      ? const Color(0xFF1877F2)
                      : Colors.grey.shade600,
                )
              : null,
        ),
        Positioned(
          right: -2,
          bottom: -2,
          child: _buildBadgeIcon(item),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final unreadBg = const Color(0xFF1877F2).withValues(alpha: 0.12);
    final buttonGray = Theme.of(context).colorScheme.surfaceContainerHighest;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {},
          icon: const Icon(Icons.menu),
        ),
        titleSpacing: 0,
        title: const Text(
          'Notifications',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: ListView.builder(
        physics: const ClampingScrollPhysics(),
        itemCount: _items.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return const Padding(
              padding: EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Text(
                'Earlier',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }

          final item = _items[index - 1];
          final showActions = item.type == _NotificationType.pageInvite &&
              item.actionStatus == null;

          return Container(
            color: item.unread ? unreadBg : null,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildAvatar(item),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.3,
                          fontWeight:
                              item.unread ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                      if (item.actionStatus != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          item.actionStatus!,
                          style: TextStyle(
                            fontSize: 13,
                            color: Theme.of(context)
                                .colorScheme
                                .onSurfaceVariant,
                          ),
                        ),
                      ],
                      if (showActions) ...[
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: SizedBox(
                                height: 38,
                                child: FilledButton(
                                  onPressed: () {
                                    setState(() {
                                      item.actionStatus = 'Accepted';
                                      item.unread = false;
                                    });
                                  },
                                  style: FilledButton.styleFrom(
                                    backgroundColor: const Color(0xFF1877F2),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  child: const Text(
                                    'Accept',
                                    style:
                                        TextStyle(fontWeight: FontWeight.w600),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: SizedBox(
                                height: 38,
                                child: FilledButton(
                                  onPressed: () {
                                    setState(() {
                                      item.actionStatus = 'Declined';
                                      item.unread = false;
                                    });
                                  },
                                  style: FilledButton.styleFrom(
                                    backgroundColor: buttonGray,
                                    foregroundColor:
                                        Theme.of(context).colorScheme.onSurface,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  child: const Text(
                                    'Decline',
                                    style:
                                        TextStyle(fontWeight: FontWeight.w600),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                IconButton(
                  onPressed: () {
                    setState(() {
                      item.unread = !item.unread;
                    });
                  },
                  icon: const Icon(Icons.more_horiz),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}