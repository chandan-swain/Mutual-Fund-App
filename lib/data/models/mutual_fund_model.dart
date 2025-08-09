// This file defines the data structure for a single historical NAV entry.

class MutualFund {
  // --- PROPERTIES ---
  // We add an 'id' property to uniquely identify each entry.
  final String id;
  final String date;
  final String nav;

  // --- CONSTRUCTOR ---
  MutualFund({
    required this.id,
    required this.date,
    required this.nav,
  });

  // --- FACTORY CONSTRUCTOR for JSON Deserialization ---
  // This factory creates a MutualFund instance from a single entry
  // in the 'data' list of the API response.
  factory MutualFund.fromJson(Map<String, dynamic> json) {
    // The date from the API is a reliable unique identifier for this list.
    final dateValue = json['date'] ?? 'No Date';

    return MutualFund(
      // --- THE FIX ---
      // Use the date as the unique ID.
      id: dateValue,
      // It correctly reads the 'date' and 'nav' keys from the JSON.
      date: dateValue,
      nav: json['nav'] ?? '0.00',
    );
  }
}
