import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../../../api/api_client.dart';
import 'dashbord_booking_model.dart';

class CrewDashboardBookingController extends GetxController {
  RxList<Content> bookings = <Content>[].obs;
  RxList<Content> filteredBookings = <Content>[].obs;

  RxString selectedFilter = 'pending'.obs;
  RxString selectedTimeSlot = 'all'.obs;

  RxBool isLoading = false.obs;

  final List<String> statusFilters = ["pending", "completed"];
  final List<String> timeSlots = ['all', '5am to 10am', '5pm to 10pm'];

  @override
  void onInit() {
    super.onInit();
    fetchBookings();
  }

  Future<void> fetchBookings() async {
    try {
      isLoading.value = true;

      final apiClient = Get.find<ApiClient>();
      final filter = selectedFilter.value;
      final slot = selectedTimeSlot.value;
      final slotParam = slot != 'all' ? '&slot=$slot' : '';

      final url =
          'https://madadservices.com/api/v1/provider/booking/service/todaybookings?limit=100&offset=1&filter=$filter$slotParam';

      print('--- API CALL START ---');
      print('Request URL: $url');
      print('Headers: ${{
        'Accept': 'application/json',
        'X-localization': 'en',
        if (apiClient.token != null && apiClient.token!.isNotEmpty)
          'Authorization': 'Bearer ${apiClient.token}',
      }}');

      final response = await http.get(
        Uri.parse(url),
        headers: {
          'Accept': 'application/json',
          'X-localization': 'en',
          if (apiClient.token != null && apiClient.token!.isNotEmpty)
            'Authorization': 'Bearer ${apiClient.token}',
        },
      );

      print('Response Status Code: ${response.statusCode}');

      try {
        final decodedJson = json.decode(response.body);
        final prettyJson = const JsonEncoder.withIndent('  ').convert(decodedJson);
        print('Response Body:\n$prettyJson');
      } catch (e) {
        print('Failed to decode response: $e');
        print('Raw Response Body: ${response.body}');
      }

      print('--- API CALL END ---');

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        final bookingDetails = DashboardBookingDetails.fromJson(jsonResponse);

        bookings.value = bookingDetails.content;
        filteredBookings.value = bookingDetails.content;
      } else {
        bookings.clear();
        filteredBookings.clear();
      }
    } catch (e) {
      bookings.clear();
      filteredBookings.clear();
      print('Fetch Error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void updateFilter(String status) {
    selectedFilter.value = status;
    fetchBookings();
  }

  void updateTimeSlot(String slot) {
    selectedTimeSlot.value = slot;
    fetchBookings();
  }
}
