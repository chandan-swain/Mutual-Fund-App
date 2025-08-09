// Import necessary packages and files.
import 'package:get/get.dart';
import '../../../data/models/mutual_fund_model.dart';
import '../../../data/providers/api_provider.dart';
import '../../../data/repositories/mutual_fund_repository.dart';

// This ViewModel handles the logic for the FundListView.
class FundListViewModel extends GetxController {
  final MutualFundRepository _repository =
      MutualFundRepository(apiProvider: ApiProvider());

  final RxBool isLoading = true.obs;
  final RxList<MutualFund> fundList = <MutualFund>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchMutualFunds();
  }

  Future<void> fetchMutualFunds({bool isRefresh = false}) async {
    try {
      if (!isRefresh) isLoading.value = true;
      final funds = await _repository.getMutualFunds();
      fundList.assignAll(funds);
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch funds: ${e.toString()}');
    } finally {
      if (!isRefresh) isLoading.value = false;
    }
  }

  Future<void> refreshFunds() async {
    await fetchMutualFunds(isRefresh: true);
  }
}
