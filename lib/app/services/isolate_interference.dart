import 'dart:isolate';
import 'package:food_app/app/utils/image_tensor_utils.dart';
import 'package:food_app/app/data/model/interference_model.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

class IsolateInterference {
  late ReceivePort _receivePort;
  late Isolate _isolate;
  late SendPort _sendPort;

  SendPort get sendPort => _sendPort;

  Future<void> startIsolate() async {
    _receivePort = ReceivePort();
    _isolate = await Isolate.spawn(_isolateEntry, _receivePort.sendPort);

    _sendPort = await _receivePort.first as SendPort;
  }

  Future<void> close() async {
    _isolate.kill(priority: Isolate.immediate);
    _receivePort.close();
  }

  static void _isolateEntry(SendPort mainSendPort) {
    final receivePort = ReceivePort();
    mainSendPort.send(receivePort.sendPort);

    final imageUtils = ImageTensorUtils();

    receivePort.listen((dynamic message) async {
      if (message is InterferenceModel) {
        try {
          final inputTensor = imageUtils.imageToInputTensor(
            message.imagePath!,
            message.inputShape,
          );

          final outputTensor = [List<int>.filled(message.outputShape[1], 0)];

          final result = _runInference(
            inputTensor,
            outputTensor,
            message.interpreterAddress,
          );

          final maxScore = result.reduce((a, b) => a + b);
          final values = result
              .map((e) => e.toDouble() / maxScore.toDouble())
              .toList();

          final classification = Map.fromIterables(message.labels, values);
          classification.removeWhere((key, value) => value == 0);

          message.responsePort.send(classification);
        } catch (e, st) {
          print('Isolate error: $e\n$st');
          message.responsePort.send({'error': e.toString()});
        }
      }
    });
  }

  static List<int> _runInference(
    List<List<List<List<num>>>> input,
    List<List<int>> output,
    int interpreterAddress,
  ) {
    final interpreter = Interpreter.fromAddress(interpreterAddress);
    interpreter.run(input, output);
    return output.first;
  }
}
