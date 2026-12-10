import '../widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    Widget leading;
    if (icon != null) {
      leading = icon!;
    } else if (imageUrl?.startsWith('assets/') == true) {
      leading = CircleAvatar(
        radius: 20.r,
        backgroundImage: AssetImage(imageUrl!),
      );
    } else if (imageUrl != null) {
      leading = CircleAvatar(
        radius: 20.r,
        backgroundImage: NetworkImage(imageUrl!),
      );
    } else {
      leading = Icon(Icons.person, size: 40.sp);
    }

    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          leading,
          SizedBox(width: ScreenUtil().setWidth(8)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: name,
                  fontSize: ScreenUtil().setSp(18),
                  fontWeight: FontWeight.w800,
                ),
                CustomText(text: post, fontSize: ScreenUtil().setSp(11)),
                CustomText(text: description, fontSize: ScreenUtil().setSp(9)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class Notification extends StatelessWidget {
  const Notification({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
  });
  final String name;
  final String post;
  final String description;
  final String? imageUrl;

  ImageProvider<Object>? _imageProvider() {
    final value = imageUrl?.trim();
    if (value == null || value.isEmpty) {
      return null;
    }
    if (value.startsWith('http://') || value.startsWith('https://')) {
      return NetworkImage(value);
    }
    return AssetImage(value);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        children: [
          // LABACT3 Enhancement 1: Notification avatars support asset,
          // network, and empty values with a person icon fallback.
          CircleAvatar(
            radius: 20.r,
            backgroundColor: Colors.grey[300],
            backgroundImage: _imageProvider(),
            child: _imageProvider() == null
                ? Icon(Icons.person, size: 40.sp)
                : null,
          ),
          SizedBox(width: ScreenUtil().setWidth(8)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: name,
                fontSize: ScreenUtil().setSp(18),
                color: Colors.black,
                fontWeight: FontWeight.w800,
              ),
              CustomText(
                text: 'Posted: $post',
                fontSize: ScreenUtil().setSp(11),
                color: Colors.black,
              ),
              CustomText(
                text: description,
                fontSize: ScreenUtil().setSp(9),
                color: Colors.black,
              ),
            ],
          ),
          const Spacer(),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
