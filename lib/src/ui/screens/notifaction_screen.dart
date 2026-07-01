import 'package:flutter/material.dart';
import 'package:ftfl_task/src/data/enum/enum.dart';
import 'package:ftfl_task/src/data/models/notifaction_model.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});
  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  int _selectedFilter = 0;
  final List<String> _filters = [
    'All  56',
    'Likes & roses',
    'Matches',
    'Gifts',
    'Dates',
  ];

  final List<NotifItem> _items = [
    NotifItem(
      imageUrl: 'https://i.pravatar.cc/150?img=13',
      avatarBgColor: const Color(0xFFB78BE0),
      badgeType: NotifBadgeType.rose,
      badgeColor: const Color(0xFFE94F80),
      boldPart: 'Dev, 27',
      titleRich: 'sent you a Rose',
      quote: '"Your trekking photos sold me — let\'s swap trail stories."',
      time: '12 min ago',
      unread: true,
      buttonLabel: 'View profile',
    ),
    NotifItem(
      imageUrl: 'https://i.pravatar.cc/150?img=12',
      avatarBgColor: const Color(0xFF8FB6E0),
      badgeType: NotifBadgeType.star,
      badgeColor: const Color(0xFFFFA726),
      boldPart: 'Arjun, 28',
      titleRich: 'complimented your About',
      quote: '"Equally driven and equally curious — that line got me."',
      time: '3 h ago',
      unread: false,
    ),
    NotifItem(
      imageUrl: 'https://i.pravatar.cc/150?img=47',
      avatarBgColor: const Color(0xFFE0A6C8),
      badgeType: NotifBadgeType.heart,
      badgeColor: const Color(0xFF4CAF50),
      boldPart: "It's a match with Aanya, 25",
      titleRich: '',
      quote: 'You both liked each other. Say hello before the spark fades.',
      time: '40 min ago',
      unread: true,
      buttonLabel: 'Send a message',
    ),
    NotifItem(
      imageUrl: 'https://i.pravatar.cc/150?img=44',
      avatarBgColor: const Color(0xFF9AA6B2),
      badgeType: NotifBadgeType.message,
      badgeColor: const Color(0xFFE94F80),
      boldPart: 'Elena, 23',
      titleRich: 'sent you a message',
      quote: '"Haha okay that café pick was elite. When are you free?"',
      time: '1 h ago',
      unread: false,
    ),
    NotifItem(
      imageUrl: null,
      avatarBgColor: const Color(0xFFE7C9A0),
      badgeType: NotifBadgeType.calendar,
      badgeColor: const Color(0xFFE7C9A0),
      boldPart: 'Kabir',
      titleRich: 'approved your date request',
      quote: 'Coffee at Blue Tokai - Today, 7:00 PM - Koregaon Park',
      time: '2 h ago',
      unread: true,
      buttonLabel: 'Open chat',
    ),
  ];

@override
Widget build(BuildContext context) {
  return Scaffold(
    body: SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 4),
          _buildSubtitle(),
          const SizedBox(height: 16),
          _buildFilterChips(),
          const SizedBox(height: 14),
          _buildSectionLabel('TODAY'),
          const SizedBox(height: 8),
          Expanded(child: _buildList()),
        ],
      ),
    ),
  );
}

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
        GestureDetector(
  onTap: () {
    Navigator.pop(context);
  },
  child: Container(
    width: 40,
    height: 40,
    decoration: BoxDecoration(
      color: const Color(0xFFF4F4F4),
      shape: BoxShape.circle,
    ),
    child: const Icon(
      Icons.arrow_back_ios_new_rounded,
      size: 18,
      color: Colors.black87,
    ),
  ),
),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'Notifications',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          const Text(
            'Mark all read',
            style: TextStyle(
              color: Color(0xFFE94F80),
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubtitle() {
    return const Padding(
      padding: EdgeInsets.only(left: 48),
      child: Text(
        '9 new updates',
        style: TextStyle(color: Colors.grey, fontSize: 13),
      ),
    );
  }

  Widget _buildFilterChips() {
    return SizedBox(
      height: 34,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final selected = _selectedFilter == index;
          return GestureDetector(
            onTap: () => setState(() => _selectedFilter = index),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                color: selected ? const Color(0xFF2B2B2B) : Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              alignment: Alignment.center,
              child: Text(
                _filters[index],
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: selected ? Colors.white : Colors.black54,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionLabel(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
          color: Colors.black54,
        ),
      ),
    );
  }

  Widget _buildList() {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 20),
      itemCount: _items.length,
      itemBuilder: (context, index) => _buildCard(_items[index]),
    );
  }

  IconData _iconFor(NotifBadgeType t) {
    switch (t) {
      case NotifBadgeType.rose:
        return Icons.local_florist;
      case NotifBadgeType.star:
        return Icons.star;
      case NotifBadgeType.heart:
        return Icons.favorite;
      case NotifBadgeType.message:
        return Icons.chat_bubble;
      case NotifBadgeType.calendar:
        return Icons.calendar_today;
    }
  }

  Widget _buildAvatar(NotifItem item) {
    if (item.imageUrl == null) {
      // Calendar-style icon avatar (Kabir)
      return Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: const Color(0xFFF3E0C4),
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Icon(
          Icons.calendar_today,
          color: Color(0xFFC98A3B),
          size: 22,
        ),
      );
    }
    return Stack(
      clipBehavior: Clip.none,
      children: [
        CircleAvatar(
          radius: 26,
          backgroundColor: item.avatarBgColor,
          backgroundImage: NetworkImage(item.imageUrl!),
        ),
        Positioned(
          bottom: -2,
          right: -2,
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: item.badgeColor,
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFF5F3F5), width: 2),
            ),
            child: Icon(
              _iconFor(item.badgeType),
              size: 11,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCard(NotifItem item) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildAvatar(item),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    style: const TextStyle(
                      fontSize: 14.5,
                      color: Colors.black87,
                      height: 1.3,
                    ),
                    children: [
                      TextSpan(
                        text: item.boldPart,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      if (item.titleRich.isNotEmpty)
                        TextSpan(text: ' ${item.titleRich}'),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.quote,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                    fontStyle: FontStyle.italic,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item.time,
                  style: TextStyle(fontSize: 11.5, color: Colors.grey[500]),
                ),
                if (item.buttonLabel != null) ...[
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 32,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE94F80),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: Text(
                        item.buttonLabel!,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (item.unread)
            Padding(
              padding: const EdgeInsets.only(left: 6, top: 2),
              child: Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFFE94F80),
                  shape: BoxShape.circle,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
