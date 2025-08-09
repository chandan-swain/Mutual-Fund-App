// This file contains the models for the detailed fund data.

// Represents a single entry in the fund's historical data.
class FundHistoryData {
  final String date;
  final String nav;

  FundHistoryData({required this.date, required this.nav});

  // This factory constructor correctly parses the 'date' and 'nav' fields
  // from the API response.
  factory FundHistoryData.fromJson(Map<String, dynamic> json) {
    return FundHistoryData(
      date: json['date'] ?? 'N/A', // Ensures 'date' is read correctly.
      nav: json['nav'] ?? '0.00',
    );
  }
}

// Represents the complete response for a single fund's details.
class FundDetails {
  final String schemeName;
  final String fundHouse;
  final List<FundHistoryData> data;

  FundDetails({
    required this.schemeName,
    required this.fundHouse,
    required this.data,
  });

  factory FundDetails.fromJson(Map<String, dynamic> json) {
    // The 'data' from the API is a list of objects.
    var dataList = json['data'] as List;
    // We map this list into our FundHistoryData model.
    List<FundHistoryData> historyData =
        dataList.map((i) => FundHistoryData.fromJson(i)).toList();

    return FundDetails(
      // The metadata is in a nested 'meta' object.
      schemeName: json['meta']['scheme_name'] ?? 'Unknown Name',
      fundHouse: json['meta']['fund_house'] ?? 'Unknown House',
      data: historyData,
    );
  }
}
