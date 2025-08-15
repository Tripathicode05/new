import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:myapp/domain/constants/appcolors.dart';
import 'package:myapp/domain/constants/cubits/themecubits.dart';
import 'package:myapp/screens/login_screen/login_screen.dart';
import 'package:myapp/screens/widgets/uihelper.dart';

class OnBoardingScreen extends StatelessWidget {
  const OnBoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? AppColors.scaffolddark
            : AppColors.scaffoldlight,
        actions: [
          IconButton(
              onPressed: () {
                BlocProvider.of<ThemeCubit>(context).toggletheme();
              },
              icon: Icon(Icons.dark_mode))
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            UiHelper.CustomImage(imgurl: "onboarding.png"),
            SizedBox(
              height: 20,
            ),
            UiHelper.customtext(
                text: "Connect easily with",
                fontsize: 24,
                fontfamily: "bold",
                fontweight: FontWeight.bold,
                context: context),
            UiHelper.customtext(
                text: "your family and friends ",
                fontsize: 24,
                fontfamily: "bold",
                fontweight: FontWeight.bold,
                context: context),
            UiHelper.customtext(
                text: "over countries.",
                fontsize: 24,
                fontfamily: "bold",
                fontweight: FontWeight.bold,
                context: context)
          ],
        ),
      ),
      floatingActionButton: UiHelper.CustomButton(
          buttonnname: "Start Messaging",
          callback: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => LoginScreen()));
          }, context: context),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
