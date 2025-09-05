import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class MyImagePicker extends StatefulWidget {
  const MyImagePicker({super.key});

  @override
  State<MyImagePicker> createState() => _MyImagePickerState();
}

class _MyImagePickerState extends State<MyImagePicker> {
  XFile? file;
  final ImagePicker _picker = ImagePicker();
  List<XFile>? files;

  void pickImages() async {
    final XFile? photo = await _picker.pickImage(source: ImageSource.gallery);

    setState(() {
      file = photo;
    });
  }

  void pickMultipleImages() async {
    final List<XFile> photos = await _picker.pickMultiImage();

    files = photos;

    for (int i = 0; i < files!.length; i++) {
      log(files![i].path);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Image Picker")),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(height: 40),
          Container(
            height: 400,
            width: MediaQuery.of(context).size.width,
            color: Colors.grey.shade200,

            child: Center(
              child: file == null
                  ? Text("No Image Picked")
                  : Image.file(File(file!.path)),
            ),
          ),

          SizedBox(height: 30),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(onPressed: pickImages, child: Text("Pick Image")),

              SizedBox(width: 10),

              ElevatedButton(
                onPressed: pickMultipleImages,
                child: Text("Pick Images"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
