// Import necessary packages and files.
import 'package:get/get.dart';
import '../../../app/app_routes.dart';
import '../../../data/models/mutual_fund_model.dart';
import '../../../data/providers/api_provider.dart';
import '../../../data/repositories/auth_repository.dart';
import '../../../data/repositories/mutual_fund_repository.dart';

// This ViewModel now manages the data and logic for the entire Home screen,
// including user details and the list of mutual funds.
class HomeViewModel extends GetxController {
  // --- DEPENDENCIES ---
  final AuthRepository _authRepository = AuthRepository();
  final MutualFundRepository _fundRepository =
      MutualFundRepository(apiProvider: ApiProvider());

  // --- STATE VARIABLES ---
  // State for user details
  final RxString userName = ''.obs;
  final RxBool isLoadingUser = true.obs;

  // State for the mutual fund list
  final RxList<MutualFund> fundList = <MutualFund>[].obs;
  final RxBool isLoadingFunds = true.obs;

  // --- LIFECYCLE METHODS ---
  @override
  void onInit() {
    super.onInit();
    // Fetch both user details and the fund list when the screen loads.
    _fetchUserDetails();
    fetchMutualFunds();
  }

  // --- PRIVATE METHODS ---
  // Fetches user details from the repository.
  void _fetchUserDetails() async {
    try {
      isLoadingUser.value = true;
      final userData = await _authRepository.getUserDetails();
      if (userData != null) {
        userName.value = userData['name'] ?? 'User';
      }
    } catch (e) {
      Get.snackbar('Error', 'Could not fetch user details.');
    } finally {
      isLoadingUser.value = false;
    }
  }

  // --- PUBLIC METHODS ---

  // Fetches the list of mutual funds from the repository.
  Future<void> fetchMutualFunds({bool isRefresh = false}) async {
    try {
      if (!isRefresh) {
        isLoadingFunds.value = true;
      }
      final List<MutualFund> funds = await _fundRepository.getMutualFunds();
      fundList.assignAll(funds);
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to fetch mutual funds: ${e.toString()}',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      if (!isRefresh) {
        isLoadingFunds.value = false;
      }
    }
  }

  // Method for the pull-to-refresh action.
  Future<void> refreshFunds() async {
    await fetchMutualFunds(isRefresh: true);
  }

  // Logs the user out and navigates to the login screen.
  void logout() async {
    await _authRepository.logout();
    Get.offAllNamed(AppRoutes.LOGIN);
  }
}
