class WaveformDataModel {
  final List<double> ecgData;
  final List<double> spo2Data;
  final List<double> respData;

  WaveformDataModel({
    required this.ecgData,
    required this.spo2Data,
    required this.respData,
  });

  factory WaveformDataModel.mock() {
    return WaveformDataModel(
      ecgData: _generateECGWaveform(),
      spo2Data: _generateSPO2Waveform(),
      respData: _generateRespWaveform(),
    );
  }

  static List<double> _generateECGWaveform() {
    List<double> data = [];
    for (int i = 0; i < 100; i++) {
      double t = i / 100.0;
      double value = 0.0;
      
      if (t < 0.1) {
        value = 0.0;
      } else if (t < 0.15) {
        value = (t - 0.1) / 0.05 * 0.3;
      } else if (t < 0.2) {
        value = 0.3 - (t - 0.15) / 0.05 * 0.3;
      } else if (t < 0.25) {
        value = -(t - 0.2) / 0.05 * 0.5;
      } else if (t < 0.35) {
        value = -0.5 + (t - 0.25) / 0.1 * 1.5;
      } else if (t < 0.4) {
        value = 1.0 - (t - 0.35) / 0.05 * 1.3;
      } else if (t < 0.5) {
        value = -0.3 + (t - 0.4) / 0.1 * 0.3;
      } else {
        value = 0.0;
      }
      
      data.add(value);
    }
    return data;
  }

  static List<double> _generateSPO2Waveform() {
    List<double> data = [];
    for (int i = 0; i < 100; i++) {
      double t = i / 100.0 * 2 * 3.14159;
      data.add((Math.sin(t) + 1) / 2);
    }
    return data;
  }

  static List<double> _generateRespWaveform() {
    List<double> data = [];
    for (int i = 0; i < 100; i++) {
      double t = i / 100.0 * 3.14159;
      data.add(Math.sin(t) * 0.8);
    }
    return data;
  }
}

class Math {
  static double sin(double x) {
    return _sin(x);
  }

  static double _sin(double x) {
    double result = 0;
    double term = x;
    for (int i = 1; i <= 10; i++) {
      result += term;
      term *= -x * x / ((2 * i) * (2 * i + 1));
    }
    return result;
  }
}
