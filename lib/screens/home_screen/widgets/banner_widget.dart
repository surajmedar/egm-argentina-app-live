import 'package:egmfoundation/constants/constant_color.dart';
import 'package:egmfoundation/screens/home_screen/home_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../common_widgets/common_widgets.dart';
import '../../../network/constants.dart';
import 'package:dots_indicator/dots_indicator.dart';

class BannerWidget extends StatefulWidget {
  const BannerWidget({
    super.key,
  });

  @override
  State<BannerWidget> createState() => _BannerWidgetState();
}

class _BannerWidgetState extends State<BannerWidget> {
  final PageController _pageController = PageController();
  double _currentPage = 0;

  @override
  void initState() {
    context.read<HomeCubit>().getBanners();
    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page ?? 0;
      });
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        if (cubit.sliderBanners == null || cubit.sliderBanners!.isEmpty) {
          return const SizedBox.shrink();
        }
        return Visibility(
          visible: cubit.sliderBanners!.isNotEmpty,
          child: SizedBox(
            height: MediaQuery.of(context).size.height * 0.3,
            child: Stack(
              children: [
                PageView.builder(
                  controller: _pageController,
                  itemCount: cubit.sliderBanners!.length,
                  itemBuilder: (context, index) {
                    return SizedBox(
                      width: MediaQuery.of(context).size.width * 0.8,
                      height: MediaQuery.of(context).size.height * 0.3,
                      child: Card(
                        elevation: 2,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: assetImage(
                            imgPath:
                            "${Constants.baseUrl}/${cubit.sliderBanners![index].mediaPath}${cubit.sliderBanners![index].mediaUniqueName}",
                            height: 30,
                            width: 30,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                Positioned(
                  bottom: 8,
                  left: 0,
                  right: 0,
                  child: DotsIndicator(
                    dotsCount: cubit.sliderBanners!.length,
                    position: _currentPage.toInt(),
                    decorator: const DotsDecorator(
                      color: whiteFFFFFFColor,
                      size: Size.square(10.0),
                      activeSize: Size(18.0, 15.0),
                      activeColor: green219653Color,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
