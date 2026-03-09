import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:surgtest/app/constants/images.dart';

class NetworkImageLoader extends StatelessWidget {
  final String image;
  final double? height;
  final double? width;
  final BoxFit? fit;
  final BorderRadius borderRadius;

  const NetworkImageLoader({Key? key, required this.image, this.height, this.width, this.fit, this.borderRadius = BorderRadius.zero}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: SizedBox(
        height: height,
        width: width,
        child: CachedNetworkImage(
          imageUrl: image,
          fit: fit,
          height: height,
          width: width,
          cacheKey: image,
          placeholder: (context, url) => Center(
            child: SizedBox(
                width: 35.0,
                height: 35.0,
                child: Image.asset(
                  Images.surgtestIcon,
                  width: 60.0,
                  height: 60.0,
                )),
          ),
          errorWidget: (context, url, error) => Center(
              child: Image.asset(
            Images.surgtestIcon,
            width: 60.0,
            height: 60.0,
          )),
          alignment: Alignment.topCenter,
        ),
      ),
    );
  }
}
