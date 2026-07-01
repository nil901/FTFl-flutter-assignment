import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:ftfl_task/src/ui/screens/chat_screen.dart';
import 'package:ftfl_task/src/utils/bottom_box.dart';
import '../../data/models/user_model.dart';
// import '../screens/home_screen.dart' show kAccentPink;
class ProfileCardData {
  final String name;
  final int age;
  final String imageUrl;
  final String city;
  final String distance;
  final String profession;
  final String height;
  final String relationshipType;
  final int matchPercent;
  final int trustPercent;
  final String replyTime;
  final bool verified;

  const ProfileCardData({
    required this.name,
    required this.age,
    required this.imageUrl,
    required this.city,
    required this.distance,
    required this.profession,
    required this.height,
    required this.relationshipType,
    required this.matchPercent,
    required this.trustPercent,
    required this.replyTime,
    this.verified = false,
  });

  factory ProfileCardData.fromUser(UserModel user) {
    return ProfileCardData(
      name: user.fullName,
      age: user.age,
      imageUrl: user.picture,
      city: user.city,
      distance: user.country, 
      profession: 'Content Creator', 
      height: '', 
      relationshipType: 'Serious relationship', 
      matchPercent: 77,       trustPercent: 98, 
      replyTime: '~5m Reply', 
      verified: user.isOnline,
    );
  }
}

class SwipeCardDeck extends StatefulWidget {
  final List<UserModel> users;
  const SwipeCardDeck({super.key, required this.users, required Null Function(dynamic index) onIndexChanged});

  @override
  State<SwipeCardDeck> createState() => _SwipeCardDeckState();
}

class _SwipeCardDeckState extends State<SwipeCardDeck> {
  final CardSwiperController _controller = CardSwiperController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool _onSwipe(int previousIndex, int? currentIndex, CardSwiperDirection direction) {
    return true;
  }

  void _onLikeTap() {
     showModalBottomSheet(
          
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (_) => const ComplimentBottomSheet(),
        );
   // _controller.swipe(CardSwiperDirection.right);
  }

  void _onUndoTap() {
    _controller.undo();
  }

  @override
  Widget build(BuildContext context) {
    final cards = widget.users.map(ProfileCardData.fromUser).toList();

    if (cards.isEmpty) {
      return const Center(
        child: Text(
          'No more profiles 🙈',
          style: TextStyle(color: Colors.black54, fontSize: 16),
        ),
      );
    }

    return Stack(
      children: [
        CardSwiper(
          controller: _controller,
          cardsCount: cards.length,
          onSwipe: _onSwipe,
          isLoop: true,
          numberOfCardsDisplayed: cards.length < 3 ? cards.length : 3,
          threshold: 60,
          padding: EdgeInsets.zero,
          duration: const Duration(milliseconds: 400),
          cardBuilder: (context, index, percentX, percentY) {
            final profile = cards[index];
            return GestureDetector(
              onTap: () {
                 showModalBottomSheet(
          
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (_) => const ComplimentBottomSheet(),
        );
              },
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: _ProfileCard(data: profile, onUndoTap: _onUndoTap),
              ),
            );
          },
        ),
        // floating like button, overlapping the bottom-right corner
        Positioned(
          right: 8,
          bottom: 8,
          child: GestureDetector(
            onTap: _onLikeTap,
            child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: const [
                  BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, 4)),
                ],
              ),
              child: const Center(
                child: Text('🌹', style: TextStyle(fontSize: 26)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ProfileCard extends StatelessWidget {
  final ProfileCardData data;
  final VoidCallback onUndoTap;
  const _ProfileCard({required this.data, required this.onUndoTap});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.network(
          data.imageUrl,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            color: Colors.grey.shade800,
            child: const Icon(Icons.person, size: 100, color: Colors.white54),
          ),
        ),
        // bottom gradient for text legibility
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                stops: const [0.5, 1.0],
              ),
            ),
          ),
        ),
        // top-left undo / rewind
        Positioned(
          top: 16,
          left: 16,
          child: _circleIconButton(Icons.replay, onUndoTap),
        ),
        // top-right 3-dot menu
        Positioned(
          top: 16,
          right: 16,
          child: _circleIconButton(Icons.more_vert, () {}),
        ),
        // bottom info block
        Positioned(
          left: 20,
          right: 20,
          bottom: 24,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _badge(Icons.circle, kAccentPink, '${data.matchPercent}% Match'),
                  _badge(Icons.circle, Colors.greenAccent, '${data.trustPercent}% Trust'),
                  _badge(Icons.circle, Colors.orangeAccent, data.replyTime),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                '${data.name} ${data.age}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              _infoRow(Icons.location_on_outlined, '${data.city}, ${data.distance}'),
              const SizedBox(height: 4),
              _infoRow(
                Icons.work_outline,
                data.height.isEmpty ? data.profession : '${data.profession} · ${data.height}',
              ),
              const SizedBox(height: 4),
              _infoRow(Icons.favorite_border, data.relationshipType),
            ],
          ),
        ),
      ],
    );
  }

  Widget _circleIconButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.black, size: 18),
      ),
    );
  }

  Widget _badge(IconData dotIcon, Color dotColor, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black45,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(dotIcon, color: dotColor, size: 8),
          const SizedBox(width: 6),
          Text(text, style: const TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: 14),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(color: Colors.white70, fontSize: 13)),
      ],
    );
  }
}