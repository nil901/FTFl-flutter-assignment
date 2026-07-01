import 'dart:ui';

import 'package:flutter/material.dart';

class NewMatch {
  final String name;
  final Color color;
  final String imageUrl;
  final bool isNew;
  final IconData? badgeIcon;
  final Color? badgeColor;
  NewMatch(this.name, this.color, this.imageUrl,
      {this.isNew = false, this.badgeIcon, this.badgeColor});
}

class ChatItem {
  final String name;
  final int age;
  final Color avatarColor;
  final String imageUrl;
  final int matchPercent;
  final String preview;
  final String time;
  final bool online;
  final double progress; // 0..1
  final String progressLabel;
  final bool isTyping;
  final int? unreadCount;
  final IconData? trailingIcon;
  final Color? trailingIconColor;
  final Color progressColor;

  ChatItem({
    required this.name,
    required this.age,
    required this.avatarColor,
    required this.imageUrl,
    required this.matchPercent,
    required this.preview,
    required this.time,
    required this.online,
    required this.progress,
    required this.progressLabel,
    this.isTyping = false,
    this.unreadCount,
    this.trailingIcon,
    this.trailingIconColor,
    this.progressColor = const Color(0xFFE94F80),
  });
}