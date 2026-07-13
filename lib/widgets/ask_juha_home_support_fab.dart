import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:juhacar/ramiwork/app_constants/image_links_constant.dart';
import 'package:juhacar/responsive.dart';

/// زر عائم لـ«اسأل جحا» يظهر فوق شريط التنقل السفلي بمحاذاة تبويب الرئيسية (بدون قاعدة centerDocked).
class AskJuhaHomeSupportFabOverlay extends StatelessWidget {
  final VoidCallback onTap;

  const AskJuhaHomeSupportFabOverlay({Key? key, required this.onTap})
      : super(key: key);

  double _navBarHeight(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final base = h * 0.1;
    return Responsive.isTablet(context) ? base + 7 : base;
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final bottom = _navBarHeight(context) + mq.padding.bottom + 8;

    return Positioned(
      left: rtl ? 12 : null,
      right: rtl ? null : 12,
      bottom: bottom,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFF817F).withValues(alpha: 0.85),
                      blurRadius: 14,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: SvgPicture.asset(
                  ImageLinksConstant.juhacarwhite,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'أسأل',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: const Color(0xFFFF4343),
                  fontSize: Responsive.isMobile(context) ? 12 : 11,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w700,
                  height: 1.1,
                  shadows: const [
                    Shadow(
                      color: Colors.white,
                      blurRadius: 4,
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
}
