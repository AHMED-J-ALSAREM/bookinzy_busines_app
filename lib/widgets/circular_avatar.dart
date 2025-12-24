import 'package:bookinzy/config/app_config.dart';
import 'package:circular_profile_avatar/circular_profile_avatar.dart';
import 'package:flutter/material.dart';

class CircularAvatar extends StatefulWidget {
  double radius;
  String? url;

  CircularAvatar({super.key, required this.radius, this.url});

  @override
  State<CircularAvatar> createState() => _CircularAvatarState();
}

class _CircularAvatarState extends State<CircularAvatar> {
  @override
  Widget build(BuildContext context) {
    return CircularProfileAvatar(
      (widget.url != null)
          ? (widget.url!.isNotEmpty)
              ? widget.url!
              : 'https://avatars0.githubusercontent.com/u/8264639?s=460&v=4'
          : 'https://avatars0.githubusercontent.com/u/8264639?s=460&v=4',
      radius: widget.radius,
      backgroundColor: Colors.transparent,
      borderWidth: 2,
      initialsText: Text(
        "IM",
        style: TextStyle(fontSize: 14, color: Colors.white),
      ),
      borderColor: primaryColor,
      elevation: 5.0,
      cacheImage: true,
      imageFit: BoxFit.cover,
      onTap: () {
        print('adil');
      },
      errorWidget:
          (BuildContext context, String exception, Object? stackTrace) {
        return Center(
          child: Icon(
            Icons.error,
            size: 25,
            color: Colors.white,
          ),
        );
      },
    );
  }
}
