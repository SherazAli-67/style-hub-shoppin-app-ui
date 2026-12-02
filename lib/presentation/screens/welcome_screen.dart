import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:style_hub/constants/number_constant.dart';
import 'package:style_hub/constants/string_const.dart';
import 'package:style_hub/core/app_colors.dart';
import 'package:style_hub/core/app_textstyles.dart';
import 'package:style_hub/core/asset_res.dart';
import 'package:style_hub/core/motion_constants.dart';
import 'package:style_hub/presentation/widgets/pressable_scale.dart';
import 'package:style_hub/routing/router.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _leftPillFade;
  late final Animation<Offset> _leftPillSlide;
  late final Animation<double> _rightPillFade;
  late final Animation<Offset> _rightPillSlide;
  late final Animation<double> _ovalFade;
  late final Animation<Offset> _ovalSlide;
  late final Animation<double> _titleFade;
  late final Animation<Offset> _titleSlide;
  late final Animation<double> _taglineFade;
  late final Animation<Offset> _taglineSlide;
  late final Animation<double> _ctaFade;
  late final Animation<Offset> _ctaSlide;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: MotionConstants.welcomeEntrance,
    );
    _leftPillFade = _fade(0.00, 0.35);
    _leftPillSlide = _slide(0.00, 0.35);
    _rightPillFade = _fade(0.12, 0.45);
    _rightPillSlide = _slide(0.12, 0.45);
    _ovalFade = _fade(0.22, 0.55);
    _ovalSlide = _slide(0.22, 0.55);
    _titleFade = _fade(0.40, 0.70);
    _titleSlide = _slide(0.40, 0.70);
    _taglineFade = _fade(0.50, 0.80);
    _taglineSlide = _slide(0.50, 0.80);
    _ctaFade = _fade(0.60, 0.90);
    _ctaSlide = _slide(0.60, 0.90);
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
    return Scaffold(
      backgroundColor: AppColors.whiteColor,
      body: SafeArea(
        child: Padding(
          padding: .fromLTRB(NumberConstant.horizontalPadding, 16, NumberConstant.horizontalPadding, 16),
          child: Column(
            spacing: 24,
            children: [
              Expanded(flex: 5, child: _buildImageCollage()),
              Column(
                spacing: 19,
                children: [
                  _buildAnimated(
                    fade: _titleFade,
                    slide: _titleSlide,
                    child: _buildTitle(),
                  ),
                  _buildAnimated(
                    fade: _taglineFade,
                    slide: _taglineSlide,
                    child: Text(
                      StringConst.welcomeTagline,
                      style: AppTextStyles.welcomeSubtitle,
                      textAlign: .center,
                    ),
                  ),
                ],
              ),
              _buildAnimated(
                fade: _ctaFade,
                slide: _ctaSlide,
                child: _buildCtaButton(context),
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

  Widget _buildImageCollage() {
    return Row(
      spacing: NumberConstant.welcomeImageGap,
      children: [
        Expanded(
          child: _buildAnimated(
            fade: _leftPillFade,
            slide: _leftPillSlide,
            child: ClipRRect(
              borderRadius: .circular(NumberConstant.welcomePillRadius),
              child: Image.asset(AssetRes.welcomeImg1, fit: .cover, height: .infinity),
            ),
          ),
        ),
        Expanded(
          child: Column(
            spacing: NumberConstant.welcomeImageGap,
            children: [
              Expanded(
                flex: 311,
                child: _buildAnimated(
                  fade: _rightPillFade,
                  slide: _rightPillSlide,
                  child: ClipRRect(
                    borderRadius: .circular(NumberConstant.welcomePillRadius),
                    child: Image.asset(AssetRes.welcomeImg2, fit: .cover, height: .infinity),
                  ),
                ),
              ),
              Expanded(
                flex: 181,
                child: _buildAnimated(
                  fade: _ovalFade,
                  slide: _ovalSlide,
                  child: ClipOval(
                    child: Image.asset(
                      AssetRes.welcomeImg3,
                      fit: .cover,
                      height: .infinity,
                      width: .infinity,
                    ),
                  ),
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
          TextSpan(text: StringConst.welcomeTo, style: AppTextStyles.welcomeTitle),
          TextSpan(text: StringConst.appTitle, style: AppTextStyles.welcomeTitleAccent),
        ],
      ),
      textAlign: .start,
    );
  }

  Widget _buildCtaButton(BuildContext context) {
    return PressableScale(
      onTap: () => context.go(NamedRoutes.home.routeName),
      child: Stack(
        alignment: .center,
        children: [
          SvgPicture.asset(AssetRes.icWelcomeCtaBg),
          SvgPicture.asset(AssetRes.icArrowRight),
        ],
      ),
    );
  }
}
