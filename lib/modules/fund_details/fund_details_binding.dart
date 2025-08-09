// Import necessary packages and files.
import 'package:get/get.dart';
import 'view_models/fund_details_viewmodel.dart';

// This binding class is responsible for creating the FundDetailsViewModel
// when the FundDetailsView is loaded.
class FundDetailsBinding extends Bindings {
  @override
  void dependencies() {
    // Get.lazyPut() is an efficient way to create the ViewModel.
    // It will only be instantiated when it is first needed by the view.
    Get.lazyPut<FundDetailsViewModel>(() => FundDetailsViewModel());
  }
}
