import 'package:flutter/material.dart';
import 'package:style_hub/constants/string_const.dart';
import 'package:style_hub/core/app_colors.dart';

class AppTextStyles {
  static const welcomeTitle = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w500,
    fontSize: 36,
    color: AppColors.blackColor,
    height: 1.0,
  );

  static const welcomeTitleAccent = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w500,
    fontSize: 36,
    color: AppColors.brandAccent,
    height: 1.0,
  );

  static const welcomeSubtitle = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w500,
    fontSize: 20,
    color: AppColors.greyText,
    height: 1.2,
  );

  static const homeGreeting = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w600,
    fontSize: 20,
    color: AppColors.blackColor,
    height: 1.2,
  );

  static const homeUserName = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w500,
    fontSize: 14,
    color: AppColors.mutedGrey,
    height: 1.2,
  );

  static const searchHint = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w500,
    fontSize: 14,
    color: AppColors.mutedGrey,
    height: 1.2,
  );

  static const promoTitle = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w600,
    fontSize: 22,
    color: AppColors.blackColor,
    height: 1.2,
  );

  static const promoSubtitle = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w500,
    fontSize: 14,
    color: AppColors.promoSubtitle,
    height: 1.2,
  );

  static const buyNow = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w600,
    fontSize: 16,
    color: AppColors.primaryBrown,
    height: 1.2,
  );

  static const sectionTitle = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w600,
    fontSize: 24,
    color: AppColors.blackColor,
    height: 1.2,
  );

  static const seeAll = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w600,
    fontSize: 16,
    color: AppColors.primaryBrown,
    decoration: .underline,
    decorationColor: AppColors.primaryBrown,
    height: 1.2,
  );

  static const categoryLabel = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w500,
    fontSize: 14,
    color: AppColors.blackColor,
    height: 1.2,
  );

  static const productName = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w500,
    fontSize: 16,
    color: AppColors.whiteColor,
    height: 1.2,
  );

  static const productPrice = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w600,
    fontSize: 16,
    color: AppColors.whiteColor,
    height: 1.2,
  );

  static const navLabel = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w500,
    fontSize: 16,
    color: AppColors.whiteColor,
  );

  static const detailAppBar = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w500,
    fontSize: 20,
    color: AppColors.whiteColor,
  );

  static const detailTitle = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w500,
    fontSize: 30,
    color: AppColors.whiteColor,
    height: 1.2,
  );

  static const sizeLabel = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w600,
    fontSize: 26,
    color: AppColors.whiteColor,
  );

  static const sizeLabelSelected = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w600,
    fontSize: 26,
    color: AppColors.blackColor,
  );

  static const descriptionTitle = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w500,
    fontSize: 18,
    color: AppColors.descriptionText,
  );

  static const descriptionBody = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w500,
    fontSize: 14,
    color: AppColors.descriptionText,
    height: 1.35,
  );

  static const addToCart = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w400,
    fontSize: 18,
    color: AppColors.addToCartText,
  );

  static const quantity = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w400,
    fontSize: 18,
    color: AppColors.whiteColor,
  );

  static const placeholderTitle = TextStyle(
    fontFamily: StringConst.appFontFamily,
    fontWeight: .w600,
    fontSize: 24,
    color: AppColors.blackColor,
  );
}
