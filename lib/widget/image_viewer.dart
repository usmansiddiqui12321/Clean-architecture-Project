import 'package:cached_network_image/cached_network_image.dart';
import 'package:clean_architecture_project/Utils/utils.dart';
import 'package:clean_architecture_project/resource/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

class ImageViewer extends StatefulWidget {
  final List<String> images;
  final int initialIndex;

  const ImageViewer({
    super.key,
    required this.images,
    this.initialIndex = 0,
  });

  @override
  State<ImageViewer> createState() => _ImageViewerState();
}

class _ImageViewerState extends State<ImageViewer> {
  late PageController _pageController;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: widget.initialIndex);
    print(
        "ImageViewer: initialized with ${widget.images.length} images, starting at index ${widget.initialIndex}");
  }

  @override
  void dispose() {
    _pageController.dispose();
    print("ImageViewer: disposed page controller");
    super.dispose();
  }

  String _getHeroTag(int index) {
    return widget.images[index];
   
  }

  @override
  Widget build(BuildContext context) {
    print("ImageViewer: building UI with current index: $_currentIndex");
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.black.withOpacity(0.4),
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(10.0),
          child: GestureDetector(
            onTap: () {
              print("ImageViewer: back button pressed");
              Get.back();
            },
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.whitecolor.withOpacity(0.4),
                ),
              ),
              child: Icon(
                Icons.arrow_back,
                size: 20,
                color: AppColors.whitecolor,
              ),
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Center(
              child: Text(
                "${_currentIndex + 1}/${widget.images.length}",
                style: TextStyle(
                  color: AppColors.whitecolor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: PhotoViewGallery.builder(
        itemCount: widget.images.length,
        builder: (context, index) {
          print("ImageViewer: building gallery item at index: $index");
          return PhotoViewGalleryPageOptions(
            imageProvider: CachedNetworkImageProvider(
              widget.images[index],
              errorListener: (exception) => print(
                  "ImageViewer: Error loading image at index $index: $exception"),
            ),
            minScale: PhotoViewComputedScale.contained,
            maxScale: PhotoViewComputedScale.covered * 2.0,
            heroAttributes: PhotoViewHeroAttributes(tag: _getHeroTag(index)),
          );
        },
        pageSnapping: true,
        allowImplicitScrolling: true,
        scaleStateChangedCallback: (value) => Utils.logInfo(
          "ImageViewer: scale state changed to ${value.name}",
        ),
        loadingBuilder: (context, event) {
          final total = event?.expectedTotalBytes ?? 0;
          final loaded = event?.cumulativeBytesLoaded ?? 0;
          final progress = total > 0 ? loaded / total : 0;

          return Container(
            color: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Faded preview box
                AnimatedOpacity(
                  opacity: progress < 0.05 ? 1 : 0.0,
                  duration: const Duration(milliseconds: 300),
                  child: Container(
                    width: 130,
                    height: 130,
                    decoration: BoxDecoration(
                      color: AppColors.blueColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.blueColor,
                        width: 1,
                      ),
                    ),
                    child: Icon(
                      Icons.image_outlined,
                      size: 50,
                      color: AppColors.blueColor,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Circular progress
                if (total > 0)
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 60,
                        height: 60,
                        child: CircularProgressIndicator(
                          value: double.parse(progress.toStringAsFixed(2)),
                          strokeWidth: 4,
                          valueColor:
                              AlwaysStoppedAnimation(AppColors.blueColor),
                          backgroundColor: AppColors.blueColor,
                        ),
                      ),
                      Text(
                        "${(progress * 100).clamp(0, 100).toInt()}%",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  )
                else
                  SizedBox(
                    height: 60,
                    width: 60,
                    child: CircularProgressIndicator(
                      strokeWidth: 3.5,
                      valueColor: AlwaysStoppedAnimation(AppColors.blueColor),
                      backgroundColor: AppColors.blueColor.withOpacity(0.1),
                    ),
                  ),

                const SizedBox(height: 24),
                Text(
                  total > 0
                      ? "Loading ${(loaded / 1024).toStringAsFixed(1)} KB of ${(total / 1024).toStringAsFixed(1)} KB"
                      : "Preparing your image...",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.85),
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        },
        backgroundDecoration: const BoxDecoration(
          color: Colors.black,
        ),
        pageController: _pageController,
        onPageChanged: (index) {
          print("ImageViewer: page changed to index: $index");
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
