import 'package:demandium_provider/feature/dashboard/widgets/advertisement_section.dart';
import 'package:demandium_provider/feature/nav/widgets/subscription_trail_end_widget.dart';
import 'package:get/get.dart';
import 'package:demandium_provider/utils/core_export.dart';

import '../dashbord_bookings/dashbord_bookings_controller.dart';

class DashBoardScreen extends StatefulWidget {
  const DashBoardScreen({super.key});

  @override
  State<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen> {
  final toolTip = JustTheController();
  final CrewDashboardBookingController bookingController = Get.put(CrewDashboardBookingController());

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    final dashboardController = Get.find<DashboardController>();
    final businessSettingController = Get.find<BusinessSettingController>();

    dashboardController.getMonthlyBookingsDataForChart(DateConverter.stringYear(now), now.month.toString());
    dashboardController.getYearlyBookingsDataForChart(DateConverter.stringYear(now));
    businessSettingController.getBookingSettingsDataFromServer();
    businessSettingController.getServiceAvailabilitySettingsFromServer();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UserProfileController>(
      builder: (userProfileController) {
        bool canShow = userProfileController.providerModel != null &&
            userProfileController.providerModel!.content != null &&
            userProfileController.providerModel!.content!.subscriptionInfo != null &&
            userProfileController.providerModel!.content!.subscriptionInfo!.subscribedPackageDetails != null &&
            userProfileController.providerModel!.content!.subscriptionInfo!.subscribedPackageDetails!.trialDuration != 0 &&
            DateConverter.countDays(
                endDate: DateTime.parse(userProfileController.providerModel!.content!.subscriptionInfo!.subscribedPackageDetails!.packageEndDate!)) >
                0;

        return Scaffold(
          backgroundColor: Theme.of(context).colorScheme.surface,
          appBar: MainAppBar(
            color: Theme.of(context).primaryColor,
            title: AppConstants.appName,
            titleFontSize: Dimensions.fontSizeExtraLarge + 4,
          ),
          body: RefreshIndicator(
            color: Theme.of(context).primaryColorLight,
            backgroundColor: Theme.of(context).cardColor,
            onRefresh: () async {
              final now = DateTime.now();
              final dashboardController = Get.find<DashboardController>();

              await dashboardController.getDashboardData();
              dashboardController.changeGraph(EarningType.monthly);
              dashboardController.changeRecentActivityView(status: true, shouldUpdate: true);
              dashboardController.changeTypeOfShowBookingStatus(status: true, shouldUpdate: true);

              await dashboardController.getMonthlyBookingsDataForChart(DateConverter.stringYear(now), now.month.toString());
              await dashboardController.getYearlyBookingsDataForChart(DateConverter.stringYear(now));
              await Get.find<UserProfileController>().getProviderInfo(reload: true);
              Get.find<NotificationController>().getNotifications(1, saveNotificationCount: false);
              Get.find<SplashController>().getConfigData();
            },
            child: SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                children: [
                  TopCardSection(toolTip: toolTip),
                 // const AdvertisementSection(),
                 // const GraphSection(),
                 // const RecentActivitySection(),
                 // const MySubscriptionSection(),
                 // const ServiceManSection(),


                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Text("Daily Car Wash",style: TextStyle(fontSize: Dimensions.fontSizeLarge,
                      fontWeight: FontWeight.w500,),),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Obx(() {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: bookingController.statusFilters.map((status) {
                              final isSelected = bookingController.selectedFilter.value == status;
                              return Padding(
                                padding: const EdgeInsets.only(right: 8.0),
                                child: TextButton.icon(
                                  icon: Icon(
                                    status == 'pending' ? Icons.hourglass_top : Icons.check_circle_outline,
                                    color: isSelected ? Colors.white : Colors.black,
                                    size: 18,
                                  ),
                                  label: Text(
                                    status.capitalize!,
                                    style: TextStyle(
                                      fontSize: Dimensions.fontSizeSmall,
                                      fontWeight: FontWeight.w500,
                                      color: isSelected ? Colors.white : Colors.black,
                                    ),
                                  ),
                                  style: TextButton.styleFrom(
                                    backgroundColor: isSelected ? Colors.deepPurple : Colors.transparent,
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      side: BorderSide(
                                        color: isSelected ? Colors.deepPurple : Colors.grey.shade300,
                                      ),
                                    ),
                                  ),
                                  onPressed: () => bookingController.updateFilter(status),
                                ),
                              );
                            }).toList(),
                          ),
                          Column(
                            children: [
                              Text(
                                'Select Slot',
                                style: robotoMedium.copyWith(fontSize: 12),
                              ),
                              Row(
                                children: [
                                  const Icon(Icons.schedule, size: 20, color: Colors.grey),
                                  const SizedBox(width: 8),
                                  DropdownButton<String>(
                                    value: bookingController.selectedTimeSlot.value,
                                    underline: const SizedBox(),
                                    icon: const Icon(Icons.arrow_drop_down),
                                    items: bookingController.timeSlots.map((slot) {
                                      return DropdownMenuItem(
                                        value: slot,
                                        child: Text(
                                          slot,
                                          style: const TextStyle(fontSize: 12, color: Colors.black87),
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (val) {
                                      if (val != null) {
                                        bookingController.updateTimeSlot(val);
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      );
                    }),
                  ),
                  Obx(() {
                    return bookingController.isLoading.value
                        ? const Center(child: CircularProgressIndicator())
                        : bookingController.filteredBookings.isEmpty
                        ? const Center(child: Text('No bookings found.'))
                        : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: bookingController.filteredBookings.length,
                      itemBuilder: (context, index) {
                        final booking = bookingController.filteredBookings[index];
                        return GestureDetector(
                          onTap: () {

                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => BookingDetailsScreen(
                                    bookingId: booking.id, // pass data if needed
                                  ),
                                ),);


                            // Navigate to BookingDetailsScreen if needed
                          },
                          child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Theme.of(context).cardColor,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 5,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Vehicle No: ${booking.vehicle.vehicleNo}',
                                        style: TextStyle(
                                          fontSize: Dimensions.fontSizeLarge,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Model: ${booking.vehicle.model}',
                                        style: TextStyle(
                                          fontSize: Dimensions.fontSizeSmall,
                                          color: Theme.of(context).hintColor,
                                        ),
                                      ),
                                      const Text(
                                        'Total amount',
                                        style: TextStyle(color: Colors.orange),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'OMR ${booking.totalBookingAmount.toStringAsFixed(2)}',
                                        style: TextStyle(
                                          fontSize: Dimensions.fontSizeSmall,
                                          color: Colors.orange,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox.shrink(),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  GestureDetector(
                                    onTap: () {
                                      // Navigate or show map
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(vertical: 8),
                                      decoration: BoxDecoration(
                                        color: Colors.purple[50],
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.location_on, color: Colors.deepPurple, size: 16),
                                          SizedBox(width: 8),
                                          Text(
                                            'Customer Location',
                                            style: TextStyle(color: Colors.black87),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  }),


                  const ServiceManSection(),
                ],
              ),
            ),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
          floatingActionButton:
          canShow && !userProfileController.trialWidgetNotShow ? const SubscriptionTrailEndWidget() : const SizedBox(),
        );
      },
    );
  }
}
