import 'package:http/http.dart' as http;

/// Scaffold client to call a predictive endpoint (Cloud Function) which returns
/// risk scores for students. Replace URL with your deployed function URL.
class PredictionsService {
  final String endpoint;
  PredictionsService({required this.endpoint});

  Future<double> getRiskScore(String studentId) async {
    final resp = await http.get(
      Uri.parse('$endpoint?r=${Uri.encodeComponent(studentId)}'),
    );
    if (resp.statusCode != 200) throw Exception('Prediction request failed');
    final body = resp.body;
    // expect a simple numeric score in body
    return double.tryParse(body) ?? 0.0;
  }
}
