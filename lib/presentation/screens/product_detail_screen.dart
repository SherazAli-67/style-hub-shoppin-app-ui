import 'package:flutter/material.dart';
import 'package:style_hub/constants/string_const.dart';
import 'package:style_hub/core/app_textstyles.dart';

class ProductDetailScreen extends StatelessWidget {
  final String productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(child: Text(StringConst.productDetail, style: AppTextStyles.placeholderTitle,),),
      ),
    );
  }
}
