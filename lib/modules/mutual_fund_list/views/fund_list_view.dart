// Import necessary packages and files.
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/app_routes.dart';
import '../../../data/models/mutual_fund_model.dart';
import '../view_models/fund_list_viewmodel.dart';

// This view correctly displays a simple list of historical NAV data.
class FundListView extends GetView<FundListViewModel> {
  const FundListView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(FundListViewModel());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nippon India Small Cap Fund'),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.fundList.isEmpty) {
          return const Center(child: Text('No historical data found.'));
        }
        return RefreshIndicator(
          onRefresh: controller.refreshFunds,
          child: ListView.builder(
            itemCount: controller.fundList.length,
            itemBuilder: (context, index) {
              final MutualFund fund = controller.fundList[index];
              final navValue = double.tryParse(fund.nav) ?? 0.0;

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: ListTile(
                  title: Text('Date: ${fund.date}'),
                  trailing: Text(
                    'NAV: ₹${navValue.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  // Tapping a list item navigates to the details page.
                  onTap: () {
                    // We pass the correct scheme code to the details page.
                    Get.toNamed(AppRoutes.FUND_DETAILS, arguments: '118778');
                  },
                ),
              );
            },
          ),
        );
      }),
    );
  }
}
