import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:style_hub/constants/number_constant.dart';
import 'package:style_hub/constants/string_const.dart';
import 'package:style_hub/core/app_colors.dart';
import 'package:style_hub/core/app_data.dart';
import 'package:style_hub/core/app_textstyles.dart';
import 'package:style_hub/core/asset_res.dart';
import 'package:style_hub/core/motion_constants.dart';
import 'package:style_hub/presentation/providers/product_detail_provider.dart';
import 'package:style_hub/presentation/widgets/circle_avatar_image.dart';
import 'package:style_hub/presentation/widgets/pressable_scale.dart';

class ProductDetailScreen extends StatelessWidget {
  final String productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProductDetailProvider(productId),
      child: const _ProductDetailView(),
    );
  }
}

class _ProductDetailView extends StatelessWidget {
  const _ProductDetailView();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ProductDetailProvider>();
    final product = provider.product;
    return Scaffold(
      backgroundColor: AppColors.detailGradientEnd,
      body: Stack(
        fit: .expand,
        children: [
          Positioned.fill(
            child: Hero(
              tag: 'product-image-${product.id}',
              child: Material(
                type: .transparency,
                child: product.isAssetImg
                    ? Image.asset(
                        product.imageAsset,
                        fit: .cover,
                        alignment: .topCenter,
                      )
                    : Image.network(
                        product.imageAsset,
                        fit: .cover,
                        alignment: .center,
                      ),
              ),
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: .topCenter,
                  end: .bottomCenter,
                  colors: [
                    AppColors.detailGradientStart.withValues(alpha: 0),
                    AppColors.detailGradientStart,
                    AppColors.detailGradientMid1,
                    AppColors.detailGradientMid2,
                    AppColors.detailGradientEnd,
                  ],
                  stops: const [0.35, 0.55, 0.68, 0.82, 1],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: .fromLTRB(NumberConstant.horizontalPadding, 8, NumberConstant.horizontalPadding, 16),
              child: Column(
                spacing: 16,
                children: [
                  _buildAppBar(context),
                  const Spacer(),
                  Align(
                    alignment: .centerLeft,
                    child: Text(product.name, style: AppTextStyles.detailTitle,),
                  ),
                  _buildSizeRow(provider),
                  Column(
                    spacing: 9,
                    crossAxisAlignment: .start,
                    children: [
                      Text(StringConst.description, style: AppTextStyles.descriptionTitle,),
                      Text(product.description, style: AppTextStyles.descriptionBody, maxLines: 4, overflow: .ellipsis,),
                    ],
                  ),
                  _buildFooter(context, provider),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Row(
      spacing: 11,
      children: [
        GestureDetector(
          onTap: () => context.pop(),
          child: SvgPicture.asset(AssetRes.icBack,),
        ),
        Expanded(child: Text(StringConst.productDetail, style: AppTextStyles.detailAppBar,),),
        CircleAvatarImage(imageAsset: AppData.user.avatarAsset,),
      ],
    );
  }

  Widget _buildSizeRow(ProductDetailProvider provider) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: provider.product.sizes.map((size) {
        final isSelected = provider.selectedSize == size;
        return GestureDetector(
          onTap: () => provider.selectSize(size),
          child: AnimatedContainer(
            duration: MotionConstants.standard,
            curve: MotionConstants.uiCurve,
            decoration: BoxDecoration(
              color: isSelected ? AppColors.sizeSelected : const Color(0x00000000),
              borderRadius: .circular(NumberConstant.sizeChipRadius),
              border: .all(color: AppColors.sizeBorder, width: 2),
            ),
            padding: .symmetric(horizontal: 12, vertical: 8),
            child: AnimatedDefaultTextStyle(
              duration: MotionConstants.standard,
              curve: MotionConstants.uiCurve,
              style: isSelected ? AppTextStyles.sizeLabelSelected : AppTextStyles.sizeLabel,
              child: Text(size),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildFooter(BuildContext context, ProductDetailProvider provider) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.footerBar,
        borderRadius: .circular(NumberConstant.footerRadius),
        boxShadow: [
          BoxShadow(
            color: AppColors.footerShadow.withValues(alpha: 0.55),
            blurRadius: 50.8,
            spreadRadius: 8,
          ),
        ],
      ),
      padding: .symmetric(horizontal: 16, vertical: 11),
      child: Row(
        children: [
          Row(
            spacing: 12,
            children: [
              GestureDetector(
                onTap: provider.decrementQuantity,
                child: SvgPicture.asset(AssetRes.icMinusCircle,),
              ),
              TweenAnimationBuilder<double>(
                key: ValueKey(provider.quantity),
                tween: Tween(begin: 1.15, end: 1),
                duration: MotionConstants.micro,
                curve: MotionConstants.bounceCurve,
                builder: (context, scale, child) => Transform.scale(
                  scale: scale,
                  child: child,
                ),
                child: Text('${provider.quantity}', style: AppTextStyles.quantity,),
              ),
              GestureDetector(
                onTap: provider.incrementQuantity,
                child: SvgPicture.asset(AssetRes.icPlusCircle,),
              ),
            ],
          ),
          const Spacer(),
          PressableScale(
            onTap: () {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(
                  SnackBar(
                    content: Text('${provider.product.name} added to cart'),
                    behavior: .floating,
                    duration: const Duration(seconds: 2),
                  ),
                );
            },
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.addToCartFill,
                borderRadius: .circular(NumberConstant.addToCartRadius),
              ),
              padding: .symmetric(horizontal: 40, vertical: 20),
              child: Text(StringConst.addToCart, style: AppTextStyles.addToCart,),
            ),
          ),
        ],
      ),
    );
  }
}
