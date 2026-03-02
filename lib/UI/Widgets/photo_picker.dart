import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
class PhotoPicker extends StatelessWidget {
  const PhotoPicker({
    super.key, required this.onTap, required this.selectedimage,
  });


  final VoidCallback onTap;
  final XFile ? selectedimage;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 50,
      decoration: BoxDecoration(
          color: Colors.white,

      ),

      child: Row(
        children: [
          InkWell(
            onTap: onTap,

            child: Container(
              alignment: Alignment.center,
              width: 150 ,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(10), topLeft: Radius.circular(10)),

              ),
              child: Text('Photos',style: TextStyle(fontSize: 20,color: Colors.white),),

            ),
          ),
          Expanded(
            child: Container(

              height: 50,
              child: Text(selectedimage==null ? 'No Image Selected': selectedimage!.name,style: TextStyle(fontSize: 20,color: Colors.black),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(bottomRight: Radius.circular(10), topRight: Radius.circular(10)),

              ),

            ),
          )
        ],
      ),
    );
  }
}
