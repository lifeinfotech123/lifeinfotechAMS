import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../logics/banner_bloc.dart';
import '../../../logics/banner_event.dart';
import '../../../logics/banner_state.dart';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BannerWidget extends StatefulWidget {
  const BannerWidget({super.key});

  @override
  State<BannerWidget> createState() => _BannerWidgetState();
}

class _BannerWidgetState extends State<BannerWidget> {
  @override
  void initState() {
    super.initState();

    // Banner API call
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BannerBloc>().add(
        FetchBannersEvent(),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BannerBloc, BannerState>(
      builder: (context, state) {
        // =========================
        // LOADING
        // =========================
        if (state is BannerLoading) {
          return Container(
            height: 180,
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // =========================
        // LOADED
        // =========================
        if (state is BannerLoaded) {
          final banners = state.banners;

          print('WIDGET BANNER COUNT: ${banners.length}');

          if (banners.isEmpty) {
            return const SizedBox.shrink();
          }

          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
            child: CarouselSlider.builder(
              itemCount: banners.length,

              itemBuilder: (
                  BuildContext context,
                  int index,
                  int realIndex,
                  ) {
                final banner = banners[index];

                // API mein image aur image_url dono hain.
                // Pehle image use karenge.
                final String imageUrl =
                (banner.image != null &&
                    banner.image!.isNotEmpty)
                    ? banner.image!
                    : (banner.imageUrl ?? '');

                print(
                  'BANNER $index IMAGE: $imageUrl',
                );

                return Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.12),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.network(
                      imageUrl,
                      width: double.infinity,
                      height: 180,
                      fit: BoxFit.cover,

                      loadingBuilder: (
                          context,
                          child,
                          loadingProgress,
                          ) {
                        if (loadingProgress == null) {
                          return child;
                        }

                        return const Center(
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        );
                      },

                      errorBuilder: (
                          context,
                          error,
                          stackTrace,
                          ) {
                        print(
                          'IMAGE LOAD ERROR: $error',
                        );

                        return Container(
                          color: Colors.grey.shade200,
                          child: const Center(
                            child: Column(
                              mainAxisAlignment:
                              MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.broken_image_outlined,
                                  size: 40,
                                  color: Colors.grey,
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Image not available',
                                  style: TextStyle(
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },

              options: CarouselOptions(
                height: 180,

                autoPlay: banners.length > 1,

                enlargeCenterPage: true,

                viewportFraction: 0.92,

                enableInfiniteScroll:
                banners.length > 1,

                autoPlayInterval:
                const Duration(seconds: 3),

                autoPlayAnimationDuration:
                const Duration(
                  milliseconds: 800,
                ),

                autoPlayCurve:
                Curves.fastOutSlowIn,
              ),
            ),
          );
        }

        // =========================
        // ERROR
        // =========================
        if (state is BannerError) {
          return Container(
            height: 100,
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.red.shade200,
              ),
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(
                  state.message,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 13,
                  ),
                ),
              ),
            ),
          );
        }

        // INITIAL
        return const SizedBox.shrink();
      },
    );
  }
}