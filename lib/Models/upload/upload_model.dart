class UploadModel {
  final int id;
  final String originalFilename;
  final int? fileSize;
  final String contentType;
  final String storageUrl;
  final DateTime? uploadDate;

  UploadModel({
    required this.id,
    required this.originalFilename,
    this.fileSize,
    required this.contentType,
    required this.storageUrl,
    this.uploadDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'original_filename': originalFilename,
      'file_size': fileSize,
      'content_type': contentType,
      'storage_url': storageUrl,
      'upload_date': uploadDate?.toIso8601String(),
    };
  }

  factory UploadModel.fromMap(Map<String, dynamic> map) {
    return UploadModel(
      id: map['id'] ?? 0,
      originalFilename: map['original_filename'] ?? '',
      fileSize: map['file_size'],
      contentType: map['content_type'] ?? '',
      storageUrl: map['storage_url'] ?? '',
      uploadDate: map['upload_date'] != null
          ? DateTime.parse(map['upload_date'])
          : null,
    );
  }

  String get fileSizeFormatted {
    if (fileSize == null) return 'Unknown size';
    if (fileSize! < 1024) return '${fileSize} B';
    if (fileSize! < 1024 * 1024)
      return '${(fileSize! / 1024).toStringAsFixed(1)} KB';
    return '${(fileSize! / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  String get fileExtension {
    final parts = originalFilename.split('.');
    return parts.length > 1 ? parts.last.toLowerCase() : '';
  }

  bool get isImage {
    return contentType.startsWith('image/');
  }

  bool get isPdf {
    return contentType == 'application/pdf';
  }
}

class UploadResponse {
  final String message;
  final UploadModel? file;

  UploadResponse({
    required this.message,
    this.file,
  });

  factory UploadResponse.fromMap(Map<String, dynamic> map) {
    return UploadResponse(
      message: map['message'] ?? '',
      file: map['file'] != null ? UploadModel.fromMap(map['file']) : null,
    );
  }
}

class UploadsListResponse {
  final List<UploadModel> uploads;

  UploadsListResponse({
    required this.uploads,
  });

  factory UploadsListResponse.fromMap(Map<String, dynamic> map) {
    return UploadsListResponse(
      uploads: map['uploads'] != null
          ? List<UploadModel>.from(
              map['uploads'].map((x) => UploadModel.fromMap(x)))
          : [],
    );
  }
}
