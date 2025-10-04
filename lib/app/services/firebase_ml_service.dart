import 'dart:io';

import 'package:firebase_ml_model_downloader/firebase_ml_model_downloader.dart';

class FirebaseMlService {
  Future<File> loadModel() async {
    final instance = FirebaseModelDownloader.instance;
    final model = await instance.getModel(
      'food-classification',
      FirebaseModelDownloadType.localModel,
      FirebaseModelDownloadConditions(
        iosAllowsBackgroundDownloading: false,
        iosAllowsCellularAccess: true,
        androidChargingRequired: false,
        androidWifiRequired: false,
        androidDeviceIdleRequired: false,
      ),
    );
    return model.file;
  }
}
