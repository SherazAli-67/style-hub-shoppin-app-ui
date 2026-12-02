import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:style_hub/constants/number_constant.dart';
import 'package:style_hub/constants/string_const.dart';
import 'package:style_hub/core/app_colors.dart';
import 'package:style_hub/core/app_textstyles.dart';
import 'package:style_hub/core/asset_res.dart';
import 'package:style_hub/routing/router.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Padding(
          padding: .fromLTRB(NumberConstant.horizontalPadding, 16, NumberConstant.horizontalPadding, 16),
          child: Column(
            spacing: 24,
            children: [
              Expanded(flex: 5, child: _buildImageCollage(),),
              Column(
                spacing: 19,
                children: [
                  _buildTitle(),
                  Text(StringConst.welcomeTagline, style: AppTextStyles.welcomeSubtitle, textAlign: .center,),
                ],
              ),
              _buildCtaButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImageCollage() {
    return Row(
      spacing: NumberConstant.welcomeImageGap,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: .circular(NumberConstant.welcomePillRadius),
            child: Image.asset(AssetRes.welcomeImg1, fit: .cover, width: double.infinity, height: double.infinity,),
          ),
        ),
        Expanded(
          child: Column(
            spacing: NumberConstant.welcomeImageGap,
            children: [
              Expanded(
                flex: 311,
                child: ClipRRect(
                  borderRadius: .circular(NumberConstant.welcomePillRadius),
                  child: Image.asset(AssetRes.welcomeImg2, fit: .cover, width: double.infinity, height: double.infinity,),
                ),
              ),
              Expanded(
                flex: 181,
                child: ClipOval(
                  child: Image.asset(AssetRes.welcomeImg3, fit: .cover, width: double.infinity, height: double.infinity,),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTitle() {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: StringConst.welcomeTo, style: AppTextStyles.welcomeTitle,),
          TextSpan(text: StringConst.appTitle, style: AppTextStyles.welcomeTitleAccent,),
        ],
      ),
      textAlign: .center,
    );
  }

  Widget _buildCtaButton(BuildContext context) {
    return GestureDetector(
      onTap: () => context.go(NamedRoutes.home.routeName),
      child: Stack(
        alignment: .center,
        children: [
          SvgPicture.asset(AssetRes.icWelcomeCtaBg,),
          SvgPicture.asset(AssetRes.icArrowRight,),
        ],
      ),
    );
  }
}
