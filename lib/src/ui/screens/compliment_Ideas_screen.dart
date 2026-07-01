import 'package:flutter/material.dart';

const Color kAccentPink = Color(0xFFE94873);


class ComplimentIdeasScreen extends StatefulWidget {
  const ComplimentIdeasScreen({super.key});

  @override
  State<ComplimentIdeasScreen> createState() => _ComplimentIdeasScreenState();
}

class _ComplimentIdeasScreenState extends State<ComplimentIdeasScreen> {
  
  static const Map<String, List<String>> _complimentsByCategory = {
    'Sweet': [
      'Your smile is honestly the best part of my day already.',
      'You seem like the kind of person who makes ordinary days feel warm.',
      'I have a feeling talking to you is going to be easy.',
    ],
    'Playful': [
      'Careful, that grin is doing a lot of damage to my focus.',
      'I feel like you\'d win every game night, and I respect that.',
      'You look like trouble I\'d actually enjoy.',
    ],
    'Admiring': [
      'The way you carry yourself in these photos is genuinely magnetic.',
      'You clearly know exactly who you are — that\'s rare.',
      'I don\'t say this often, but you\'re impressive.',
    ],
    'Flirty': [
      'Not gonna lie, your smile stopped my scroll 😍',
      'You\'re trouble, I can already tell — the good kind.',
      'If you\'re as fun in person as your profile, I\'m in.',
      'I think we\'d make a dangerously good team 💌🍷',
      'You\'ve got a vibe I can\'t quite look away from.',
      'Coffee, you, and good conversation — when\'s good for you?',
    ],
    'Fun': [
      'Quick question: are you as fun as your photos suggest?',
      'I\'d bet you tell great stories. Prove me right?',
      'You look like the friend who makes every plan better.',
    ],
  };

  String _selectedCategory = 'Flirty';
  int _selectedIndex = 2;

  List<String> get _currentCompliments =>
      _complimentsByCategory[_selectedCategory] ?? const [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFF6DCE6),
                    Color(0xFFEDE3F0),
                    Color(0xFFF3F1F6),
                  ],
                  stops: [0.0, 0.35, 1.0],
                ),
              ),
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                children: [
                  _buildTopBar(context),
                  _buildHeaderIcon(),
                  const SizedBox(height: 16),
                  const Text(
                    'Compliment Ideas',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'pick one to make a great first impression',
                    style: TextStyle(fontSize: 14, color: Colors.black54),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                color: const Color(0xFFF7F7F7),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Column(
                    children: [
                      const SizedBox(height: 16),
                      _buildCategoryChips(),
                      const SizedBox(height: 16),
                      _buildComplimentList(),
                    ],
                  ),
                ),
              ),
            ),
            _buildUseButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Container(
      
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: Row(
          children: [
            GestureDetector(
              onTap: () => Navigator.of(context).maybePop(),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.7),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.chevron_left, color: Colors.black87, size: 26),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderIcon() {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: SizedBox(
        width: 72,
        height: 60,
        child: Stack(
          alignment: Alignment.center,
          children: [
            CustomPaint(
              size: const Size(72, 56),
              painter: _BubblePainter(),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(
                  3,
                  (i) => Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: Colors.black87,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChips() {
    final categories = _complimentsByCategory.keys.toList();
    return SizedBox(
      height: 40,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == _selectedCategory;
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategory = category;
                _selectedIndex = 0;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? kAccentPink : Colors.white.withOpacity(0.6),
                borderRadius: BorderRadius.circular(20),
              ),
              alignment: Alignment.center,
              child: Text(
                category,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : Colors.black87,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildComplimentList() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: List.generate(_currentCompliments.length, (index) {
          final isSelected = index == _selectedIndex;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: GestureDetector(
              onTap: () => setState(() => _selectedIndex = index),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color:  isSelected ? kAccentPink.withOpacity(0.4) : Colors.transparent,

                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isSelected ? kAccentPink : Colors.transparent,
                    width: 1.5,
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        _currentCompliments[index],
                        style: const TextStyle(
                          fontSize: 14.5,
                          height: 1.4,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    if (isSelected) ...[
                      const SizedBox(width: 8),
                      Container(
                        width: 20,
                        height: 20,
                        decoration: const BoxDecoration(
                          color: kAccentPink,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.check, color: Colors.white, size: 14),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildUseButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: SizedBox(
        width: double.infinity,
        height: 54,
        child: ElevatedButton(
          onPressed: _currentCompliments.isEmpty
              ? null
              : () => Navigator.of(context).pop(_currentCompliments[_selectedIndex]),
          style: ElevatedButton.styleFrom(
            backgroundColor: kAccentPink,
            foregroundColor: Colors.white,
            elevation: 4,
            shadowColor: kAccentPink.withOpacity(0.5),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          ),
          child: const Text(
            'Use this compliment',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
        ),
      ),
    );
  }
}

class _BubblePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black87
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    final bodyRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height - 12),
      const Radius.circular(20),
    );

    final path = Path()..addRRect(bodyRect);

    // pointer tail at bottom-center
    final tail = Path()
      ..moveTo(size.width * 0.42, size.height - 13)
      ..lineTo(size.width * 0.5, size.height)
      ..lineTo(size.width * 0.58, size.height - 13)
      ..close();

    canvas.drawPath(path, paint);
    canvas.drawPath(tail, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}