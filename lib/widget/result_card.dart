import 'package:flutter/material.dart';

class ResultCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final VoidCallback? onTap;

  const ResultCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
     this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isEmpty = value
        .trim()
        .isEmpty;
    return Card(
      child: ListTile(
        tileColor: Colors.white,
        shape: Border.all(color: Color(0xFF1976D2),),
        title: Text(label,
            style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF6C757D),
                fontWeight: FontWeight.w600),),
        subtitle: Text(
          isEmpty ? '—' : value,
          style: const TextStyle(
            fontSize: 16,
            color: Color(0xFF212529),
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: Icon(icon, color: const Color(0xFF1976D2)),
        onTap: onTap,
      ),
    );
  }
}
// Card
// (
// child: Container(
// margin: const EdgeInsets.symmetric(vertical: 6),
// padding: const EdgeInsets.all(14),
// decoration: BoxDecoration(
// color: Colors.white,
// borderRadius: BorderRadius.circular(14),
// boxShadow: const [
// BoxShadow(
// blurRadius: 10,
// color: Color(0x11000000),
// offset: Offset(0, 6),
// )
// ],
// ),
// child: Row(
// children: [
// Icon(icon, color: const Color(0xFF1976D2)),
// const SizedBox(width: 12),
// Expanded(
// child: Column(
// crossAxisAlignment: CrossAxisAlignment.start,
// children: [
// Text(label,
// style: const TextStyle(
// fontSize: 12,
// color: Color(0xFF6C757D),
// fontWeight: FontWeight.w600)),
// const SizedBox(height: 2),
// Text(
// isEmpty ? '—' : value,
// style: const TextStyle(
// fontSize: 16,
// color: Color(0xFF212529),
// fontWeight: FontWeight.w600,
// ),
// ),
// ],
// ),
// ),
// ],
// ),
// )
// ,
// )