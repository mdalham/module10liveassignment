import 'package:flutter/material.dart';

class CustomListTile extends StatelessWidget {
  final String title;
  final int subtitle;
  final int? subMaxLines;

  const CustomListTile({
    super.key,
    required this.title,
    required this.subtitle,
    this.subMaxLines,
  });



  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black12,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.white
        )
      ),
      child: ListTile(
        leading: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Container(
              height: 36,
              width: 36,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.08),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Colors.white.withOpacity(0.5),
                )
              ),
              child: Icon(Icons.person, color: Colors.grey.shade700, size: 26),
            ),

          ],
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          subtitle.toString(),
          style: const TextStyle(fontSize: 12),
          maxLines: subMaxLines,
        ),
        trailing: const Icon(Icons.phone,color: Colors.blue,),
        ),
    );
  }
}
