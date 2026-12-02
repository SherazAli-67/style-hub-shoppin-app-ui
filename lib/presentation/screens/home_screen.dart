import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:style_hub/constants/number_constant.dart';
import 'package:style_hub/constants/string_const.dart';
import 'package:style_hub/core/app_colors.dart';
import 'package:style_hub/core/app_data.dart';
import 'package:style_hub/core/app_textstyles.dart';
import 'package:style_hub/core/asset_res.dart';
import 'package:style_hub/core/models/category_model.dart';
import 'package:style_hub/core/models/product_model.dart';
import 'package:style_hub/core/motion_constants.dart';
import 'package:style_hub/presentation/widgets/circle_avatar_image.dart';
import 'package:style_hub/presentation/widgets/pressable_scale.dart';
import 'package:style_hub/routing/router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _headerFade;
  late final Animation<Offset> _headerSlide;
  late final Animation<double> _searchFade;
  late final Animation<Offset> _searchSlide;
  late final Animation<double> _promoFade;
  late final Animation<Offset> _promoSlide;
  late final Animation<double> _popularFade;
  late final Animation<Offset> _popularSlide;
  late final Animation<double> _categoriesFade;
  late final Animation<Offset> _categoriesSlide;
  late final Animation<double> _gridFade;
  late final Animation<Offset> _gridSlide;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: MotionConstants.homeEntrance,
    );
    _headerFade = _fade(0.00, 0.30);
    _headerSlide = _slide(0.00, 0.30);
    _searchFade = _fade(0.10, 0.40);
    _searchSlide = _slide(0.10, 0.40);
    _promoFade = _fade(0.20, 0.50);
    _promoSlide = _slide(0.20, 0.50);
    _popularFade = _fade(0.30, 0.55);
    _popularSlide = _slide(0.30, 0.55);
    _categoriesFade = _fade(0.38, 0.65);
    _categoriesSlide = _slide(0.38, 0.65);
    _gridFade = _fade(0.48, 0.85);
    _gridSlide = _slide(0.48, 0.85);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else {
      _controller.forward();
    }
  }

  Animation<double> _fade(double begin, double end) {
    return CurvedAnimation(
      parent: _controller,
      curve: Interval(begin, end, curve: MotionConstants.uiCurve),
    );
  }

  Animation<Offset> _slide(double begin, double end) {
    return Tween<Offset>(
      begin: MotionConstants.entranceSlideOffset,
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(begin, end, curve: MotionConstants.uiCurve),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final popularProducts = AppData.products;
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Padding(
          padding: .fromLTRB(NumberConstant.horizontalPadding, 16, NumberConstant.horizontalPadding, 0),
          child: Column(
            spacing: 17,
            children: [
              Column(
                spacing: 17,
                children: [
                  _buildAnimated(
                    fade: _headerFade,
                    slide: _headerSlide,
                    child: _buildHeader(),
                  ),
                  _buildAnimated(
                    fade: _searchFade,
                    slide: _searchSlide,
                    child: _buildSearchRow(),
                  ),
                ],
              ),
              Expanded(
                child: ListView(
                  padding: .only(bottom: 16),
                  children: [
                    Column(
                      spacing: 16,
                      crossAxisAlignment: .stretch,
                      children: [
                        _buildAnimated(
                          fade: _promoFade,
                          slide: _promoSlide,
                          child: _buildPromoCard(),
                        ),
                        _buildAnimated(
                          fade: _popularFade,
                          slide: _popularSlide,
                          child: _buildPopularHeader(),
                        ),
                        _buildAnimated(
                          fade: _categoriesFade,
                          slide: _categoriesSlide,
                          child: _buildCategories(),
                        ),
                        _buildAnimated(
                          fade: _gridFade,
                          slide: _gridSlide,
                          child: _buildProductGrid(context, popularProducts),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAnimated({
    required Animation<double> fade,
    required Animation<Offset> slide,
    required Widget child,
  }) {
    return FadeTransition(
      opacity: fade,
      child: SlideTransition(position: slide, child: child),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Row(
          spacing: 12,
          children: [
            CircleAvatarImage(imageAsset: AppData.user.avatarAsset,),
            Column(
              spacing: 2,
              crossAxisAlignment: .start,
              children: [
                Text(StringConst.welcome, style: AppTextStyles.homeGreeting,),
                Text(AppData.user.name, style: AppTextStyles.homeUserName,),
              ],
            ),
          ],
        ),
        const Spacer(),
        SvgPicture.asset(AssetRes.icNotification,),
      ],
    );
  }

  Widget _buildSearchRow() {
    return Row(
      spacing: 16,
      children: [
        Expanded(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.searchFill,
              borderRadius: .circular(NumberConstant.searchBarRadius),
              border: .all(color: AppColors.searchBorder),
              boxShadow: [
                BoxShadow(
                  color: AppColors.blackColor.withValues(alpha: 0.12),
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: TextField(
              style: AppTextStyles.searchHint.copyWith(color: AppColors.blackColor),
              cursorColor: AppColors.primaryBrown,
              decoration: InputDecoration(
                isDense: true,
                hintText: StringConst.search,
                hintStyle: AppTextStyles.searchHint,
                prefixIcon: Padding(
                  padding: .only(left: 18, right: 10),
                  child: SvgPicture.asset(AssetRes.icSearch,),
                ),
                prefixIconConstraints: const BoxConstraints(),
                border: .none,
                enabledBorder: .none,
                focusedBorder: .none,
                contentPadding: .symmetric(horizontal: 8, vertical: 16),
              ),
            ),
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.primaryBrown,
            borderRadius: .circular(NumberConstant.filterButtonRadius),
          ),
          child: Padding(
            padding: .symmetric(horizontal: 21, vertical: 16),
            child: SvgPicture.asset(AssetRes.icFilter,),
          ),
        ),
      ],
    );
  }

  Widget _buildPromoCard() {
    final promo = AppData.promo;
    return AspectRatio(
      aspectRatio: 394 / 201,
      child: Stack(
        clipBehavior: .none,
        children: [
          Align(
            alignment: .bottomCenter,
            child: Container(
              height: double.infinity,
              margin: .only(top: 23),
              decoration: BoxDecoration(
                color: AppColors.peachSurface,
                borderRadius: .circular(NumberConstant.promoCardRadius),
              ),
              padding: .fromLTRB(29, 21, 140, 16),
              child: Column(
                spacing: 16,
                crossAxisAlignment: .start,
                children: [
                  Column(
                    spacing: 11,
                    crossAxisAlignment: .start,
                    children: [
                      Text(promo.title, style: AppTextStyles.promoTitle,),
                      Text(promo.subtitle, style: AppTextStyles.promoSubtitle,),
                    ],
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.buyNowFill,
                      borderRadius: .circular(15),
                    ),
                    padding: .symmetric(horizontal: 20, vertical: 8),
                    child: Text(promo.ctaLabel, style: AppTextStyles.buyNow,),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: .centerRight,
            child: Image.asset(
              promo.imageAsset,
              height: double.infinity,
              fit: .contain,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopularHeader() {
    return Row(
      children: [
        Expanded(child: Text(StringConst.popularSales, style: AppTextStyles.sectionTitle,),),
        Text(StringConst.seeAll, style: AppTextStyles.seeAll,),
      ],
    );
  }

  Widget _buildCategories() {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: AppData.categories.map(_buildCategoryItem).toList(),
    );
  }

  Widget _buildCategoryItem(CategoryModel category) {
    return Column(
      spacing: 4,
      children: [
        if (category.includesBackground)
          SvgPicture.asset(category.iconAsset,)
        else
          Stack(
            alignment: .center,
            children: [
              SvgPicture.asset(AssetRes.icCategoryBg,),
              SvgPicture.asset(category.iconAsset,),
            ],
          ),
        Text(category.name, style: AppTextStyles.categoryLabel,),
      ],
    );
  }

  Widget _buildProductGrid(BuildContext context, List<ProductModel> products) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: NumberConstant.productGridGap,
        mainAxisSpacing: NumberConstant.productGridGap,
        childAspectRatio: NumberConstant.productCardAspectRatio,
      ),
      itemBuilder: (ctx, index) => _buildProductCard(context, products[index]),
    );
  }

  Widget _buildProductCard(BuildContext context, ProductModel product) {
    final image = product.isAssetImg
        ? Image.asset(product.imageAsset, fit: .cover)
        : Image.network(product.imageAsset, fit: .cover);

    return PressableScale(
      onTap: () => context.push('${NamedRoutes.productDetail.routeName}/${product.id}'),
      child: ClipRRect(
        borderRadius: .circular(NumberConstant.productCardRadius),
        child: Stack(
          fit: .expand,
          children: [
            const ColoredBox(color: AppColors.productCardBg),
            Hero(
              tag: 'product-image-${product.id}',
              child: Material(
                type: .transparency,
                child: image,
              ),
            ),
            Positioned(
              left: 14,
              right: 10,
              bottom: 14,
              child: Row(
                crossAxisAlignment: .end,
                children: [
                  Expanded(
                    child: Column(
                      spacing: 0,
                      crossAxisAlignment: .start,
                      mainAxisSize: .min,
                      children: [
                        Text(product.name, style: AppTextStyles.productName,),
                        Text('\$${product.price.toStringAsFixed(2)}', style: AppTextStyles.productPrice,),
                      ],
                    ),
                  ),
                  SvgPicture.asset(AssetRes.icPlusSquare,),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
