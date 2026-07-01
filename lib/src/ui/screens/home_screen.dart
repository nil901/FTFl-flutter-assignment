import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ftfl_task/src/ui/screens/notifaction_screen.dart';
import 'package:ftfl_task/src/ui/widgets/DatingGoalCard.dart';
import 'package:ftfl_task/src/ui/widgets/about_section.dart';
import 'package:ftfl_task/src/ui/widgets/basic_card.dart';
import 'package:ftfl_task/src/ui/widgets/career_card.dart';
import 'package:ftfl_task/src/ui/widgets/debate_card.dart';
import 'package:ftfl_task/src/ui/widgets/interests_section.dart';
import 'package:ftfl_task/src/ui/widgets/life_style_card.dart';
import 'package:ftfl_task/src/ui/widgets/profile_images_card.dart';
import 'package:ftfl_task/src/ui/widgets/promt.card.dart';
import 'package:ftfl_task/src/ui/widgets/simple_plusure_card.dart';
import 'package:ftfl_task/src/ui/widgets/video_card.dart';
import 'package:ftfl_task/src/utils/rose_icon.dart';
import '../../bloc/user/user_bloc.dart';
import '../../bloc/user/user_event.dart';
import '../../bloc/user/user_state.dart';
import '../widgets/swipe_card_deck.dart';


const Color kAccentPink = Color(0xFFE94873);
const Color kScreenBg = Color.fromARGB(255, 240, 236, 223);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;
  int _currentCardIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kScreenBg,
      appBar: HomeAppBar(),
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //  _buildTopBar(context),
              Expanded(
                child: BlocBuilder<UserBloc, UserState>(
                  builder: (context, state) {
                    if (state.status == UserStatus.loading) {
                      return const Center(
                        child: CircularProgressIndicator(color: kAccentPink),
                      );
                    }
                    if (state.status == UserStatus.failure) {
                      return _buildError(context, state.message);
                    }
                    if (state.users.isEmpty) {
                      return const Center(
                        child: Text(
                          'No more profiles 🙈',
                          style: TextStyle(color: Colors.black54, fontSize: 16),
                        ),
                      );
                    }
          
                    final profiles =
                        state.users.map(ProfileCardData.fromUser).toList();
                    final safeIndex = _currentCardIndex.clamp(
                      0,
                      profiles.length - 1,
                    );
          
                    return SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                           
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.62,
                              child: SwipeCardDeck(
                                users: state.users,
                                onIndexChanged: (index) {
                                  setState(() => _currentCardIndex = index);
                                },
                              ),
                            ),
                          
                            SizedBox(height: 20),
                            AboutSection(),
                            const Text(
                              "THE BASICS ",
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 2,
                                color: Color(0xffD65B66),
                              ),
                            ),
          SizedBox(height: 10),
                            BasicsCard(),
                            roseIcon(),
                            VideoIntroCard(),
                            roseIcon(),
                            PromptCard(),
                            roseIcon(),
                            CareerCard(),
                            roseIcon(),
                        
                            SimplePleasureCard(),
                            SizedBox(height: 10),

                            roseIcon(),
                        
                            // SizedBox(height: 15),
                        
                            SizedBox(height: 20),
                        
                            InterestsSection(),
                            SizedBox(height: 10),
                        
                            roseIcon(),
                        
                            SizedBox(height: 20),
                        
                            LifestyleCard(),
                            SizedBox(height: 10),
                        
                            roseIcon(),
                        
                            SizedBox(height: 15),
                        
                            DatingGoalCard(),
                            SizedBox(height: 15),

                            // roseIcon(),
                        
                            ProfileImageCard(image:"assets/Images/profile.jpg"),
                            SizedBox(height: 15),
                        
                            DebateCard(),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- TOP BAR ----------------
  Widget _buildTopBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const Icon(Icons.menu, color: Colors.black87, size: 26),
          const SizedBox(width: 12),
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 12,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.circle, color: kAccentPink, size: 8),
                  SizedBox(width: 6),
                  Text(
                    'Daily 25',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const Spacer(),
          _topIconButton(Icons.bolt, Colors.amber.shade700),
          const SizedBox(width: 8),
          _topIconButton(Icons.workspace_premium, Colors.deepPurple),
          const SizedBox(width: 8),
          Stack(
            clipBehavior: Clip.none,
            children: [
              _topIconButton(Icons.notifications_none, Colors.black87),
              Positioned(
                right: 4,
                top: 4,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: kAccentPink,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _topIconButton(IconData icon, Color color) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Icon(icon, color: color, size: 20),
    );
  }

  Widget _buildError(BuildContext context, String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Something went wrong',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 16),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: kAccentPink),
              onPressed:
                  () =>
                      context.read<UserBloc>().add(const UserFetchRequested()),
              child: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- BOTTOM NAV ----------------
  Widget _buildBottomNav() {
    final items = [
      ('Home', Icons.home_rounded),
      ('Date Now', Icons.play_circle_outline),
      ('Admirers', Icons.favorite_border),
      ('Chat', Icons.chat_bubble_outline),
      ('Events', Icons.calendar_today_outlined),
    ];

    return SafeArea(
      top: false,
      child: Container(
        height: 68,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24),
            topRight: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 20,
              offset: Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(items.length, (index) {
            final isActive = index == _navIndex;
            final (label, icon) = items[index];
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => setState(() => _navIndex = index),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    icon,
                    color: isActive ? kAccentPink : Colors.black38,
                    size: 24,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                      color: isActive ? kAccentPink : Colors.black38,
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(74);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      toolbarHeight: 74,
      backgroundColor: Colors.white,
      automaticallyImplyLeading: false,
      titleSpacing: 12,
      title: Row(
        children: [
          _circleButton(Icons.menu,context),

          // const Spacer(),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(radius: 3, backgroundColor: kAccentPink),
                SizedBox(width: 8),
                Text(
                  "Daily 25",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 16),
          _circleImageButton("assets/Icons/bolt.png"),

          const SizedBox(width: 10),

          _circleButton(Icons.tune,context),
          const SizedBox(width: 10),

          Stack(
            children: [
              _circleButton(Icons.notifications_none,context),
              Positioned(
                top: 2,
                right: 2,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: kAccentPink,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _circleButton(IconData icon,context) {
    return InkWell(
      onTap: () {
        Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const NotificationsScreen(),
      ),
    );
      },
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Icon(icon, size: 20, color: Colors.black87),
      ),
    );
  }

  Widget _circleImageButton(String images) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Image.asset(images, width: 15, height: 15),
      ),
    );
  }
}
