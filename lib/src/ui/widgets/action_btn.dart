// class _ActionButton extends StatelessWidget {
//   final IconData icon;
//   final Color color;
//   final VoidCallback onTap;
//   final bool small;
//   const _ActionButton({
//     required this.icon,
//     required this.color,
//     required this.onTap,
//     this.small = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final size = small ? 46.0 : 58.0;
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: size,
//         height: size,
//         decoration: BoxDecoration(
//           color: const Color(0xFF1E1E1E),
//           shape: BoxShape.circle,
//           boxShadow: [
//             BoxShadow(
//                 color: Colors.black.withOpacity(0.4),
//                 blurRadius: 8,
//                 offset: const Offset(0, 4)),
//           ],
//         ),
//         child: Icon(icon, color: color, size: small ? 20 : 26),
//       ),
//     );
//   }
// }
