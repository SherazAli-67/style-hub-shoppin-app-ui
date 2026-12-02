import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:style_hub/constants/string_const.dart';
import 'package:style_hub/core/app_colors.dart';
import 'package:style_hub/core/app_textstyles.dart';
import 'package:style_hub/core/asset_res.dart';

class BottomNavShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const BottomNavShell({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: Stack(
        children: [
          Positioned.fill(
            child: SvgPicture.asset(
              AssetRes.icNavBarBg,
              fit: .fill,
              colorFilter: .mode(AppColors.navBar, .srcIn),
            ),
          ),
          Padding(
            padding: .fromLTRB(55, 26, 55, bottomInset > 0 ? bottomInset : 16),
            child: Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                _buildNavItem(index: 0, icon: AssetRes.icHome, label: StringConst.home,),
                _buildNavItem(index: 1, icon: AssetRes.icMenu, label: StringConst.menu,),
                _buildNavItem(index: 2, icon: AssetRes.icCart, label: StringConst.cart,),
                _buildNavItem(index: 3, icon: AssetRes.icLike, label: StringConst.like,),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required String icon,
    required String label,
  }) {
    final isSelected = navigationShell.currentIndex == index;
    final color = isSelected ? AppColors.whiteColor : AppColors.whiteColor.withValues(alpha: 0.55);
    return GestureDetector(
      onTap: () => navigationShell.goBranch(
        index,
        initialLocation: index == navigationShell.currentIndex,
      ),
      behavior: .opaque,
      child: Column(
        spacing: 10,
        mainAxisSize: .min,
        children: [
          SvgPicture.asset(icon, colorFilter: .mode(color, .srcIn),),
          Text(label, style: AppTextStyles.navLabel.copyWith(color: color),),
        ],
      ),
    );
  }
}
