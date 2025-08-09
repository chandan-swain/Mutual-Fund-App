// Import necessary packages and models.
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
// --- NEW: Import the Syncfusion Charts library ---
import 'package:syncfusion_flutter_charts/charts.dart';
import '../view_models/fund_details_viewmodel.dart';

// This view now correctly uses the Syncfusion Flutter Charts library.
class FundDetailsView extends GetView<FundDetailsViewModel> {
  const FundDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(controller.fundDetails.value?.schemeName ?? 'Loading...')),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.chartDataSource.isEmpty) {
          return const Center(child: Text('Could not load chart data.'));
        }

        final details = controller.fundDetails.value!;
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(details.schemeName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                _buildTags(details.schemeName),
                const SizedBox(height: 24),

                // --- FIX: Use the SfCartesianChart widget from Syncfusion ---
                SizedBox(
                  height: 300,
                  child: SfCartesianChart(
                    // Configure the X-axis for dates.
                    primaryXAxis: DateTimeAxis(
                      majorGridLines: const MajorGridLines(width: 0),
                      // --- THE FIX: Call the constructor with () ---
                      dateFormat: DateFormat.yMMMd(),
                    ),
                    // Configure the Y-axis for NAV values.
                    primaryYAxis: NumericAxis(
                      axisLine: const AxisLine(width: 0),
                      majorTickLines: const MajorTickLines(size: 0),
                      // Add number formatting for the NAV values.
                      numberFormat: NumberFormat.compact(),
                    ),
                    // --- NEW: Add TrackballBehavior to show readings on touch ---
                    trackballBehavior: TrackballBehavior(
                      enable: true,
                      activationMode: ActivationMode.singleTap,
                      tooltipSettings: const InteractiveTooltip(
                        enable: true,
                        format: 'point.x : ₹point.y', // Format for Date : ₹NAV
                      ),
                    ),
                    series: <CartesianSeries>[
                      // Use an AreaSeries for the filled graph effect.
                      AreaSeries<ChartData, DateTime>(
                        dataSource: controller.chartDataSource,
                        xValueMapper: (ChartData data, _) => data.x,
                        yValueMapper: (ChartData data, _) => data.y,
                        color: Colors.amber.withOpacity(0.4),
                        borderColor: Colors.amber,
                        borderWidth: 2,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                _buildRangeSelector(),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildTags(String schemeName) {
    List<String> tags = [];
    if (schemeName.toLowerCase().contains('equity')) tags.add('Equity');
    if (schemeName.toLowerCase().contains('direct')) tags.add('Direct');
    if (schemeName.toLowerCase().contains('index')) tags.add('Index Fund');

    return Wrap(
      spacing: 8.0,
      children: tags
          .map((tag) => Chip(
                label: Text(tag),
                backgroundColor: Colors.grey.shade800,
                labelStyle: const TextStyle(color: Colors.white),
              ))
          .toList(),
    );
  }

  Widget _buildRangeSelector() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: ChartRange.values.map((range) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: Obx(() => ChoiceChip(
                  label: Text(range.name.toUpperCase()),
                  selected: controller.selectedRange.value == range,
                  onSelected: (selected) {
                    if (selected) {
                      controller.changeRange(range);
                    }
                  },
                )),
          );
        }).toList(),
      ),
    );
  }
}

