// import 'package:demandium_provider/feature/booking_details/widget/timeline/connectors.dart';
// import 'package:demandium_provider/feature/booking_details/widget/timeline/indicator_theme.dart';
// import 'package:demandium_provider/feature/booking_details/widget/timeline/indicators.dart';
// import 'package:demandium_provider/feature/booking_details/widget/timeline/timeline_theme.dart';
// import 'package:demandium_provider/feature/booking_details/widget/timeline/timeline_tile_builder.dart';
// import 'package:demandium_provider/feature/booking_details/widget/timeline/timelines.dart';
// import 'package:get/get.dart';
// import 'package:demandium_provider/utils/core_export.dart';
//
//
// class BookingStatus extends StatefulWidget {
//   final String? bookingId;
//   final bool isSubBooking;
//   const BookingStatus({super.key,  this.bookingId, required this.isSubBooking});
//
//   @override
//   State<BookingStatus> createState() => _BookingStatusState();
// }
//
// class _BookingStatusState extends State<BookingStatus> {
//
//   @override
//   void initState() {
//     super.initState();
//     Get.find<BookingDetailsController>().updateServicePageCurrentState(BookingDetailsTabControllerState.status, shouldUpdate: false);
//   }
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<BookingDetailsController>(builder: (bookingDetailsController){
//
//       final bookingDetailsContent = widget.isSubBooking ? bookingDetailsController.subBookingDetails : bookingDetailsController.bookingDetails;
//
//       if(bookingDetailsContent == null && bookingDetailsContent?.content == null){
//         return const Center(child: BookingDetailsShimmer());
//       } else if( bookingDetailsController.bookingDetails != null && bookingDetailsController.bookingDetails!.content ==null){
//         return SizedBox(height: Get.height * 0.7, child: BookingEmptyScreen (bookingId: widget.bookingId,));
//
//       }else{
//         final bookingDetails = widget.isSubBooking ? bookingDetailsController.subBookingDetails!.content! : bookingDetailsController.bookingDetails!.content!;
//         return Padding(
//           padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
//           child: Column(children: [
//
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text('${'booking_date'.tr} : ',
//                     style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault)
//                 ),
//                 Text(DateConverter.dateMonthYearTime(DateConverter
//                     .isoUtcStringToLocalDate(bookingDetails.createdAt!)),
//                   style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault),
//                   textDirection: TextDirection.ltr,
//                 ),
//               ],
//             ),
//
//             const SizedBox(height: Dimensions.paddingSizeDefault,),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Text('${'scheduled_date'.tr} : ',
//                     style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault)
//                 ),
//
//                 if(bookingDetails.serviceSchedule !=null) Text(DateConverter.dateMonthYearTime(DateTime
//                     .tryParse(bookingDetails.serviceSchedule!)),
//                   style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault),
//                   textDirection: TextDirection.ltr,
//                 )
//               ],
//             ),
//
//             const SizedBox(height: Dimensions.paddingSizeDefault,),
//             RichText(
//               text:TextSpan(text: '${'payment_status'.tr}:   ',
//                   style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault,
//                       color: Theme.of(context).textTheme.bodyLarge!.color),
//                   children: [
//                     TextSpan(text:bookingDetails.isPaid==1? 'paid'.tr: 'unpaid'.tr,
//                       style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault,
//                           color: bookingDetails.isPaid == 0 ?
//                           Theme.of(context).colorScheme.error: Colors.green,
//                           decoration: TextDecoration.none),),
//                   ]),
//             ),
//
//             const SizedBox(height: Dimensions.paddingSizeDefault,),
//             RichText(text:  TextSpan(text: '${'Booking_Status'.tr}:   ',
//                 style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault,
//                   color:Theme.of(context).textTheme.bodyLarge!.color,),
//                 children: [
//                   TextSpan(text: bookingDetails.bookingStatus!.tr,
//                       style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeDefault,
//                           color: ColorResources.buttonTextColorMap[bookingDetails.bookingStatus],
//                           decoration: TextDecoration.none)
//                   ),
//                 ]),
//             ),
//
//             const SizedBox(height: Dimensions.paddingSizeDefault,),
//
//             Timeline1(
//               bookingDetails: bookingDetails,
//               statusHistories: bookingDetails.statusHistories,
//               scheduleHistories: bookingDetails.scheduleHistories,
//               increment: bookingDetails.scheduleHistories!.length > 1  && bookingDetails.statusHistories!.isNotEmpty ? 2 : 1,
//             ),
//
//             const SizedBox(height: Dimensions.paddingSizeExtraLarge,),
//           ],
//           ),
//         );
//       }
//     });
//   }
// }
//
// class Timeline1 extends StatelessWidget {
//   final BookingDetailsContent? bookingDetails;
//  final List<StatusHistories>? statusHistories;
//  final List<ScheduleHistories>? scheduleHistories;
//  final int increment;
//  const Timeline1({super.key, required this.statusHistories, this.scheduleHistories, required this.increment, this.bookingDetails});
//
//   @override
//   Widget build(BuildContext context) {
//
//     return Timeline.tileBuilder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       theme: TimelineThemeData(
//       nodePosition: 0,
//       indicatorTheme: const IndicatorThemeData(position: 0, size: 30.0)),
//       padding: EdgeInsets.symmetric(vertical: 20.0,horizontal: Get.find<LocalizationController>().isLtr?0:10),
//       builder: TimelineTileBuilder.connected(connectionDirection: ConnectionDirection.before,
//
//         itemCount: statusHistories!.length+increment,
//
//         contentsBuilder: (_, index) {
//
//         return Padding(padding:  const EdgeInsets.only(left: 20.0,bottom: 20.0,top: 7,right: 10), child:
//           index==0?
//           Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text("${'booking_placed_by'.tr} ${scheduleHistories![index].user!=null?scheduleHistories![index].user!.firstName:"customer".tr} "
//                   "${scheduleHistories![index].user!=null?scheduleHistories![index].user!.lastName:""}",
//                 style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault)
//               ),
//               const SizedBox(height: Dimensions.paddingSizeSmall),
//
//               Text(DateConverter.dateMonthYearTime(DateConverter.isoUtcStringToLocalDate(scheduleHistories![index].createdAt!)),
//                 style: robotoRegular.copyWith(
//                   fontSize: Dimensions.fontSizeSmall,
//                   color: Theme.of(context).secondaryHeaderColor,
//                 ),
//                 textDirection: TextDirection.ltr,
//               ),
//               const SizedBox(height: Dimensions.paddingSizeExtraSmall),
//             ],
//           )
//
//
//           :index==1 && statusHistories!.isNotEmpty ?
//           Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text("${'booking'.tr} ${statusHistories![index-1].bookingStatus.toString().tr.toLowerCase()} ${'by'.tr} "
//                     "${statusHistories![index-1].user?.userType.toString().tr} ",
//                    style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault,),
//               ),
//
//
//               const SizedBox(height: Dimensions.paddingSizeSmall),
//               statusHistories![index-1].user?.userType != 'provider-admin'?
//               Text("${statusHistories![index-1].user?.firstName ?? ""} ${statusHistories![index-1].user?.lastName ?? ""}",
//                 style: robotoRegular.copyWith(
//                   fontSize: Dimensions.fontSizeSmall,
//                   color: Theme.of(context).secondaryHeaderColor,
//                 ),
//               ): Text(Get.find<UserProfileController>().providerModel?.content?.providerInfo?.companyName??"",
//                 style: robotoRegular.copyWith(
//                   fontSize: Dimensions.fontSizeSmall,
//                   color: Theme.of(context).secondaryHeaderColor,
//                 ),
//               ),
//
//
//               const SizedBox(height: Dimensions.paddingSizeSmall,),
//
//               Text(DateConverter.dateMonthYearTime(DateConverter.isoUtcStringToLocalDate(statusHistories![index-1].updatedAt!)),
//                    style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall,color: Theme.of(context).secondaryHeaderColor),
//                 textDirection: TextDirection.ltr,
//               ),
//               const SizedBox(height: Dimensions.paddingSizeDefault,),
//             ],
//           )
//
//           :index==2 && scheduleHistories!.length>1?
//           Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               SizedBox(
//                 height: (scheduleHistories!.length-1)*80,
//
//                 child: ListView.builder(itemBuilder: (_,index){
//                   return  Column(
//                     mainAxisSize: MainAxisSize.min,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text("${'booking_schedule_changed_by'.tr} ${scheduleHistories![index+1].user!.userType.toString().tr}",
//                             style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault,),
//                       ),
//                       const SizedBox(height: Dimensions.paddingSizeSmall,),
//
//                       if(scheduleHistories![index+1].user!.userType!='provider-admin')
//                         Text("${scheduleHistories![index+1].user?.firstName.toString()} ${scheduleHistories![index+1].user?.lastName.toString()}",
//                           style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall,
//                               color: Theme.of(context).secondaryHeaderColor),
//                           textDirection: TextDirection.ltr,
//                         ),
//                       if(scheduleHistories![index+1].user!.userType=='provider-admin')
//                         Text("${bookingDetails?.provider?.companyName??""} ",
//                           style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall,
//                               color: Theme.of(context).secondaryHeaderColor),
//                           textDirection: TextDirection.ltr,
//                         ),
//                       const SizedBox(height: Dimensions.paddingSizeSmall,),
//                       Text(DateConverter.dateMonthYearTime(DateTime.tryParse(scheduleHistories![index+1].schedule!)),
//                             style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall,
//                                 color: Theme.of(context).secondaryHeaderColor),
//                         textDirection: TextDirection.ltr,
//                       ),
//                       const SizedBox(height: Dimensions.paddingSizeExtraSmall,),
//
//                     ],
//                   );},
//                   shrinkWrap:true,
//                   physics: const NeverScrollableScrollPhysics(),
//                   itemCount: scheduleHistories!.length-1,
//                 ),
//               ),
//             ],
//           )
//             :Column(
//               mainAxisSize: MainAxisSize.min,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text("${'booking'.tr} ${statusHistories![index-increment].bookingStatus.toString().tr.toLowerCase()} ${'by'.tr} "
//                     "${statusHistories![index-increment].user?.userType.toString().tr} ",
//                   style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault)
//                 ),
//
//                 const SizedBox(height: Dimensions.paddingSizeSmall),
//                 statusHistories![index-increment].user?.userType != 'provider-admin'?
//                 Text("${statusHistories![index-increment].user?.firstName} ${statusHistories![index-increment].user?.lastName ?? ""}",
//                   style: robotoRegular.copyWith(
//                     fontSize: Dimensions.fontSizeSmall,
//                     color: Theme.of(context).secondaryHeaderColor,
//                   ),
//                 ):Text(Get.find<UserProfileController>().providerModel?.content?.providerInfo?.companyName??"",
//                   style: robotoRegular.copyWith(
//                   fontSize: Dimensions.fontSizeSmall,
//                   color: Theme.of(context).secondaryHeaderColor,
//                   )
//                 ),
//
//                 const SizedBox(height: Dimensions.paddingSizeSmall),
//
//                 Text(DateConverter.dateMonthYearTime(DateConverter
//                     .isoUtcStringToLocalDate(statusHistories![index-increment].updatedAt!)),
//                   style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeSmall,color: Theme.of(context).secondaryHeaderColor),
//                   textDirection: TextDirection.ltr,
//                 ),
//                 const SizedBox(height: Dimensions.paddingSizeDefault,),
//               ],
//           ),
//         );},
//
//         connectorBuilder: (_, index, __) => SolidLineConnector(color: Theme.of(context).primaryColor),
//
//         indicatorBuilder: (_, index) {
//           return DotIndicator(
//             color: Theme.of(context).primaryColor,
//             child: Center(child : Icon(Icons.check,color:light.cardColor)),
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:demandium_provider/feature/booking_details/widget/timeline/connectors.dart';
import 'package:demandium_provider/feature/booking_details/widget/timeline/indicator_theme.dart';
import 'package:demandium_provider/feature/booking_details/widget/timeline/indicators.dart';
import 'package:demandium_provider/feature/booking_details/widget/timeline/timeline_theme.dart';
import 'package:demandium_provider/feature/booking_details/widget/timeline/timeline_tile_builder.dart';
import 'package:demandium_provider/feature/booking_details/widget/timeline/timelines.dart';
import 'package:demandium_provider/utils/core_export.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';

class BookingStatus extends StatefulWidget {
   final String? bookingId;
   final bool isSubBooking;
   const BookingStatus({super.key, this.bookingId, required this.isSubBooking});

   @override
   State<BookingStatus> createState() => _BookingStatusState();
}

class _BookingStatusState extends State<BookingStatus> {
   late BookingDetailsController controller;
   Map<DateTime, List<CalendarEvents>> _events = {};
   DateTime _focusedDay = DateTime.now();
   DateTime? _selectedDay;
   List<CalendarEvents> _selectedEvents = [];
   bool _loading = true;
   List<File> _selectedImages = [];
   bool _isUploading = false;
   List<Map<String, dynamic>> _occurrences = [];
   bool _isLoadingOccurrences = true;

   @override
   void initState() {
      super.initState();
      controller = Get.find<BookingDetailsController>();
      Get.find<BookingDetailsController>().updateServicePageCurrentState(BookingDetailsTabControllerState.status, shouldUpdate: false);
      _fetchCalendarEvents();
      _fetchBookingOccurrences();
      _getEventsForDay(_focusedDay);
   }

   @override
   void dispose() {
      super.dispose();
   }

   Color _parseColor(String? hexColor, {String? status}) {
      if (status == "cancelled" || status == "pending") {
         return Colors.red;
      }
      try {
         hexColor = (hexColor ?? '').replaceAll("#", "");
         if (hexColor.length == 6) {
            hexColor = "FF$hexColor";
         }
         return Color(int.parse(hexColor, radix: 16));
      } catch (e) {
         return Colors.green;
      }
   }

   Future<void> _fetchCalendarEvents() async {
      setState(() => _loading = true);
      final url = "${AppConstants.baseUrl}${AppConstants.bankDetailsUrl}${widget.bookingId}";
      try {
         final response = await http.get(
            Uri.parse(url),
            headers: {
               'Accept': 'application/json',
               'X-localization': 'en',
               if (Get.find<ApiClient>().token != null)
                  'Authorization': 'Bearer ${Get.find<ApiClient>().token}',
            },
         );
         if (response.statusCode == 200 || response.statusCode == 201) {
            final jsonResponse = json.decode(response.body);
            final bookingDetailsModel = BookingDetailsModel.fromJson(jsonResponse);
            final calendarEvents = bookingDetailsModel.content?.calendarEvents ?? [];
            setState(() {
               _events.clear();
               for (var event in calendarEvents) {
                  if (event.date != null) {
                     final eventDate = DateTime.parse(event.date!).toLocal();
                     final key = DateTime(eventDate.year, eventDate.month, eventDate.day);
                     if (_events[key] == null) {
                        _events[key] = [event];
                     } else {
                        _events[key]!.add(event);
                     }
                  }
               }
               _loading = false;
            });
         } else {
            setState(() => _loading = false);
         }
      } catch (e) {
         setState(() => _loading = false);
      }
   }

   Future<void> _fetchBookingOccurrences() async {
      setState(() {
         _isLoadingOccurrences = true;
      });
      try {
         final url = "${AppConstants.baseUrl}${AppConstants.bookingDetailsUrl}${widget.bookingId}";
         final response = await http.get(
            Uri.parse(url),
            headers: {
               'Accept': 'application/json',
               'X-localization': 'en',
               if (Get.find<ApiClient>().token != null)
                  'Authorization': 'Bearer ${Get.find<ApiClient>().token}',
            },
         );
         if (response.headers['content-type']?.contains('application/json') ?? false) {
            final jsonResponse = json.decode(response.body);
            final List<dynamic> occurrences = jsonResponse['data'] ?? [];
            setState(() {
               _occurrences = occurrences.map((e) => e as Map<String, dynamic>).toList();
               _isLoadingOccurrences = false;
            });
         } else {
            throw Exception('Server returned non-JSON response. Status: ${response.statusCode}');
         }
      } catch (e) {
         setState(() {
            _isLoadingOccurrences = false;
         });
      }
   }

   List<CalendarEvents> _getEventsForDay(DateTime day) {
      final key = DateTime(day.year, day.month, day.day);
      return _events[key] ?? [];
   }

   Future<void> _submitBookingOccurrence(
       DateTime date, String status, String note, String label, List<File> images) async {
      setState(() {
         _isUploading = true;
      });

      try {
         final bookingDetailsController = Get.find<BookingDetailsController>();
         final bookingDetails = widget.isSubBooking
             ? bookingDetailsController.subBookingDetails?.content
             : bookingDetailsController.bookingDetails?.content;
         final bookingId = bookingDetails?.id ?? widget.bookingId ?? '0';

         final url = "${AppConstants.baseUrl}/serviceman/booking/booking-occurrences";
         var request = http.MultipartRequest('POST', Uri.parse(url));

         String? authToken;
         try {
            authToken = Get.find<ApiClient>().token;
         } catch (e) {}

         request.headers.addAll({
            'Accept': 'application/json',
            'X-localization': 'en',
            if (authToken != null && authToken.isNotEmpty)
               'Authorization': 'Bearer $authToken',
         });

         request.fields['date'] =
         "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
         request.fields['status'] = status;
         request.fields['note'] = note;
         request.fields['label'] = label;
         request.fields['booking_id'] = bookingId;

         for (var image in images) {
            var stream = http.ByteStream(image.openRead());
            var length = await image.length();
            var multipartFile = http.MultipartFile(
               'images[]',
               stream,
               length,
               filename: image.path.split('/').last,
            );
            request.files.add(multipartFile);
         }

         var response = await request.send();
         var responseString = await response.stream.bytesToString();

         if (response.statusCode == 200 || response.statusCode == 201) {
            final jsonResponse = json.decode(responseString);
            final occurrenceData = jsonResponse['data'];

            final eventDate = DateTime.parse(occurrenceData['date']).toLocal();
            final key = DateTime(eventDate.year, eventDate.month, eventDate.day);
            final newEvent = CalendarEvents(
               date: occurrenceData['date'],
               status: occurrenceData['status'],
               label: occurrenceData['label'],
               note: occurrenceData['note'],
               color: occurrenceData['status'] == 'completed'
                   ? '#4CAF50'
                   : occurrenceData['status'] == 'cancelled'
                   ? '#F44336'
                   : '#FFA500',
               images: (occurrenceData['images'] as List?)?.cast<String>() ?? [],
            );
            setState(() {
               _selectedImages.clear();
               _occurrences.add(occurrenceData);
               if (_events[key] == null) {
                  _events[key] = [newEvent];
               } else {
                  _events[key]!.add(newEvent);
               }
            });

            Get.snackbar(
               'Success',
               'Booking occurrence submitted successfully',
               backgroundColor: Colors.green,
               colorText: Colors.white,
            );

            await _fetchCalendarEvents();
            await _fetchBookingOccurrences();
         } else {
            final errorMessage = _parseErrorMessageFromResponse(responseString);
            throw Exception('HTTP ${response.statusCode}: $errorMessage');
         }
      } catch (e) {
         Get.snackbar(
            'Error',
            'Failed to submit booking occurrence: ${e.toString()}',
            backgroundColor: Colors.red,
            colorText: Colors.white,
         );
      } finally {
         setState(() {
            _isUploading = false;
         });
      }
   }

   String _parseErrorMessageFromResponse(String responseBody) {
      try {
         final jsonResponse = json.decode(responseBody);
         return jsonResponse['message'] ?? jsonResponse['error'] ?? 'Unknown error';
      } catch (e) {
         return 'Failed to parse error response';
      }
   }

   void _showBottomSheet(BuildContext context, DateTime selectedDay) {
      final hasOccurrence = _occurrences.any((occ) {
         final occDate = DateTime.parse(occ['date']).toLocal();
         Rnd: return occDate.year == selectedDay.year &&
             occDate.month == selectedDay.month &&
             occDate.day == selectedDay.day &&
             (occ['status'] == 'completed' || occ['status'] == 'cancelled');
      });

      if (hasOccurrence) {
         Get.snackbar(
            'Already Processed',
            'This date already has a booking occurrence',
            backgroundColor: Colors.orange,
            colorText: Colors.white,
         );
         return;
      }

      Get.bottomSheet(
         Container(
            padding: const EdgeInsets.all(Dimensions.paddingSizeLarge),
            decoration: BoxDecoration(
               color: Colors.white,
               borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
               mainAxisSize: MainAxisSize.min,
               children: [
                  Container(
                     height: 5,
                     width: 40,
                     margin: EdgeInsets.only(bottom: Dimensions.paddingSizeSmall),
                     decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(10)),
                  ),
                  Text(
                     'Update Service Status',
                     style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge),
                  ),
                  SizedBox(height: Dimensions.paddingSizeDefault),
                  ListTile(
                     contentPadding: EdgeInsets.zero,
                     leading: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                           color: Colors.blue[100],
                           borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(Icons.camera_alt, color: Colors.blue[800], size: 24),
                     ),
                     title: Text('Complete Your Service', style: robotoMedium.copyWith(color: Colors.blue[800])),
                     subtitle: Text('Take photos to complete the service', style: robotoRegular.copyWith(color: Colors.grey[600])),
                     onTap: () async {
                        Get.back();
                        await _showImagePicker(context, selectedDay);
                     },
                  ),
                  Divider(color: Colors.grey[300], thickness: 1),
                  ListTile(
                     contentPadding: EdgeInsets.zero,
                     leading: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                           color: Colors.red[100],
                           borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(Icons.cancel, color: Colors.red[800], size: 24),
                     ),
                     title: Text('Cancel Your Service', style: robotoMedium.copyWith(color: Colors.red[800])),
                     subtitle: Text('Cancel the service with reason', style: robotoRegular.copyWith(color: Colors.grey[600])),
                     onTap: () {
                        Get.back();
                        _showReasonDialog(context, selectedDay);
                     },
                  ),
               ],
            ),
         ),
      );
   }

   Future<void> _showImagePicker(BuildContext context, DateTime selectedDay) async {
      final picker = ImagePicker();

      await showModalBottomSheet(
         context: context,
         builder: (context) {
            return SafeArea(
               child: Wrap(
                  children: [
                     Padding(
                        padding: EdgeInsets.all(Dimensions.paddingSizeDefault),
                        child: Text(
                           'Add Photos',
                           style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge),
                        ),
                     ),
                     ListTile(
                        leading: Icon(Icons.camera_alt, color: Colors.blue[800]),
                        title: Text('Take Photo'),
                        onTap: () async {
                           Navigator.pop(context);
                           final pickedFile = await picker.pickImage(
                              source: ImageSource.camera,
                              maxWidth: 1200,
                              maxHeight: 1200,
                              imageQuality: 85,
                           );
                           if (pickedFile != null) {
                              setState(() {
                                 _selectedImages.add(File(pickedFile.path));
                              });
                              _showImagePreview(context, selectedDay);
                           }
                        },
                     ),
                     ListTile(
                        leading: Icon(Icons.photo_library, color: Colors.green[800]),
                        title: Text('Choose from Gallery'),
                        onTap: () async {
                           Navigator.pop(context);
                           final pickedFiles = await picker.pickMultiImage(
                              maxWidth: 1200,
                              maxHeight: 1200,
                              imageQuality: 85,
                           );
                           if (pickedFiles.isNotEmpty) {
                              setState(() {
                                 _selectedImages.addAll(pickedFiles.map((xfile) => File(xfile.path)));
                              });
                              _showImagePreview(context, selectedDay);
                           }
                        },
                     ),
                  ],
               ),
            );
         },
      );
   }

   void _showImagePreview(BuildContext context, DateTime selectedDay) {
      Get.dialog(
         Dialog(
            child: Container(
               padding: EdgeInsets.all(Dimensions.paddingSizeDefault),
               child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                     Text('Selected Images', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge)),
                     SizedBox(height: Dimensions.paddingSizeSmall),
                     _selectedImages.isEmpty
                         ? Text('No images selected.')
                         : SizedBox(
                        height: 100,
                        child: ListView.builder(
                           scrollDirection: Axis.horizontal,
                           itemCount: _selectedImages.length,
                           itemBuilder: (context, index) {
                              return Stack(
                                 children: [
                                    Container(
                                       margin: EdgeInsets.symmetric(horizontal: 5),
                                       child: ClipRRect(
                                          borderRadius: BorderRadius.circular(8),
                                          child: Image.file(
                                             _selectedImages[index],
                                             width: 80,
                                             height: 80,
                                             fit: BoxFit.cover,
                                             errorBuilder: (context, error, stackTrace) {
                                                return Container(
                                                   width: 80,
                                                   height: 80,
                                                   color: Colors.grey[300],
                                                   child: Icon(Icons.error),
                                                );
                                             },
                                          ),
                                       ),
                                    ),
                                    Positioned(
                                       right: 0,
                                       top: 0,
                                       child: GestureDetector(
                                          onTap: () {
                                             setState(() {
                                                _selectedImages.removeAt(index);
                                             });
                                             Navigator.pop(context);
                                             if (_selectedImages.isNotEmpty) {
                                                _showImagePreview(context, selectedDay);
                                             }
                                          },
                                          child: CircleAvatar(
                                             radius: 12,
                                             backgroundColor: Colors.red,
                                             child: Icon(Icons.close, size: 16, color: Colors.white),
                                          ),
                                       ),
                                    ),
                                 ],
                              );
                           },
                        ),
                     ),
                     SizedBox(height: Dimensions.paddingSizeDefault),
                     if (_isUploading)
                        Column(
                           children: [
                              CircularProgressIndicator(),
                              SizedBox(height: 8),
                              Text('Uploading...', style: TextStyle(fontSize: 14)),
                           ],
                        )
                     else
                        Row(
                           mainAxisAlignment: MainAxisAlignment.end,
                           children: [
                              TextButton(
                                 onPressed: () {
                                    setState(() {
                                       _selectedImages.clear();
                                    });
                                    Get.back();
                                 },
                                 child: Text('Cancel', style: TextStyle(color: Colors.grey[600])),
                              ),
                              TextButton(
                                 onPressed: () async {
                                    if (_selectedImages.isNotEmpty) {
                                       setState(() {
                                          _isUploading = true;
                                       });
                                       Get.back();
                                       try {
                                          await _submitBookingOccurrence(
                                             selectedDay,
                                             "completed",
                                             "Service completed with images",
                                             "Service Completed",
                                             _selectedImages,
                                          );
                                       } catch (e) {
                                          Get.snackbar(
                                             'Error',
                                             'Failed to upload: ${e.toString()}',
                                             backgroundColor: Colors.red,
                                             colorText: Colors.white,
                                          );
                                       }
                                    } else {
                                       Get.snackbar(
                                          'Error',
                                          'Please select at least one image',
                                          backgroundColor: Colors.orange,
                                          colorText: Colors.white,
                                       );
                                    }
                                 },
                                 child: Text('Submit', style: TextStyle(color: Colors.blue[800])),
                              ),
                           ],
                        ),
                  ],
               ),
            ),
         ),
      );
   }

   void _showReasonDialog(BuildContext context, DateTime selectedDay) {
      int? _selectedReason;
      List<String> reasons = [
         'Car not available at parking slot',
         'Different car available',
         'Sorry, Unable to clean today, Will clean evening or next day',
      ];

      Get.dialog(
         Dialog(
            child: StatefulBuilder(
               builder: (context, setState) {
                  return Container(
                     padding: EdgeInsets.all(Dimensions.paddingSizeDefault),
                     child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                           Text('Select Cancellation Reason', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge)),
                           SizedBox(height: Dimensions.paddingSizeSmall),
                           ...List.generate(reasons.length, (index) {
                              return RadioListTile<int>(
                                 value: index,
                                 groupValue: _selectedReason,
                                 title: Text(reasons[index]),
                                 onChanged: (val) {
                                    setState(() {
                                       _selectedReason = val;
                                    });
                                 },
                              );
                           }),
                           SizedBox(height: Dimensions.paddingSizeDefault),
                           if (_isUploading)
                              Column(
                                 children: [
                                    CircularProgressIndicator(),
                                    SizedBox(height: 8),
                                    Text('Submitting...', style: TextStyle(fontSize: 14)),
                                 ],
                              )
                           else
                              Row(
                                 mainAxisAlignment: MainAxisAlignment.end,
                                 children: [
                                    TextButton(
                                       onPressed: () => Get.back(),
                                       child: Text('Cancel', style: TextStyle(color: Colors.grey[600])),
                                    ),
                                    TextButton(
                                       onPressed: () async {
                                          if (_selectedReason != null) {
                                             setState(() {
                                                _isUploading = true;
                                             });
                                             Get.back();
                                             try {
                                                await _submitBookingOccurrence(
                                                   selectedDay,
                                                   "cancelled",
                                                   reasons[_selectedReason!],
                                                   "Service Not Completed",
                                                   [],
                                                );
                                             } catch (e) {
                                                Get.snackbar(
                                                   'Error',
                                                   'Failed to submit: ${e.toString()}',
                                                   backgroundColor: Colors.red,
                                                   colorText: Colors.white,
                                                );
                                             }
                                          } else {
                                             Get.snackbar(
                                                'Error',
                                                'Please select a cancellation reason',
                                                backgroundColor: Colors.orange,
                                                colorText: Colors.white,
                                             );
                                          }
                                       },
                                       child: Text('Submit', style: TextStyle(color: Colors.blue[800])),
                                    ),
                                 ],
                              ),
                        ],
                     ),
                  );
               },
            ),
         ),
      );
   }

   void _showCalendarEventPopup(BuildContext context, CalendarEvents event) {
      Get.dialog(
         Dialog(
            child: Container(
               padding: EdgeInsets.all(Dimensions.paddingSizeDefault),
               child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Row(
                        children: [
                           Container(
                              width: 12,
                              height: 12,
                              decoration: BoxDecoration(
                                 color: _parseColor(event.color, status: event.status),
                                 shape: BoxShape.circle,
                              ),
                           ),
                           SizedBox(width: 8),
                           Expanded(
                              child: Text(
                                 event.label?.tr ?? 'Event',
                                 style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge),
                              ),
                           ),
                        ],
                     ),
                     SizedBox(height: Dimensions.paddingSizeSmall),
                     Container(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                           color: _parseColor(event.color, status: event.status).withOpacity(0.1),
                           borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                           event.status?.toUpperCase().tr ?? 'UNKNOWN',
                           style: robotoMedium.copyWith(
                              color: _parseColor(event.color, status: event.status),
                              fontSize: Dimensions.fontSizeSmall,
                           ),
                        ),
                     ),
                     if (event.date != null)
                        Padding(
                           padding: const EdgeInsets.only(top: 8.0),
                           child: Text(
                              DateConverter.dateMonthYearTime(DateTime.parse(event.date!).toLocal()),
                              style: robotoRegular,
                           ),
                        ),
                     if (event.note != null && event.note!.isNotEmpty)
                        Padding(
                           padding: const EdgeInsets.only(top: 8.0),
                           child: Text(event.note!, style: robotoRegular.copyWith(color: Colors.grey[600])),
                        ),
                     if (event.images != null && event.images!.isNotEmpty)
                        Padding(
                           padding: const EdgeInsets.only(top: 8.0),
                           child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                 Text('Images:', style: robotoMedium.copyWith(fontSize: Dimensions.fontSizeSmall)),
                                 SizedBox(height: 4),
                                 SizedBox(
                                    height: 100,
                                    child: ListView.builder(
                                       scrollDirection: Axis.horizontal,
                                       itemCount: event.images!.length,
                                       itemBuilder: (context, index) {
                                          return Container(
                                             margin: const EdgeInsets.symmetric(horizontal: 5),
                                             child: ClipRRect(
                                                borderRadius: BorderRadius.circular(8),
                                                child: Image.network(
                                                   event.images![index],
                                                   width: 80,
                                                   height: 80,
                                                   fit: BoxFit.cover,
                                                   errorBuilder: (context, error, stackTrace) {
                                                      return Container(
                                                         width: 80,
                                                         height: 80,
                                                         color: Colors.grey[300],
                                                         child: Icon(Icons.error),
                                                      );
                                                   },
                                                ),
                                             ),
                                          );
                                       },
                                    ),
                                 ),
                              ],
                           ),
                        ),
                     SizedBox(height: Dimensions.paddingSizeDefault),
                     Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                           onPressed: () => Get.back(),
                           child: const Text('Close'),
                        ),
                     ),
                  ],
               ),
            ),
         ),
      );
   }

   @override
   Widget build(BuildContext context) {
      return GetBuilder<BookingDetailsController>(
         builder: (bookingDetailsController) {
            final bookingDetailsContent = widget.isSubBooking
                ? bookingDetailsController.subBookingDetails
                : bookingDetailsController.bookingDetails;
            final bookingDetails = bookingDetailsContent?.content;
            final List<CalendarEvents> calendarEvents = bookingDetails?.calendarEvents ?? [];

            final Map<String, CalendarEvents> calendarEventMap = {
               for (var event in calendarEvents)
                  if (event.date != null) event.date!.split('T').first: event
            };

            if (bookingDetailsContent == null || bookingDetails == null) {
               return const Center(child: BookingDetailsShimmer());
            } else if (bookingDetailsController.bookingDetails != null && bookingDetailsController.bookingDetails!.content == null) {
               return SizedBox(height: Get.height * 0.7, child: BookingEmptyScreen(bookingId: widget.bookingId));
            }

            Widget statusTimelineSection = Padding(
               padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
               child: Column(
                  children: [
                     Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                           Text('${'booking_date'.tr} : ',
                               style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault)),
                           Text(
                              DateConverter.dateMonthYearTime(DateConverter.isoUtcStringToLocalDate(bookingDetails.createdAt!)),
                              style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault),
                              textDirection: TextDirection.ltr,
                           ),
                        ],
                     ),
                     const SizedBox(height: Dimensions.paddingSizeDefault),
                     Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                           Text('${'scheduled_date'.tr} : ',
                               style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault)),
                           if (bookingDetails.serviceSchedule != null)
                              Text(
                                 DateConverter.dateMonthYearTime(DateTime.tryParse(bookingDetails.serviceSchedule!)),
                                 style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault),
                                 textDirection: TextDirection.ltr,
                              ),
                        ],
                     ),
                     const SizedBox(height: Dimensions.paddingSizeDefault),
                     RichText(
                        text: TextSpan(
                           text: '${'payment_status'.tr}:   ',
                           style: robotoMedium.copyWith(
                               fontSize: Dimensions.fontSizeDefault, color: Theme.of(context).textTheme.bodyLarge!.color),
                           children: [
                              TextSpan(
                                 text: bookingDetails.isPaid == 1 ? 'paid'.tr : 'unpaid'.tr,
                                 style: robotoMedium.copyWith(
                                     fontSize: Dimensions.fontSizeDefault,
                                     color: bookingDetails.isPaid == 0 ? Theme.of(context).colorScheme.error : Colors.green,
                                     decoration: TextDecoration.none),
                              ),
                           ],
                        ),
                     ),
                     const SizedBox(height: Dimensions.paddingSizeDefault),
                     RichText(
                        text: TextSpan(
                           text: '${'Booking_Status'.tr}:   ',
                           style: robotoMedium.copyWith(
                               fontSize: Dimensions.fontSizeDefault, color: Theme.of(context).textTheme.bodyLarge!.color),
                           children: [
                              TextSpan(
                                 text: bookingDetails.bookingStatus!.tr,
                                 style: robotoMedium.copyWith(
                                     fontSize: Dimensions.fontSizeDefault,
                                     color: ColorResources.buttonTextColorMap[bookingDetails.bookingStatus],
                                     decoration: TextDecoration.none),
                              ),
                           ],
                        ),
                     ),
                     const SizedBox(height:10),
                     Timeline1(
                        bookingDetails: bookingDetails,
                        statusHistories: bookingDetails.statusHistories,
                        scheduleHistories: bookingDetails.scheduleHistories,
                        increment: bookingDetails.scheduleHistories!.length > 1 && bookingDetails.statusHistories!.isNotEmpty ? 2 : 1,
                     ),
                     // const SizedBox(height: Dimensions.paddingSizeExtraLarge),
                  ],
               ),
            );

            return Scaffold(
               appBar: AppBar(
                  title: Text("Booking Status".tr),
               ),
               body: SingleChildScrollView(
                  child: Column(
                     children: [
                        statusTimelineSection,
                        if (_loading || _isLoadingOccurrences)
                           Center(child: CircularProgressIndicator())
                        else if (calendarEvents.isEmpty)
                           Center(child: Text('Calendar data is not available.'.tr))
                        else
                           Padding(
                              // padding: const EdgeInsets.symmetric(horizontal:20,vertical: 20),
                              padding: const EdgeInsets.only(left:30,bottom:60,right: 30,),

                              child: SizedBox(
                                 height: 360,
                                 child: Column(
                                    children: [
                                       // SizedBox(height: 5), // Reduced space above calendar
                                       Expanded(
                                          child: TableCalendar<CalendarEvents>(
                                             firstDay: DateTime.utc(2020, 1, 1),
                                             lastDay: DateTime.utc(2100, 12, 31),
                                             focusedDay: _focusedDay,
                                             calendarFormat: CalendarFormat.month,
                                             startingDayOfWeek: StartingDayOfWeek.monday,
                                             calendarStyle: CalendarStyle(
                                                todayDecoration: BoxDecoration(
                                                   color: Colors.blue[200],
                                                   shape: BoxShape.circle,
                                                ),
                                                selectedDecoration: BoxDecoration(
                                                   color: Colors.purple[200],
                                                   shape: BoxShape.circle,
                                                ),
                                                defaultDecoration: BoxDecoration(
                                                   color: Colors.transparent,
                                                   shape: BoxShape.circle,
                                                ),
                                                disabledTextStyle: TextStyle(color: Colors.grey),
                                                markerDecoration: BoxDecoration(color: Colors.transparent),
                                                cellMargin: EdgeInsets.all(4.0), // Reduced cell margin
                                                outsideTextStyle: TextStyle(color: Colors.grey[400]),
                                                weekendTextStyle: TextStyle(color: Colors.black),
                                             ),
                                             daysOfWeekStyle: DaysOfWeekStyle(
                                                weekdayStyle: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault),
                                                weekendStyle: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault),
                                             ),
                                             headerStyle: HeaderStyle(
                                                formatButtonVisible: false,
                                                titleCentered: true,
                                                titleTextStyle: robotoMedium.copyWith(fontSize: Dimensions.fontSizeLarge),
                                                leftChevronMargin: EdgeInsets.only(left: 10),
                                                rightChevronMargin: EdgeInsets.only(right: 10),
                                                headerPadding: EdgeInsets.symmetric(vertical: 8), // Reduced header padding
                                             ),
                                             enabledDayPredicate: (day) {
                                                final key = day.toIso8601String().split('T').first;
                                                return calendarEventMap.containsKey(key);
                                             },
                                             onDaySelected: (selectedDay, focusedDay) {
                                                setState(() {
                                                   _focusedDay = focusedDay;
                                                   _selectedDay = selectedDay;
                                                   _selectedEvents = _getEventsForDay(selectedDay);
                                                });
                                                final key = selectedDay.toIso8601String().split('T').first;
                                                if (calendarEventMap.containsKey(key)) {
                                                   final event = calendarEventMap[key]!;
                                                   if (event.status?.toLowerCase() == "pending") {
                                                      _showBottomSheet(context, selectedDay);
                                                   } else {
                                                      _showCalendarEventPopup(context, event);
                                                   }
                                                } else {
                                                   _showBottomSheet(context, selectedDay);
                                                }
                                             },
                                             calendarBuilders: CalendarBuilders(
                                                defaultBuilder: (context, date, events) {
                                                   final key = date.toIso8601String().split('T').first;
                                                   if (calendarEventMap.containsKey(key)) {
                                                      final event = calendarEventMap[key]!;
                                                      final color = _parseColor(event.color ?? '#4CAF50', status: event.status);
                                                      return Container(
                                                         margin: const EdgeInsets.all(4.0), // Reduced margin
                                                         decoration: BoxDecoration(
                                                            color: color,
                                                            shape: BoxShape.circle,
                                                         ),
                                                         child: Center(
                                                            child: Tooltip(
                                                               message: event.label?.tr ?? '',
                                                               child: Text(
                                                                  '${date.day}',
                                                                  style: const TextStyle(color: Colors.white, fontSize: 14), // Reduced font size
                                                               ),
                                                            ),
                                                         ),
                                                      );
                                                   }
                                                   return Center(
                                                      child: Text(
                                                         '${date.day}',
                                                         style: const TextStyle(color: Colors.black, fontSize: 14), // Reduced font size
                                                      ),
                                                   );
                                                },
                                                todayBuilder: (context, date, events) {
                                                   final key = date.toIso8601String().split('T').first;
                                                   if (calendarEventMap.containsKey(key)) {
                                                      final event = calendarEventMap[key]!;
                                                      final color = _parseColor(event.color ?? '#4CAF50', status: event.status);
                                                      return Container(
                                                         margin: const EdgeInsets.all(4.0), // Reduced margin
                                                         decoration: BoxDecoration(
                                                            color: color,
                                                            shape: BoxShape.circle,
                                                         ),
                                                         child: Center(
                                                            child: Tooltip(
                                                               message: event.label?.tr ?? '',
                                                               child: Text(
                                                                  '${date.day}',
                                                                  style: const TextStyle(color: Colors.white, fontSize: 14), // Reduced font size
                                                               ),
                                                            ),
                                                         ),
                                                      );
                                                   }
                                                   return Center(
                                                      child: Text(
                                                         '${date.day}',
                                                         style: const TextStyle(color: Colors.black, fontSize: 14), // Reduced font size
                                                      ),
                                                   );
                                                },
                                             ),
                                          ),
                                       ),
                                    ],
                                 ),
                              ),
                           ),
                     ],
                  ),
               ),
            );
         },
      );
   }
}

class Timeline1 extends StatelessWidget {
   final BookingDetailsContent? bookingDetails;
   final List<StatusHistories>? statusHistories;
   final List<ScheduleHistories>? scheduleHistories;
   final int increment;

   const Timeline1({
      super.key,
      required this.statusHistories,
      this.scheduleHistories,
      required this.increment,
      this.bookingDetails,
   });

   @override
   Widget build(BuildContext context) {
      return Timeline.tileBuilder(
         shrinkWrap: true,
         physics: const NeverScrollableScrollPhysics(),
         theme: TimelineThemeData(
             nodePosition: 0, indicatorTheme: const IndicatorThemeData(position: 0, size: 30.0)),
         padding: EdgeInsets.symmetric(vertical: 20.0, horizontal: Get.find<LocalizationController>().isLtr ? 0 : 10),
         builder: TimelineTileBuilder.connected(
            connectionDirection: ConnectionDirection.before,
            itemCount: statusHistories!.length + increment,
            contentsBuilder: (_, index) {
               return Padding(
                  padding: const EdgeInsets.only(left: 20.0, bottom: 20.0, top: 7, right: 10),
                  child: index == 0
                      ? Column(
                     mainAxisSize: MainAxisSize.min,
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                        Text(
                            "${'booking_placed_by'.tr} ${scheduleHistories![index].user != null ? scheduleHistories![index].user!.firstName : "customer".tr} "
                                "${scheduleHistories![index].user != null ? scheduleHistories![index].user!.lastName : ""}",
                            style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault)),
                        const SizedBox(height: Dimensions.paddingSizeSmall),
                        Text(
                            DateConverter.dateMonthYearTime(
                                DateConverter.isoUtcStringToLocalDate(scheduleHistories![index].createdAt!)),
                            style: robotoRegular.copyWith(
                                fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).secondaryHeaderColor),
                            textDirection: TextDirection.ltr),
                        const SizedBox(height: Dimensions.paddingSizeExtraSmall),
                     ],
                  )
                      : index == 1 && statusHistories!.isNotEmpty
                      ? Column(
                     mainAxisSize: MainAxisSize.min,
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                        Text(
                            "${'booking'.tr} ${statusHistories![index - 1].bookingStatus.toString().tr.toLowerCase()} ${'by'.tr} "
                                "${statusHistories![index - 1].user?.userType.toString().tr}",
                            style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault)),
                        const SizedBox(height: Dimensions.paddingSizeSmall),
                        statusHistories![index - 1].user?.userType != 'provider-admin'
                            ? Text(
                            "${statusHistories![index - 1].user?.firstName ?? ""} ${statusHistories![index - 1].user?.lastName ?? ""}",
                            style: robotoRegular.copyWith(
                                fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).secondaryHeaderColor))
                            : Text(
                            Get.find<UserProfileController>().providerModel?.content?.providerInfo?.companyName ??
                                "",
                            style: robotoRegular.copyWith(
                                fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).secondaryHeaderColor)),
                        const SizedBox(height: Dimensions.paddingSizeSmall),
                        Text(
                            DateConverter.dateMonthYearTime(
                                DateConverter.isoUtcStringToLocalDate(statusHistories![index - 1].updatedAt!)),
                            style: robotoRegular.copyWith(
                                fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).secondaryHeaderColor),
                            textDirection: TextDirection.ltr),
                        const SizedBox(height: Dimensions.paddingSizeDefault),
                     ],
                  )
                      : index == 2 && scheduleHistories!.length > 1
                      ? Column(
                     mainAxisSize: MainAxisSize.min,
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                        SizedBox(
                           height: (scheduleHistories!.length - 1) * 80,
                           child: ListView.builder(
                              itemBuilder: (_, index) {
                                 return Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                       Text(
                                           "${'booking_schedule_changed_by'.tr} ${scheduleHistories![index + 1].user!.userType.toString().tr}",
                                           style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault)),
                                       const SizedBox(height: Dimensions.paddingSizeSmall),
                                       if (scheduleHistories![index + 1].user!.userType != 'provider-admin')
                                          Text(
                                              "${scheduleHistories![index + 1].user?.firstName.toString()} ${scheduleHistories![index + 1].user?.lastName.toString()}",
                                              style: robotoRegular.copyWith(
                                                  fontSize: Dimensions.fontSizeSmall,
                                                  color: Theme.of(context).secondaryHeaderColor),
                                              textDirection: TextDirection.ltr),
                                       if (scheduleHistories![index + 1].user!.userType == 'provider-admin')
                                          Text(
                                              "${bookingDetails?.provider?.companyName ?? ""}",
                                              style: robotoRegular.copyWith(
                                                  fontSize: Dimensions.fontSizeSmall,
                                                  color: Theme.of(context).secondaryHeaderColor),
                                              textDirection: TextDirection.ltr),
                                       const SizedBox(height: Dimensions.paddingSizeSmall),
                                       Text(
                                           DateConverter.dateMonthYearTime(
                                               DateTime.tryParse(scheduleHistories![index + 1].schedule!)),
                                           style: robotoRegular.copyWith(
                                               fontSize: Dimensions.fontSizeSmall,
                                               color: Theme.of(context).secondaryHeaderColor),
                                           textDirection: TextDirection.ltr),
                                       const SizedBox(height: Dimensions.paddingSizeExtraSmall),
                                    ],
                                 );
                              },
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: scheduleHistories!.length - 1,
                           ),
                        ),
                     ],
                  )
                      : Column(
                     mainAxisSize: MainAxisSize.min,
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                        Text(
                            "${'booking'.tr} ${statusHistories![index - increment].bookingStatus.toString().tr.toLowerCase()} ${'by'.tr} "
                                "${statusHistories![index - increment].user?.userType.toString().tr}",
                            style: robotoRegular.copyWith(fontSize: Dimensions.fontSizeDefault)),
                        const SizedBox(height: Dimensions.paddingSizeSmall),
                        statusHistories![index - increment].user?.userType != 'provider-admin'
                            ? Text(
                            "${statusHistories![index - increment].user?.firstName} ${statusHistories![index - increment].user?.lastName ?? ""}",
                            style: robotoRegular.copyWith(
                                fontSize: Dimensions.fontSizeSmall,
                                color: Theme.of(context).secondaryHeaderColor))
                            : Text(
                            Get.find<UserProfileController>()
                                .providerModel
                                ?.content
                                ?.providerInfo
                                ?.companyName ??
                                "",
                            style: robotoRegular.copyWith(
                                fontSize: Dimensions.fontSizeSmall,
                                color: Theme.of(context).secondaryHeaderColor)),
                        const SizedBox(height: Dimensions.paddingSizeSmall),
                        Text(
                            DateConverter.dateMonthYearTime(DateConverter.isoUtcStringToLocalDate(
                                statusHistories![index - increment].updatedAt!)),
                            style: robotoRegular.copyWith(
                                fontSize: Dimensions.fontSizeSmall, color: Theme.of(context).secondaryHeaderColor),
                            textDirection: TextDirection.ltr),
                        const SizedBox(height: Dimensions.paddingSizeDefault),
                     ],
                  ),
               );
            },
            connectorBuilder: (_, index, __) => SolidLineConnector(color: Theme.of(context).primaryColor),
            indicatorBuilder: (_, index) {
               return DotIndicator(
                  color: Theme.of(context).primaryColor,
                  child: Center(child: Icon(Icons.check, color: light.cardColor)),
               );
            },
         ),
      );
   }
}