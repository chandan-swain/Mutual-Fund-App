import 'package:get/get.dart';
import 'view_models/fund_list_viewmodel.dart';

class FundListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FundListViewModel>(() => FundListViewModel());
  }
}
