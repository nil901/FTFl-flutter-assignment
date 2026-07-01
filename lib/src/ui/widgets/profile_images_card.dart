import 'package:flutter/material.dart';
import 'package:ftfl_task/src/utils/bottom_box.dart';

class ProfileImageCard extends StatelessWidget {
  final String image;

  const ProfileImageCard({
    super.key,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        showModalBottomSheet(
          
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (_) => const ComplimentBottomSheet(),
        );
      },
      child: Container(
       // margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          boxShadow: const [
            BoxShadow(
              color: Color(0x15000000),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: AspectRatio(
            aspectRatio: 0.82,
            child: Image.asset(
              image,
              fit: BoxFit.cover,
             
            ),
          ),
        ),
      ),
    );
  }
}