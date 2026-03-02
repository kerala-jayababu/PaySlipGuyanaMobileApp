import 'package:flutter/material.dart';

RoundedRectangleBorder roundedRectangleBorder({required double radius}) {
  return RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(
      bottom: Radius.circular(radius),
    ),
  );
}

BoxDecoration boxDecorationCircle({color}) {
  return BoxDecoration(
      shape: BoxShape.circle,
      color:color);
}

BoxDecoration boxDecorationCircleBorder({color,borderColor,borderWidth}) {
  return BoxDecoration(
      shape: BoxShape.circle,
      color: color,
      border:
      Border.all(width: borderWidth, color:borderColor));
}

BoxDecoration boxDecoration({color,radius}) {
  return BoxDecoration(color: color,
      borderRadius: BorderRadius.all(Radius.circular(radius)));
}

BoxDecoration boxDecoration2({color,radius}) {
  return BoxDecoration(color: color,
      borderRadius: BorderRadius.only(bottomRight: Radius.circular(radius),bottomLeft: Radius.circular(radius)));
}
BoxDecoration boxDecoration3({color,radius}) {
  return BoxDecoration(color: color,
      borderRadius: BorderRadius.only(topRight: Radius.circular(radius),bottomRight: Radius.circular(radius)));
}

BoxDecoration boxDecoration5({color,radius}) {
  return BoxDecoration(color: color,
      borderRadius: BorderRadius.only(topLeft: Radius.circular(radius),bottomLeft: Radius.circular(radius)));
}

BoxDecoration boxDecoration6({color,radius}) {
  return BoxDecoration(color: color,
      borderRadius: BorderRadius.only(topLeft: Radius.circular(radius),bottomLeft: Radius.circular(radius),
      topRight: Radius.circular(radius),
      ));
}

BoxDecoration boxDecoration4({color,radius,borderColor}) {
  return BoxDecoration(color: color,
      border: Border.all(color:borderColor,width: 0.5),
      borderRadius: BorderRadius.only(topRight: Radius.circular(radius),topLeft: Radius.circular(radius)));
}

BoxDecoration boxDecoration7({color,radius,borderColor}) {
  return BoxDecoration(color: color,
      border: Border.all(color:borderColor,width: 0.5),
      borderRadius: BorderRadius.only(bottomRight: Radius.circular(radius),bottomLeft: Radius.circular(radius)));
}

BoxDecoration boxDecorationBorder({color,borderColor,radius}) {
  return BoxDecoration(color: color,
      border: Border.all(color:borderColor,width: 1),
      borderRadius: BorderRadius.all(Radius.circular(radius)));
}

BoxDecoration boxDecorationBorder2({color,borderColor,borderWidth,radius}) {
  return BoxDecoration(color: color,
      border: Border.all(color:borderColor,width: borderWidth),
      borderRadius: BorderRadius.all(Radius.circular(radius)));
}

final OutlineInputBorder commonBorder = OutlineInputBorder(
  borderRadius: BorderRadius.circular(5),
  borderSide: const BorderSide(
    color: Colors.black12,
    width: 1,
  ),
);
