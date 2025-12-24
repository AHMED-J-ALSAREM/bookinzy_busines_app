/*import 'dart:io';

import 'package:bookinzy/config/app_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class CircleImageWithButton extends StatefulWidget {

  void Function()? onTap;

  File? imageFile;

  String? imageUrl;


  CircleImageWithButton({super.key,this.onTap,this.imageFile,this.imageUrl});

  @override
  State<CircleImageWithButton> createState() => _CircleImageWithButtonState();
}

class _CircleImageWithButtonState extends State<CircleImageWithButton> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      width: 125,
      child: Stack(
        children: [
          GestureDetector(
            onTap: widget.onTap,
            child: widget.imageFile != null
                ? Container(
              height: 120,
              width: 120,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: primaryColor
                          .withOpacity(0.2),
                      blurRadius: 8,
                      spreadRadius: 2,
                    )
                  ]),
              child: ClipRRect(
                  borderRadius:
                  BorderRadius.circular(60),
                  child: Image.file(
                    widget.imageFile!,
                    height: 120,
                    width: 120,
                    fit: BoxFit.cover,
                  )),
            )
                : widget.imageUrl != null
                ? widget.imageUrl!
                .isNotEmpty
                ? Container(
              height: 120,
              width: 120,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: primaryColor
                          .withOpacity(0.2),
                      blurRadius: 8,
                      spreadRadius: 2,
                    )
                  ]),
              child: ClipRRect(
                  borderRadius:
                  BorderRadius.circular(
                      60),
                  child: Image.network(
                    widget.imageUrl!,
                    height: 120,
                    width: 120,
                    fit: BoxFit.cover,
                    loadingBuilder: (BuildContext
                    context,
                        Widget child,
                        ImageChunkEvent?
                        loadingProgress) {
                      if (loadingProgress ==
                          null) {
                        return child;
                      } else {
                        return Center(
                          child:
                          CircularProgressIndicator(
                            value: loadingProgress
                                .expectedTotalBytes !=
                                null
                                ? loadingProgress
                                .cumulativeBytesLoaded /
                                (loadingProgress
                                    .expectedTotalBytes ??
                                    1)
                                : null,
                          ),
                        );
                      }
                    },
                    errorBuilder:
                        (BuildContext context,
                        Object exception,
                        StackTrace?
                        stackTrace) {
                      return Center(
                        child: Icon(
                          Icons.error,
                          size: 35,
                        ),
                      );
                    },
                  )),
            )
                : Container(
                height: 120,
                width: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: primaryColor
                      .withOpacity(0.2),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment
                        .center,
                    children: [
                      Icon(Icons.image_outlined,
                          color: primaryColor,
                          size: 30),
                      Text(
                        "Upload",
                        style: TextStyle(
                            color:
                            primaryColor),
                      )
                    ],
                  ),
                ))
                : Container(
                height: 120,
                width: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color:
                  primaryColor.withOpacity(0.2),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    children: [
                      Icon(Icons.image_outlined,
                          color: primaryColor,
                          size: 30),
                      Text(
                        "Upload",
                        style: TextStyle(
                            color: primaryColor),
                      )
                    ],
                  ),
                )),
          ),
          Align(
              alignment: Alignment.bottomRight,
              child: GestureDetector(
                onTap: widget.onTap,
                child: Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: primaryColor,
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Icon(Icons.camera_alt_outlined,
                          color: Colors.white, size: 22),
                    )),
              ))
        ],
      ),
    );
  }
}*/


import 'dart:io';

import 'package:bookinzy/config/app_config.dart'; // Ensure primaryColor is defined here
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class CircleImageWithButton extends StatefulWidget {
  final void Function()? onTap;
  final File? imageFile;
  final String? imageUrl;
  final double radius;

  const CircleImageWithButton({
    super.key,
    this.onTap,
    this.imageFile,
    this.imageUrl,
    this.radius = 60.0, // Default radius of 60.0
  });

  @override
  State<CircleImageWithButton> createState() => _CircleImageWithButtonState();
}

class _CircleImageWithButtonState extends State<CircleImageWithButton> {
  // Helper method to handle image display logic
  Widget _buildImageContent() {
    if (widget.imageFile != null) {
      return _buildImageFromFile(widget.imageFile!);
    } else if (widget.imageUrl != null && widget.imageUrl!.isNotEmpty) {
      return _buildImageFromNetwork(widget.imageUrl!);
    } else {
      return _buildPlaceholder();
    }
  }

  // Method to handle local file image
  Widget _buildImageFromFile(File imageFile) {
    return Container(
      height: widget.radius * 2,
      width: widget.radius * 2,
      decoration: _buildImageDecoration(),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.radius),
        child: Image.file(
          imageFile,
          height: widget.radius * 2,
          width: widget.radius * 2,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  // Method to handle network image
  Widget _buildImageFromNetwork(String imageUrl) {
    return Container(
      height: widget.radius * 2,
      width: widget.radius * 2,
      decoration: _buildImageDecoration(),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.radius),
        child: Image.network(
          imageUrl,
          height: widget.radius * 2,
          width: widget.radius * 2,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) {
              return child;
            } else {
              return Center(
                child: CircularProgressIndicator(
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                      (loadingProgress.expectedTotalBytes ?? 1)
                      : null,
                ),
              );
            }
          },
          errorBuilder: (context, error, stackTrace) {
            return Center(child: Icon(Icons.error, size: 35));
          },
        ),
      ),
    );
  }

  // Method for placeholder content
  Widget _buildPlaceholder() {
    return Container(
      height: widget.radius * 2,
      width: widget.radius * 2,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: primaryColor.withOpacity(0.2),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.image_outlined, color: primaryColor, size: 30),
            Text(
              "upload".tr(),
              style: TextStyle(color: primaryColor),
            )
          ],
        ),
      ),
    );
  }

  // Shared decoration for the image containers
  BoxDecoration _buildImageDecoration() {
    return BoxDecoration(
      shape: BoxShape.circle,
      boxShadow: [
        BoxShadow(
          color: primaryColor.withOpacity(0.2),
          blurRadius: 8,
          spreadRadius: 2,
        )
      ],
    );
  }

  // Build camera button widget
  Widget _buildCameraButton() {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        height: widget.radius * 0.66, // 2/3 of the radius
        width: widget.radius * 0.66,  // 2/3 of the radius
        decoration: BoxDecoration(
          color: primaryColor,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Icon(Icons.camera_alt_outlined, color: Colors.white, size: 22),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.radius * 2,
      width: widget.radius * 2 + 5, // Add slight width for the camera button
      child: Stack(
        children: [
          GestureDetector(onTap: widget.onTap, child: _buildImageContent()),
          Align(alignment: Alignment.bottomRight, child: _buildCameraButton()),
        ],
      ),
    );
  }
}
