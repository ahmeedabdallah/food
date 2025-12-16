import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SliderUp extends StatelessWidget {
  const SliderUp({super.key, required this.imagePath, required this.title , required this.author});
  final String imagePath;
  final String title;
  final String author;
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomLeft,
      children: [
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(imagePath),
                fit: BoxFit.cover,
              ),
              borderRadius: BorderRadius.circular(8.r),
            ),
          ),
        ),
        Container(
          color:Colors.black.withAlpha(76),
          padding: REdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(child: Text(title,style: TextStyle(color: Colors.white),)),
              SizedBox(width: 16.w),
              Text(author,style: TextStyle(color: Colors.white)),
            ],
          ),
        ),
      ],
    );
  }
}
