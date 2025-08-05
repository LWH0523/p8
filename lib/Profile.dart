
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

class ProfilePage extends StatelessWidget {
  final String userName;
  const ProfilePage({super.key, required this.userName});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ProfileImage(userName: userName),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileImage extends StatefulWidget {
  final String userName;
  const ProfileImage({super.key, required this.userName});

  @override
  State<ProfileImage> createState() => _ProfileImageState();
}

class _ProfileImageState extends State<ProfileImage> {
  File? _image;
  final picker = ImagePicker();

  //Image Picker function to get image from gallery
  Future getImageFromGallery() async {
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _image = File(pickedFile.path);
      });
    }
  }


  Future<void> savePicture() async {
    if (_image != null) {
      try {
        // Save the image to a specific location
        final appDocDir = await getApplicationDocumentsDirectory();
        final newImagePath = '${appDocDir.path}/${widget.userName}.png';
        await _image!.copy(newImagePath);
        print('File image copied successfully to $newImagePath');
      } catch (e) {
        print('File error copying image: $e');
      }
    } else {
      AlertDialog(
        title: const Text('Profile Image'),
        content: const SingleChildScrollView(
          child: ListBody(
            children: <Widget>[
              Text('Profile Image'),
              Text('Profile Image file is missing.'),
            ],
          ),
        ),
        actions: <Widget>[
          TextButton(
            child: const Text('Close'),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ],
      );
    }
  }

  Future<void> loadProfileImage() async {
    // Get the application documents directory
    final appDocDir = await getApplicationDocumentsDirectory();
    final imagePath = '${appDocDir.path}/${widget.userName}.png';

    // Create the destination file path
    final file = File(imagePath);

    if (await file.exists()) {
      setState(() {
        _image = file;
        print('File path: $imagePath');
      });
    } else {
      print('File not found in $imagePath');
    }
  }

  @override
  void initState() {
    super.initState();
    loadProfileImage();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      //test
      child: Column(
        children: [

          _image == null
              ? Image.asset(
            'assets/profile.png',
            width: 150,
            height: 150,
          )
              : Image.file(
            _image!,
            width: 150,
            height: 150,
          ),

          const SizedBox(height: 8.0,),

          Text('Welcome ${widget.userName}'),

          const SizedBox(height: 8.0,),

          IconButton(
            icon: const Icon(Icons.edit),
            color: Colors.grey,
            onPressed: () {
              getImageFromGallery();
            },
          ),
          const SizedBox(height: 8.0,),
          ElevatedButton(
              onPressed: () {
                savePicture();
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Profile image saved.')));
              },
              child: const Text('Save')
          ),
        ],
      ),
    );
  }
}
