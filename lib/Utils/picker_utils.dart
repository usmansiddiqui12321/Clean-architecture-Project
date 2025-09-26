// ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:clean_architecture_project/Utils/utils.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

class PickerUtils {
  static const int _maxFileSizeMB = 100;
  static const int _defaultImageLimit = 5;

  static Future<void> pickSingleMedia({
    required BuildContext context,
    required Function(File) onFileSelected,
  }) async {
    print("DEBUG: Picking single media");

    try {
      // Allow the user to pick a file (video or PDF) using FilePicker
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'mp4', 'mov'], // Only allow PDF, MP4, MOV
      );

      if (result != null && result.files.isNotEmpty) {
        final file = File(result.files.single.path!);
        final sizeInMb = await file.length() / (1024 * 1024);

        // Set the max file size limit (change this as needed)
        final _maxFileSizeMB = 100; // For example, limit to 20MB

        if (sizeInMb < _maxFileSizeMB) {
          print("DEBUG: Selected file: ${file.path}");
          onFileSelected(file);
          Utils.logInfo("Selected File: ${file.path}");
        } else {
          Utils.toastMessage('File exceeds ${_maxFileSizeMB}MB');
        }
      } else {
        Utils.toastMessage('No file selected');
      }
    } catch (e) {
      Utils.toastMessage('Error selecting file');
      print("DEBUG: Error in pickSingleMedia: $e");
      debugPrint('Error in pickSingleMedia: $e');
    }
  }

  /// Unified method to pick single or multiple images/videos
  static Future<void> pickMedia({
    required BuildContext context,
    required Function(List<File>) onFilesSelected,
    required List<File> currentlySelectedFiles,
    bool allowMultiple = false,
    bool allowVideo = false,
    int limit = _defaultImageLimit,
  }) async {
    print(
        "DEBUG: Picking media with ${currentlySelectedFiles.length} files already selected. Limit: $limit");

    try {
      if (allowMultiple && limit <= 0) {
        Utils.toastMessage('Limit must be greater than 0');
        return;
      }

      // Calculate remaining allowed selections
      int remainingSelections = limit - currentlySelectedFiles.length;
      print("DEBUG: Remaining selections allowed: $remainingSelections");

      if (remainingSelections <= 0) {
        Utils.toastMessage('You can only select up to $limit files in total');
        return;
      }

      final ImagePicker picker = ImagePicker();

      if (allowVideo) {
        // Pick video
        final XFile? video = await picker.pickVideo(
          source: ImageSource.gallery,
        );

        if (video != null) {
          final file = File(video.path);
          final sizeInMb = await file.length() / (1024 * 1024);

          if (sizeInMb < _maxFileSizeMB) {
            List<File> updatedFiles = [...currentlySelectedFiles, file];
            print(
                "DEBUG: Added video to selection. Total files: ${updatedFiles.length}");
            onFilesSelected(updatedFiles);
            Utils.logInfo("Selected Video: ${file.path}");
          } else {
            Utils.toastMessage(
              'Video exceeds ${_maxFileSizeMB}MB',
            );
          }
        } else {
          Utils.toastMessage('No video selected');
        }
      } else if (allowMultiple) {
        // Pick multiple images
        print(
            "DEBUG: Picking multiple images, max allowed: $remainingSelections");
        final List<XFile> images = await picker.pickMultiImage(
          maxWidth: 1080,
          maxHeight: 1080,
          imageQuality: 85,
        );

        if (images.isNotEmpty) {
          print("DEBUG: User selected ${images.length} new images");

          // Respect the limit
          final List<XFile> limitedImages = images.length > remainingSelections
              ? images.sublist(0, remainingSelections)
              : images;

          if (images.length > remainingSelections) {
            print(
                "DEBUG: Selection exceeded limit. Trimming to $remainingSelections images");
            Utils.toastMessage(
                'Only adding $remainingSelections of ${images.length} images (limit reached)');
          }

          final List<File> newFiles = await _processSelectedFiles(
            limitedImages,
            limit: remainingSelections,
            context: context,
          );

          if (newFiles.isNotEmpty) {
            List<File> updatedFiles = [...newFiles];
            print("DEBUG: Total files after selection: ${updatedFiles.length}");
            onFilesSelected(updatedFiles);
          }
        } else {
          Utils.toastMessage('No images selected');
        }
      } else {
        final XFile? media = await picker.pickMedia();

        if (media != null) {
          final file = File(media.path);
          final sizeInMb = await file.length() / (1024 * 1024);

          if (sizeInMb < _maxFileSizeMB) {
            List<File> updatedFiles = [...currentlySelectedFiles, file];
            print(
                "DEBUG: Added single media to selection. Total files: ${updatedFiles.length}");
            onFilesSelected(updatedFiles);
            Utils.logInfo("Selected Media: ${file.path}");
          } else {
            Utils.toastMessage(
              'Media exceeds ${_maxFileSizeMB}MB',
            );
          }
        } else {
          Utils.toastMessage('No media selected');
        }
      }
    } catch (e) {
      Utils.toastMessage('Error selecting files');
      print("DEBUG: Error in pickMedia: $e");
      debugPrint('Error in pickMedia: $e');
    }
  }

  static Future<void> pickSingleImage({
    required BuildContext context,
    required Function(File) onFileSelected,
    ImageSource source = ImageSource.gallery,
  }) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? result = await picker.pickImage(
        source: source,
      );

      if (result != null) {
        final file = File(result.path);
        final sizeInMb = await file.length() / (1024 * 1024);

        if (sizeInMb < _maxFileSizeMB) {
          onFileSelected(file);
          Utils.logInfo("Selected Image: ${file.path}");
        } else {
          Utils.toastMessage(
            'Image exceeds ${_maxFileSizeMB}MB',
          );
        }
      } else {
        Utils.toastMessage('No image selected');
      }
    } catch (e) {
      Utils.toastMessage('Error selecting image');
      debugPrint('Error in pickSingleImage: $e');
    }
  }

  /// Method to pick PDF files (using FilePicker)
  static Future<void> pickPdf({
    required BuildContext context,
    required Function(List<File>) onFilesSelected,
    bool allowMultiple = false,
    int limit = _defaultImageLimit,
  }) async {
    try {
      if (allowMultiple && limit <= 0) {
        Utils.toastMessage('Limit must be greater than 0');
        return;
      }

      final FilePickerResult? result = await FilePicker.platform.pickFiles(
        allowMultiple: allowMultiple,
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (result == null || result.files.isEmpty) {
        Utils.toastMessage('No PDF files selected');
        return;
      }

      final files = await _processSelectedFiles(
        result.files,
        limit: allowMultiple ? limit : 1,
        context: context,
      );

      if (files.isNotEmpty) {
        onFilesSelected(files);
      }
    } catch (e) {
      Utils.toastMessage('Error selecting PDF files');
      debugPrint('Error in pickPdf: $e');
    }
  }

  /// Method to pick a single image from the camera
  static Future<void> pickSingleCameraImage({
    required BuildContext context,
    required Function(File) onFileSelected,
  }) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? result = await picker.pickImage(
        source: ImageSource.camera,
      );

      if (result != null) {
        final file = File(result.path);
        final sizeInMb = await file.length() / (1024 * 1024);

        if (sizeInMb < _maxFileSizeMB) {
          onFileSelected(file);
          Utils.logInfo("Camera capture: ${file.path}");
        } else {
          Utils.toastMessage(
            'Captured image exceeds ${_maxFileSizeMB}MB',
          );
        }
      }
    } catch (e) {
      Utils.toastMessage('Error capturing image');
      debugPrint('Error in pickSingleCameraImage: $e');
    }
  }

  /// Handle media selection from camera or gallery
  static Future<void> showMediaPickerModal({
    required BuildContext context,
    required Function(List<File>) onFilesSelected,
    required List<File> currentlySelectedFiles,
    bool allowVideo = false,
    bool allowMultiple = false,
    int limit = _defaultImageLimit,
  }) async {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(25.r),
              topRight: Radius.circular(25.r),
            ),
          ),
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              _buildPickerOption(
                icon: Icons.camera,
                title: 'Camera',
                onTap: () async {
                  Navigator.pop(context);
                  await _handleCameraSelection(onFilesSelected);
                },
              ),
              _buildPickerOption(
                icon: Icons.photo_library,
                title: 'Gallery',
                onTap: () async {
                  Navigator.pop(context);
                  await pickMedia(
                    currentlySelectedFiles: currentlySelectedFiles,
                    context: context,
                    allowMultiple: allowMultiple,
                    limit: allowMultiple ? limit : 1,
                    onFilesSelected: onFilesSelected,
                    allowVideo: allowVideo,
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // Private helper methods
  static Future<List<File>> _processSelectedFiles(
    List<dynamic> files, {
    required int limit,
    required BuildContext context,
  }) async {
    final List<File> validFiles = [];
    final filesToProcess = files.take(limit);

    for (final file in filesToProcess) {
      if (file is PlatformFile) {
        if (file.path != null) {
          final sizeInMb = file.size / (1024 * 1024);
          if (sizeInMb < _maxFileSizeMB) {
            validFiles.add(File(file.path!));
            Utils.logInfo("Selected File: ${file.path}");
          } else {
            Utils.toastMessage(
              'File ${file.name} exceeds ${_maxFileSizeMB}MB',
            );
          }
        }
      } else if (file is XFile) {
        final sizeInMb = await File(file.path).length() / (1024 * 1024);
        if (sizeInMb < _maxFileSizeMB) {
          validFiles.add(File(file.path));
          Utils.logInfo("Selected File: ${file.path}");
        } else {
          Utils.toastMessage(
            'File ${file.name} exceeds ${_maxFileSizeMB}MB',
          );
        }
      }
    }

    if (files.length > limit) {
      Utils.toastMessage(
        'Only first $limit files were processed',
      );
    }

    return validFiles;
  }

  static Future<void> _handleCameraSelection(
    Function(List<File>) onFilesSelected,
  ) async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? result = await picker.pickImage(
        source: ImageSource.camera,
      );

      if (result != null) {
        final file = File(result.path);
        final sizeInMb = await file.length() / (1024 * 1024);

        if (sizeInMb < _maxFileSizeMB) {
          onFilesSelected([file]);
          Utils.logInfo("Camera capture: ${file.path}");
        } else {
          Utils.toastMessage(
            'Captured image exceeds ${_maxFileSizeMB}MB',
          );
        }
      }
    } catch (e) {
      Utils.toastMessage('Error capturing image');
      debugPrint('Error in camera selection: $e');
    }
  }

  static Widget _buildPickerOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: onTap,
    );
  }
}
