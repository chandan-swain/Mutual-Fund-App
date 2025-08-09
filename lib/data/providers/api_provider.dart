// Import necessary packages.
import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiProvider {
  // The URL for the specific fund you want to display.
  final String _specificFundUrl = "https://api.mfapi.in/mf/118778";

  // This method will now fetch the historical data for ONLY the specific fund.
  Future<List<dynamic>> getMutualFunds() async {
    final url = Uri.parse(_specificFundUrl);
    try {
      print('ApiProvider: Fetching specific fund data from $url...');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        // --- THE FIX ---
        // 1. Decode the entire response as a Map.
        final Map<String, dynamic> responseData = json.decode(response.body);
        // 2. Extract the 'data' key, which contains the list of NAV history.
        final List<dynamic> data = responseData['data'];
        return data;
      } else {
        throw Exception('Failed to load mutual funds');
      }
    } catch (e) {
      throw Exception('An error occurred while fetching funds: $e');
    }
  }

  // This method can still be used later if you want to build a details page for other funds.
  Future<Map<String, dynamic>> getFundDetails(String schemeCode) async {
    final url = Uri.parse('https://api.mfapi.in/mf/$schemeCode');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load fund details for $schemeCode');
      }
    } catch (e) {
      throw Exception('An error occurred while fetching fund details: $e');
    }
  }
}
