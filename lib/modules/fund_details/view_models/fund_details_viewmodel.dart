// Import necessary packages and models.
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../data/models/fund_detail_model.dart';
import '../../../data/providers/api_provider.dart';

// --- NEW: A simple class to hold data for the Syncfusion chart ---
class ChartData {
  ChartData(this.x, this.y);
  final DateTime x;
  final double y;
}

// Enum to represent the selected time range for the chart.
enum ChartRange { m1, m3, m6, y1, y3, max }

// This ViewModel is now adapted for Syncfusion Charts.
class FundDetailsViewModel extends GetxController {
  final ApiProvider _apiProvider = ApiProvider();

  final RxBool isLoading = true.obs;
  final Rx<FundDetails?> fundDetails = Rx<FundDetails?>(null);
  List<FundHistoryData> _fullHistory = [];

  // --- UPDATED: This list now holds ChartData objects ---
  final RxList<ChartData> chartDataSource = <ChartData>[].obs;
  final Rx<ChartRange> selectedRange = ChartRange.max.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null && Get.arguments is String) {
      final String schemeCode = Get.arguments as String;
      fetchFundDetails(schemeCode);
    } else {
      isLoading.value = false;
    }
  }

  void fetchFundDetails(String schemeCode) async {
    try {
      isLoading.value = true;
      final responseData = await _apiProvider.getFundDetails(schemeCode);
      fundDetails.value = FundDetails.fromJson(responseData);
      _fullHistory = fundDetails.value?.data.reversed.toList() ?? [];
      updateChartData();
    } catch (e) {
      print("Error fetching fund details: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void updateChartData() {
    if (_fullHistory.isEmpty) return;

    final DateFormat formatter = DateFormat("dd-MM-yyyy");
    final DateTime endDate = formatter.parse(_fullHistory.last.date);
    DateTime startDate;

    switch (selectedRange.value) {
      case ChartRange.m1:
        startDate = endDate.subtract(const Duration(days: 30));
        break;
      case ChartRange.m3:
        startDate = endDate.subtract(const Duration(days: 90));
        break;
      case ChartRange.m6:
        startDate = endDate.subtract(const Duration(days: 180));
        break;
      case ChartRange.y1:
        startDate = endDate.subtract(const Duration(days: 365));
        break;
      case ChartRange.y3:
        startDate = endDate.subtract(const Duration(days: 365 * 3));
        break;
      case ChartRange.max:
      default:
        startDate = formatter.parse(_fullHistory.first.date);
    }

    List<ChartData> data = [];
    for (final history in _fullHistory) {
      final DateTime? date = formatter.tryParse(history.date);
      if (date != null && (date.isAfter(startDate) || date.isAtSameMomentAs(startDate))) {
        data.add(ChartData(date, double.tryParse(history.nav) ?? 0));
      }
    }
    chartDataSource.assignAll(data);
  }

  void changeRange(ChartRange range) {
    selectedRange.value = range;
    updateChartData();
  }
}
