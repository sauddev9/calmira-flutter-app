import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:calmira/controllers/uploads/uploads_list_controller.dart';
import 'package:calmira/widgets/shimmer/skeleton_list_tile.dart';
import 'package:calmira/Models/upload/upload_model.dart';

class UploadsListView extends StatelessWidget {
  const UploadsListView({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(UploadsListController());
    return Scaffold(
      appBar: AppBar(
        title: const Text('Uploaded Files'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => c.refreshUploads(),
          ),
        ],
      ),
      body: Obx(() {
        if (c.isLoading.value) {
          return ListView.separated(
            padding: const EdgeInsets.all(8),
            itemBuilder: (_, __) => const SkeletonListTile(),
            separatorBuilder: (_, __) => const SizedBox(height: 4),
            itemCount: 8,
          );
        }
        if (c.uploads.isEmpty) {
          return const Center(child: Text('No files uploaded yet.'));
        }
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemBuilder: (_, i) {
            final upload = c.uploads[i];
            return Card(
              child: ListTile(
                leading: _buildFileIcon(upload),
                title: Text(
                  upload.originalFilename,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Size: ${upload.fileSizeFormatted}'),
                    // Text('Type: ${upload.contentType}'),
                    // Text('Uploaded: ${_formatDate(upload.uploadDate!)}'),
                  ],
                ),
              ),
            );
          },
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemCount: c.uploads.length,
        );
      }),
    );
  }

  Widget _buildFileIcon(UploadModel upload) {
    IconData iconData;
    Color iconColor;

    if (upload.isImage) {
      iconData = Icons.image;
      iconColor = Colors.green;
    } else if (upload.isPdf) {
      iconData = Icons.picture_as_pdf;
      iconColor = Colors.red;
    } else {
      iconData = Icons.insert_drive_file;
      iconColor = Colors.blue;
    }

    return CircleAvatar(
      backgroundColor: iconColor.withOpacity(0.1),
      child: Icon(iconData, color: iconColor),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  void _viewFile(UploadModel upload) {
    // You can implement file viewing logic here
    // For now, just show a snackbar
    Get.snackbar(
      'View File',
      'Opening ${upload.originalFilename}',
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
