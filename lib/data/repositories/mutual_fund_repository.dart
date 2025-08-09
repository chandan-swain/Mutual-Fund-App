// Import the necessary model and provider.
import '../models/mutual_fund_model.dart';
import '../providers/api_provider.dart';

// The MutualFundRepository is responsible for fetching and processing mutual fund data.
class MutualFundRepository {
  final ApiProvider apiProvider;

  // Constructor to inject the ApiProvider dependency.
  MutualFundRepository({required this.apiProvider});

  // Method to get a list of mutual funds.
  Future<List<MutualFund>> getMutualFunds() async {
    try {
      print('MutualFundRepository: Fetching funds from ApiProvider...');
      // Call the provider to get the raw list of fund data.
      final List<dynamic> rawData = await apiProvider.getMutualFunds();

      // Map the raw data (a list of maps) into a list of MutualFund objects.
      final List<MutualFund> funds = rawData.map((json) {
        return MutualFund.fromJson(json as Map<String, dynamic>);
      }).toList();

      print('MutualFundRepository: Successfully parsed ${funds.length} funds.');
      return funds;

    } catch (e) {
      // If an error occurs, print it and re-throw it to be handled by the ViewModel.
      print('MutualFundRepository: Error fetching funds - $e');
      rethrow;
    }
  }
}
