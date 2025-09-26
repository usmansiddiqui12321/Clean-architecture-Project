import 'dart:io';

import 'package:clean_architecture_project/Services/permission_handler.dart';
import 'package:clean_architecture_project/Utils/picker_utils.dart';
import 'package:flutter/material.dart';

class CustomBottomSheet {
  static profileImageSheet(
    BuildContext context, {
    required Function(File) onImageSelected,
  }) {
    PermissionHandlerService permissionHandlerService =
        PermissionHandlerService();
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          color: Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              ListTile(
                leading: Icon(Icons.camera_alt),
                title: Text('Take a photo'),
                onTap: () async {
                  Navigator.pop(context);

                  bool status = await permissionHandlerService
                      .checkAndRequestCameraPermission();
                  if (status) {
                    PickerUtils.pickSingleCameraImage(
                        context: context,
                        onFileSelected: (onFileSelected) {
                          onImageSelected(onFileSelected);
                        });
                  }
                },
              ),
              ListTile(
                leading: Icon(Icons.photo_library),
                title: Text('Choose from gallery'),
                onTap: () async {
                  Navigator.pop(context);

                  bool status = await permissionHandlerService
                      .checkAndRequestPhotosPermission();
                  if (status) {
                    PickerUtils.pickSingleImage(
                      context: context,
                      onFileSelected: (p0) => onImageSelected(p0),
                    );
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
