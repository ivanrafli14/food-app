import 'dart:developer';

import 'package:camera/camera.dart';
import 'package:flutter/services.dart';
import 'package:food_app/app/data/model/interference_model.dart';
import 'package:food_app/app/services/firebase_ml_service.dart';
import 'package:food_app/app/services/isolate_interference.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'dart:isolate';

class ImageClassificationService {
  //TODO: Implement ImageClassificationService
  late final Interpreter interpreter;
  late final List<String> labels;
  late Tensor inputTensor;
  late Tensor outputTensor;
  late final IsolateInterference isolateInference;

  final FirebaseMlService _firebaseMlService = FirebaseMlService();

  Future<void> _loadModel() async {
    final modelFile = await _firebaseMlService.loadModel();
    final options = InterpreterOptions()
      ..useNnApiForAndroid = true
      ..useMetalDelegateForIOS = true;

    interpreter = await Interpreter.fromFile(modelFile, options: options);

    inputTensor = interpreter.getInputTensors().first;
    outputTensor = interpreter.getOutputTensors().first;

    log('Interpreter loaded successfully');
  }

  Future<void> _loadLabels() async {
    final labelTxt = await rootBundle.loadString('assets/label.txt');
    labels = labelTxt.split('\n');
  }

  Future<void> initHelper() async {
    await _loadLabels();
    await _loadModel();
    isolateInference = IsolateInterference();
    await isolateInference.startIsolate();
  }

  Future<Map<String, double>> analyzeImage(String imagePath) async {
    var isolateModel = InterferenceModel(
      imagePath: imagePath,
      interpreterAddress: interpreter.address,
      labels: labels,
      inputShape: inputTensor.shape,
      outputShape: outputTensor.shape,
    );

    ReceivePort responsePort = ReceivePort();
    isolateInference.sendPort.send(
      isolateModel..responsePort = responsePort.sendPort,
    );
    var results = await responsePort.first;
    return results;
  }

  Future<void> close() async {
    await isolateInference.close();
  }
}
