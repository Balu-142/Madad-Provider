import 'package:get/get.dart';
import 'package:demandium_provider/utils/core_export.dart';

class BookingInformationView extends StatelessWidget {
  final BookingDetailsContent bookingDetails;
  final bool isSubBooking;
  const BookingInformationView({super.key, required this.bookingDetails, required this.isSubBooking});

  @override
  Widget build(BuildContext context) {

    final expiryDate = bookingDetails.endDate ?? "";

    final contactNo = (bookingDetails.vehicle?.contactNo != null &&
        bookingDetails.vehicle!.contactNo!.trim().length >= 6)
        ? bookingDetails.vehicle!.contactNo!
        : bookingDetails.serviceAddress?.contactPersonNumber ??
        bookingDetails.subBooking?.serviceAddress?.contactPersonNumber ??
        '';


    return  GetBuilder<BookingDetailsController>(builder: (bookingDetailsController){
      return Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          boxShadow: Get.find<ThemeController>().darkTheme ? null : lightShadow
        ),
        padding: const EdgeInsets.symmetric(vertical: Dimensions.paddingSizeSmall, horizontal: Dimensions.paddingSizeDefault),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(children: [
                    Text('${'booking'.tr} # ${bookingDetails.readableId}',
                      overflow: TextOverflow.ellipsis,
                      style: robotoBold.copyWith(fontSize: Dimensions.fontSizeLarge,
                          color: Theme.of(context).textTheme.bodyLarge!.color?.withValues(alpha:0.9), decoration: TextDecoration.none
                      ),
                    ),
                    if(isSubBooking) Container(
                      decoration: const BoxDecoration(shape: BoxShape.circle, color: Colors.green),
                      padding: const EdgeInsets.all(2),
                      margin: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeExtraSmall),
                      child: const Icon(Icons.repeat, color: Colors.white,size: 12,),
                    )
                  ]),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: Dimensions.paddingSizeDefault,
                      vertical: Dimensions.paddingSizeExtraSmall
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(Dimensions.radiusSmall),
                    color: Get.isDarkMode?
                    Colors.grey.withValues(alpha:0.2):ColorResources.buttonBackgroundColorMap[bookingDetails.bookingStatus],
                  ),
                  child: Center(
                    child: Text( bookingDetails.bookingStatus!.tr,
                      style: robotoMedium.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: 12,
                          color:Get.isDarkMode?Theme.of(context).primaryColorLight : ColorResources.buttonTextColorMap[bookingDetails.bookingStatus]
                      ),
                    ),
                  ),
                )
              ],
            ),

            const SizedBox(height:Dimensions.paddingSizeExtraSmall),
            BookingItem(
              img: Images.iconCalendar,
              title: '${'booking_date'.tr} : ',
              subTitle: DateConverter.dateMonthYearTime(
                  DateConverter.isoUtcStringToLocalDate(bookingDetails.createdAt!)),
            ),
            if(bookingDetails.serviceSchedule!=null) const SizedBox(height:Dimensions.paddingSizeExtraSmall),

            if(bookingDetails.serviceSchedule!=null) BookingItem(
              img: Images.iconCalendar,
              title: '${'scheduled_date'.tr} : ',
              subTitle: ' ${DateConverter.dateMonthYearTime(DateTime.tryParse(bookingDetails.serviceSchedule!))}',
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Icon(
                  Icons.punch_clock,
                  color: const Color.fromARGB(255, 155, 135, 209),
                  size: 15,
                ),
                const SizedBox(width: 8),
                Text(
                  "Slot : ${bookingDetails!.slot ?? 'N/A'}", // Dynamic Model
                  style: robotoMedium.copyWith(
                    fontSize: 12,
                    color: Colors.black54,
                    decoration: TextDecoration.none,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),


            const SizedBox(height: 8),
            // --- Dynamic Vehicle Details ---
            if (bookingDetails.vehicle != null) ...[
              Row(
                children: [
                  Icon(
                    Icons.directions_car,
                    color: const Color.fromARGB(255, 155, 135, 209),
                    size: 15,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Vehicle Model : ${bookingDetails.vehicle!.model ?? 'N/A'}", // Dynamic Model
                    style: robotoMedium.copyWith(
                      fontSize: 12,
                      color: Colors.black54,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ],
              ),


              const SizedBox(height: 8),



              Row(
                children: [
                  Icon(
                    Icons.palette,
                    color: const Color.fromARGB(255, 155, 135, 209),
                    size: 15,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Vehicle Color : ${bookingDetails.vehicle!.color ?? 'N/A'}", // Dynamic Color
                    style: robotoMedium.copyWith(
                      fontSize: 12,
                      color: Colors.black54,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.confirmation_number,
                    color: const Color.fromARGB(255, 155, 135, 209),
                    size: 15,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Vehicle Number : ${bookingDetails.vehicle!.vehicleNo ?? 'N/A'}", // Dynamic Vehicle Number
                    style: robotoMedium.copyWith(
                      fontSize: 12,
                      color: Colors.black54,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.car_repair,
                    color: const Color.fromARGB(255, 155, 135, 209),
                    size: 15,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Vehicle Type : ${bookingDetails.vehicle!.type ?? 'N/A'}", // Dynamic Vehicle Type
                    style: robotoMedium.copyWith(
                      fontSize: 12,
                      color: Colors.black54,
                      decoration: TextDecoration.none,
                    ),
                  ),


                ],
              ),

              Row(
                children: [
                  const Icon(
                    Icons.car_repair,
                    color: Color.fromARGB(255, 155, 135, 209),
                    size: 15,
                  ),
                  const SizedBox(width: 8),
                  if (expiryDate != null && expiryDate.isNotEmpty)
                    Text(
                      "${'expiry date'.tr}: $expiryDate",
                      style: robotoMedium.copyWith(
                        fontSize: 12,
                        color: Colors.black54,
                        decoration: TextDecoration.none,
                      ),
                    ),
                ],
              ),


              const SizedBox(height: 8),
              if (bookingDetails.vehicle!.contactNo != null &&
                  bookingDetails.vehicle!.contactNo!.isNotEmpty) ...[
                Row(
                  children: [
                    Icon(
                      Icons.phone,
                      color: const Color.fromARGB(255, 155, 135, 209),
                      size: 15,
                    ),
                    const SizedBox(width: 8),
                    /*GestureDetector(

                      onTap: () async {
                        final number = bookingDetails.vehicle!.contactNo!;
                        final uri = Uri(scheme: 'tel', path: number);
                        if (await canLaunchUrl(uri)) {
                          await launchUrl(uri);
                        }
                      },
                      child: Text(
                        "Contact No : ${bookingDetails.vehicle!.contactNo}",
                        style: robotoMedium.copyWith(
                          fontSize: 12,
                          color: Colors.black54,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),*/




// Now in the widget
      RichText(
      text: TextSpan(
      style: robotoMedium.copyWith(
      fontSize: 12,
      color: Colors.black54,
      ),
      children: [
      TextSpan(text: "${'contact_number'.tr} : "),
      TextSpan(
      text: contactNo.isNotEmpty ? contactNo : 'contact_number_not_found'.tr,
      style: robotoMedium.copyWith(
      fontSize: 12,
      color: contactNo.isNotEmpty ? Colors.blue : Colors.black,
      decoration: contactNo.isNotEmpty ? TextDecoration.underline : TextDecoration.none,
      ),
      recognizer: contactNo.isNotEmpty
      ? (TapGestureRecognizer()
      ..onTap = () async {
      final uri = Uri(scheme: 'tel', path: contactNo);
      if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
      }
      })
          : null,
      ),
      ],
      ),
      )

                  ],
                ),
                const SizedBox(height: 8),
              ],


              if (bookingDetails.subcategoryId != '01c87dde-f46a-4b9c-b852-2de93d804ac7' && bookingDetails.vehicle!.additionalDetails != null &&
                  bookingDetails.vehicle!.additionalDetails!.isNotEmpty) ...[
                Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: const Color.fromARGB(255, 155, 135, 209),
                      size: 15,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        "Additional Details : ${bookingDetails.vehicle!.additionalDetails}",
                        style: robotoMedium.copyWith(
                          fontSize: 12,
                          color: Colors.black54,
                          decoration: TextDecoration.none,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),






                        // onPressed: (widget.pageState == "payment" ||
                        //     checkoutController.currentPageState == PageState.payment) &&
                        //     checkoutController.othersPaymentList.isEmpty &&
                        //     checkoutController.digitalPaymentList.isEmpty
                        //     ? null
                        //     : () {
                        //   if (errorText != null &&
                        //       scheduleController.selectedScheduleType !=
                        //           ScheduleType.asap) {
                        //     customSnackBar(errorText.tr);
                        //   } else if (checkoutController.acceptTerms ||
                        //       cartController.cartList.isEmpty) {
                        //     AddressModel? addressModel =
                        //     CheckoutHelper.selectedAddressModel(
                        //       selectedAddress:
                        //       Get.find<LocationController>().selectedAddress,
                        //       pickedAddress: Get.find<LocationController>().getUserAddress(),
                        //       selectedLocationType:
                        //       Get.find<LocationController>().selectedServiceLocationType,
                        //     );
                        //
                        //     if (cartController.cartList.isEmpty) {
                        //       Get.offAllNamed(RouteHelper.getMainRoute('home'));
                        //     } else if (cartController.cartList.isNotEmpty &&
                        //         cartController.cartList.first.provider != null &&
                        //         (cartController.cartList[0].provider?.serviceAvailability == 0 ||
                        //             cartController.cartList[0].provider?.isActive == 0)) {
                        //       Future.delayed(const Duration(milliseconds: 50)).then((value) {
                        //         Future.delayed(const Duration(milliseconds: 500)).then((value) {
                        //           showModalBottomSheet(
                        //             useRootNavigator: true,
                        //             isScrollControlled: true,
                        //             backgroundColor: Colors.transparent,
                        //             context: Get.context!,
                        //             builder: (context) => AvailableProviderWidget(
                        //               subcategoryId:
                        //               Get.find<CartController>().cartList.first.subCategoryId,
                        //               showUnavailableError: true,
                        //             ),
                        //           );
                        //         });
                        //
                        //         customSnackBar(
                        //           "your_selected_provider_is_unavailable_right_now".tr,
                        //           duration: 3,
                        //           type: ToasterMessageType.info,
                        //         );
                        //       });
                        //     } else if (checkoutController.currentPageState == PageState.orderDetails &&
                        //         PageState.orderDetails.name == widget.pageState) {
                        //       // Validation checks for schedule and address etc.
                        //       if (schedule == null &&
                        //           scheduleController.selectedScheduleType != ScheduleType.asap &&
                        //           scheduleController.selectedServiceType == ServiceType.regular) {
                        //         customSnackBar("select_your_preferable_booking_time".tr,
                        //             type: ToasterMessageType.info);
                        //       } else if (scheduleController.selectedScheduleType == ScheduleType.schedule &&
                        //           configModel.content?.scheduleBookingTimeRestriction == 1 &&
                        //           scheduleController.checkValidityOfTimeRestriction(
                        //               Get.find<SplashController>()
                        //                   .configModel
                        //                   .content!
                        //                   .advanceBooking!) !=
                        //               null &&
                        //           scheduleController.selectedServiceType == ServiceType.regular) {
                        //         customSnackBar(scheduleController
                        //             .checkValidityOfTimeRestriction(Get.find<SplashController>()
                        //             .configModel
                        //             .content!
                        //             .advanceBooking!));
                        //       } else if (scheduleController.selectedServiceType == ServiceType.repeat &&
                        //           scheduleController.selectedRepeatBookingType ==
                        //               RepeatBookingType.daily &&
                        //           scheduleController.pickedDailyRepeatBookingDateRange == null) {
                        //         customSnackBar("daily_select_time_and_date_hint".tr,
                        //             type: ToasterMessageType.info);
                        //       } else if (scheduleController.selectedServiceType == ServiceType.repeat &&
                        //           scheduleController.selectedRepeatBookingType ==
                        //               RepeatBookingType.daily &&
                        //           scheduleController.pickedDailyRepeatTime == null) {
                        //         customSnackBar("select_time_hint".tr,
                        //             type: ToasterMessageType.info);
                        //       } else if (scheduleController.selectedServiceType == ServiceType.repeat &&
                        //           scheduleController.selectedRepeatBookingType ==
                        //               RepeatBookingType.weekly &&
                        //           scheduleController.getWeeklyPickedDays().isEmpty) {
                        //         customSnackBar("weekly_select_time_and_date_hint".tr,
                        //             type: ToasterMessageType.info);
                        //       } else if (scheduleController.selectedServiceType == ServiceType.repeat &&
                        //           scheduleController.selectedRepeatBookingType ==
                        //               RepeatBookingType.weekly &&
                        //           scheduleController.pickedWeeklyRepeatTime == null) {
                        //         customSnackBar("select_time_hint".tr,
                        //             type: ToasterMessageType.info);
                        //       } else if (scheduleController.selectedServiceType == ServiceType.repeat &&
                        //           scheduleController.selectedRepeatBookingType ==
                        //               RepeatBookingType.custom &&
                        //           scheduleController.pickedCustomRepeatBookingDateTimeList.isEmpty) {
                        //         customSnackBar("custom_select_time_and_date_hint".tr,
                        //             type: ToasterMessageType.info);
                        //       } else if (addressModel == null) {
                        //         customSnackBar("add_address_first".tr,
                        //             type: ToasterMessageType.info);
                        //       } else if ((addressModel.contactPersonName == "null" ||
                        //           addressModel.contactPersonName == null ||
                        //           addressModel.contactPersonName!.isEmpty) ||
                        //           (addressModel.contactPersonNumber == "null" ||
                        //               addressModel.contactPersonNumber == null ||
                        //               addressModel.contactPersonNumber!.isEmpty)) {
                        //         customSnackBar(
                        //             "please_input_contact_person_name_and_phone_number".tr,
                        //             type: ToasterMessageType.info);
                        //       } else if (checkoutController.isCheckedCreateAccount &&
                        //           checkoutController.passwordController.text.isEmpty) {
                        //         customSnackBar("please_input_new_account_password".tr,
                        //             type: ToasterMessageType.info);
                        //       } else if (checkoutController.isCheckedCreateAccount &&
                        //           checkoutController.confirmPasswordController.text.isEmpty) {
                        //         customSnackBar("please_input_confirm_password".tr,
                        //             type: ToasterMessageType.info);
                        //       } else if (checkoutController.isCheckedCreateAccount &&
                        //           checkoutController.confirmPasswordController.text !=
                        //               checkoutController.passwordController.text) {
                        //         customSnackBar("confirm_password_does_not_matched".tr,
                        //             type: ToasterMessageType.info);
                        //       } else {
                        //         if (checkoutController.isCheckedCreateAccount &&
                        //             !isLoggedIn &&
                        //             createGuestAccount) {
                        //           checkoutController
                        //               .checkExistingUser(
                        //               phone: "${addressModel.contactPersonNumber}")
                        //               .then((value) {
                        //             if (!value) {
                        //               customSnackBar('phone_already_taken'.tr,
                        //                   type: ToasterMessageType.info);
                        //             } else {
                        //               checkoutController.updateState(PageState.payment);
                        //             }
                        //           });
                        //         } else {
                        //           checkoutController.updateState(PageState.payment);
                        //         }
                        //       }
                        //     } else if (checkoutController.currentPageState == PageState.payment ||
                        //         PageState.payment.name == widget.pageState) {
                        //       if (scheduleController.selectedServiceType == ServiceType.repeat) {
                        //         checkoutController.placeBookingRequest(
                        //           paymentMethod: "cash_after_service",
                        //           schedule: schedule!,
                        //           isPartial: 0,
                        //           address: addressModel!,
                        //           slot: scheduleController.getSlot(),
                        //         );
                        //       } else if (cartController.walletPaymentStatus &&
                        //           isPartialPayment &&
                        //           checkoutController.selectedPaymentMethod ==
                        //               PaymentMethodName.walletMoney) {
                        //         customSnackBar(
                        //             "select_another_payment_method_to_pay_remaining_bill".tr,
                        //             type: ToasterMessageType.info);
                        //       } else if (checkoutController.selectedPaymentMethod ==
                        //           PaymentMethodName.none) {
                        //         customSnackBar("select_payment_method".tr,
                        //             type: ToasterMessageType.info);
                        //       } else if (checkoutController.selectedPaymentMethod ==
                        //           PaymentMethodName.cos) {
                        //         checkoutController.placeBookingRequest(
                        //             paymentMethod: "cash_after_service",
                        //             schedule: schedule!,
                        //             isPartial: isPartialPayment && cartController.walletPaymentStatus ? 1 : 0,
                        //             address: addressModel!,
                        //             slot: scheduleController.getSlot()
                        //         );
                        //       } else if (checkoutController.selectedPaymentMethod ==
                        //           PaymentMethodName.walletMoney) {
                        //         checkoutController.placeBookingRequest(
                        //             paymentMethod: "wallet_payment",
                        //             schedule: schedule!,
                        //             isPartial: isPartialPayment && cartController.walletPaymentStatus ? 1 : 0,
                        //             address: addressModel!,
                        //             slot: scheduleController.getSlot());
                        //
                        //       } else if (checkoutController.selectedPaymentMethod ==
                        //           PaymentMethodName.offline) {
                        //         double bookingAmount = isPartialPayment
                        //             ? (totalAmount - cartController.walletBalance)
                        //             : totalAmount;
                        //         if (checkoutController.selectedOfflineMethod != null) {
                        //           int selectedOfflinePaymentIndex = checkoutController
                        //               .offlinePaymentModelList
                        //               .indexOf(checkoutController.selectedOfflineMethod!);
                        //           checkoutController.placeBookingRequest(
                        //               paymentMethod: "offline_payment",
                        //               schedule: schedule!,
                        //               isPartial:
                        //               isPartialPayment && cartController.walletPaymentStatus ? 1 : 0,
                        //               address: addressModel!,
                        //               offlinePaymentId: checkoutController.selectedOfflineMethod?.id,
                        //               selectedOfflinePaymentIndex:
                        //               selectedOfflinePaymentIndex != -1 ? selectedOfflinePaymentIndex : 0,
                        //               bookingAmount: bookingAmount,
                        //               slot: scheduleController.getSlot()
                        //           );
                        //         } else {
                        //           customSnackBar("provide_offline_payment_info".tr,
                        //               type: ToasterMessageType.info);
                        //         }
                        //       } else if (checkoutController.selectedPaymentMethod ==
                        //           PaymentMethodName.digitalPayment) {
                        //         if (checkoutController.selectedDigitalPaymentMethod !=
                        //             null &&
                        //             checkoutController.selectedDigitalPaymentMethod?.gateway !=
                        //                 "offline") {
                        //           _makeDigitalPayment(addressModel,
                        //               checkoutController.selectedDigitalPaymentMethod, isPartialPayment, checkoutController);
                        //         } else {
                        //           customSnackBar("select_any_payment_method".tr,
                        //               type: ToasterMessageType.info);
                        //         }
                        //       }
                        //     } else {
                        //       if (kDebugMode) {
                        //         print("In Here");
                        //       }
                        //     }
                        //   } else {
                        //     if (schedule == null &&
                        //         scheduleController.selectedScheduleType != ScheduleType.asap &&
                        //         scheduleController.selectedServiceType == ServiceType.regular) {
                        //       customSnackBar("select_your_preferable_booking_time".tr,
                        //           type: ToasterMessageType.info);
                        //     } else {
                        //       customSnackBar('please_agree_with_terms_conditions'.tr,
                        //           type: ToasterMessageType.info);
                        //     }
                        //   }
                        // },



                  ],
                ),
                const SizedBox(height: 8),
              ],
            ],

            // const SizedBox(height:Dimensions.paddingSizeExtraSmall),
            // BookingItem(
            //   img: Images.iconLocation,
            //   title: '${'service_address'.tr} : ${bookingDetails.serviceAddress?.address ?? bookingDetails.subBooking?.serviceAddress?.address ?? 'address_not_found'.tr}',
            //   subTitle: '',
            // ),

          ],
        ),
      );
    });
  }
}

