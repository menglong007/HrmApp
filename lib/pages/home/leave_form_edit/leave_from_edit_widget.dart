import 'dart:io';

import 'package:hrm_system/xcore.dart';
import 'package:file_icon/file_icon.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class ListAttachmentWidget extends GetView<LeaveFormEditController> {
  const ListAttachmentWidget({super.key, required this.myFiles});
  final List<dynamic> myFiles;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: ListTile.divideTiles(
        context: context,
        tiles: List.generate(myFiles.length, (index) {
          final dynamic file = myFiles[index];
          final fileName = file is String ? file.split('/').last : (file as File).path.split('/').last;
          return ListTile(
            title: Text(fileName),
            visualDensity: const VisualDensity(vertical: 3),
            trailing: IconButton(
              icon: const Icon(Icons.close),
              onPressed: () {
                controller.listAttachment.value.removeAt(index);
                controller.listAttachment.refresh();
              },
            ),
            leading: _iconLeading(file),
          );
        }),
      ).toList(),
    );
  }

  Widget _iconLeading(Object obj) {
    if (obj is String) {
      return obj.split('/').last.isImage() ? Image.network("https://storage.googleapis.com/hrm_system-bucket-public/$obj", width: 50, height: 50,) : FileIcon(obj.split('/').last, size: 24);
    } else if(obj is File) {
      return obj.path.split('/').last.isImage() ? Image.file(obj, width: 50, height: 50,) : FileIcon(
        obj.path.split('/').last,
        size: 24,
      );
    }
    return const Icon(Icons.error);
  }
}
