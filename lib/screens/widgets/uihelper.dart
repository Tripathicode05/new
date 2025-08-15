/*import 'package:flutter/material.dart';
import 'package:myapp/domain/constants/appcolors.dart';

class UiHelper {
  static CustomImage({required String imgurl}) {
    return Image.asset("assets/images/$imgurl");
  }

  static customtext(
      {required String text,
      required double fontsize,
      String? fontfamily,
      FontWeight? fontweight,
      Color? color,
      required BuildContext context}) {
    return Text(
      text,
      style: TextStyle(
          fontSize: fontsize,
          fontFamily: fontfamily ?? "regular",
          color: color ??
              (Theme.of(context).brightness == Brightness.dark
                  ? AppColors.textdarkmode
                  : AppColors.textlightmode),
          fontWeight: fontweight ?? FontWeight.normal),
    );
  }

  static CustomButton(
      {required String buttonnname,
      required VoidCallback callback,
      Color? buttoncolor}) {
    return SizedBox(
      height: 45,
      width: 350,
      child: ElevatedButton(
          onPressed: () {
            callback();
          },
          style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.buttonlightmode,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30))),
          child: Text(
            buttonnname,
            style: TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontFamily: "bold"),
          )),
    );
  }

  static CustomTextField(
      {required TextEditingController controller,
      required String text,
      required TextInputType textinputtype,
      required BuildContext context,
      required IconData icondata}) {
    return Container(
      height: 45,
      width: 360,
      decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? AppColors.containerdarkmode
              : AppColors.containerlightmode,
          borderRadius: BorderRadius.circular(7)),
      child: TextField(
        controller: controller,
        keyboardType: textinputtype,
        decoration: InputDecoration(
            hintText: text,
            prefixIcon: Icon(
              icondata,
              color: AppColors.iconlight,
            ),
            hintStyle: TextStyle(
                color: Theme.of(context).brightness == Brightness.dark
                    ? AppColors.hintdarkmode
                    : AppColors.hintlightmode,
                fontSize: 14),
            border: InputBorder.none),
      ),
    );
  }
}

*/
import 'package:flutter/material.dart';
import 'package:myapp/domain/constants/appcolors.dart';

class UiHelper {
  static CustomImage({required String imgurl}) {
    return Image.asset("assets/images/$imgurl");
  }

  static customtext({
    required String text,
    required double fontsize,
    String? fontfamily,
    FontWeight? fontweight,
    Color? color,
    required BuildContext context,
  }) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontsize,
        fontFamily: fontfamily ?? "regular",
        color: color ??
            (Theme.of(context).brightness == Brightness.dark
                ? AppColors.textdarkmode
                : AppColors.textlightmode),
        fontWeight: fontweight ?? FontWeight.normal,
      ),
    );
  }

  static CustomButton({
    required String buttonnname,
    required VoidCallback callback,
    Color? buttoncolor,
    required BuildContext context, // Context yahan zaroori hai
  }) {
    return SizedBox(
      height: 45,
      width: 350,
      child: ElevatedButton(
        onPressed: () {
          callback();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: buttoncolor ??
              (Theme.of(context).brightness == Brightness.dark
                  ? AppColors.buttondarkmode
                  : AppColors.buttonlightmode),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(
          buttonnname,
          style: const TextStyle(
            fontSize: 16,
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontFamily: "bold",
          ),
        ),
      ),
    );
  }

  static CustomTextField({
    required TextEditingController controller,
    required String text,
    required TextInputType textinputtype,
    required BuildContext context, // Context yahan zaroori hai
    required IconData icondata,
  }) {
    return Container(
      height: 45,
      width: 360,
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark
            ? AppColors.containerdarkmode
            : AppColors.containerlightmode,
        borderRadius: BorderRadius.circular(7),
      ),
      child: TextField(
        controller: controller,
        keyboardType: textinputtype,
        style: TextStyle(
          color: Theme.of(context).brightness == Brightness.dark
              ? AppColors.textdarkmode
              : AppColors.textlightmode,
        ),
        decoration: InputDecoration(
          hintText: text,
          prefixIcon: Icon(
            icondata,
            color: Theme.of(context).brightness == Brightness.dark
                ? AppColors.hintdarkmode
                : AppColors.hintlightmode,
          ),
          hintStyle: TextStyle(
            color: Theme.of(context).brightness == Brightness.dark
                ? AppColors.hintdarkmode
                : AppColors.hintlightmode,
            fontSize: 14,
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 10.0),
        ),
      ),
    );
  }
}