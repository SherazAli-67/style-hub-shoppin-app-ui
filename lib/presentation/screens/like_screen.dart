import 'package:flutter/material.dart';
import 'package:style_hub/constants/string_const.dart';
import 'package:style_hub/core/app_textstyles.dart';

class LikeScreen extends StatelessWidget {
  const LikeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(child: Text(StringConst.likePlaceholder, style: AppTextStyles.placeholderTitle,),),
      ),
    );
  }
}
