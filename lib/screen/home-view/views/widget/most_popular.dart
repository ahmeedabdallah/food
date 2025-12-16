import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MostPopular extends StatelessWidget {
  const MostPopular({super.key , required this.pathImage , required this.title , required this.type});
  final String pathImage;
  final String title;
  final String type;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsetsDirectional.only(end: 17),
      child: SizedBox(
        width: 240.w,
        child: Column(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                image: DecorationImage(image: NetworkImage(pathImage),fit: BoxFit.cover)
              ),
            ),
            Text(title),
            Text(type)

          ],
        ),
      ),
    );
  }
}
