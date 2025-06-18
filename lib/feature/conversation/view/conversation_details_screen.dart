import 'package:get/get.dart';
import 'package:demandium_provider/utils/core_export.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ConversationDetailsScreen extends StatefulWidget {
  final String channelID;
  final String name;
  final String image;
  final String phone;
  final String userType;
  final String formNotification;

  const ConversationDetailsScreen({super.key,
    required this.name,
    required this.image,
    required this.channelID,
    required this.phone,
    required this.userType,
    this.formNotification = ""
  });

  @override
  State<ConversationDetailsScreen> createState() => _ConversationDetailsScreenState();
}

class _ConversationDetailsScreenState extends State<ConversationDetailsScreen> {

  String phone ='';
  String? providerId = Get.find<UserProfileController>().providerModel?.content?.providerInfo?.userId;
  @override
  void initState() {
    super.initState();
    Get.find<ConversationController>().setChannelId(widget.channelID);
    Get.find<ConversationController>().getConversation(widget.channelID, 1);
    Get.find<ConversationController>().resetControllerValue(shouldUpdate: false);

    if(Get.find<SplashController>().configModel.content?.showPhoneNumber==0 && widget.userType.contains("customer")){
      phone = "";
    }else{
      phone = widget.phone != "" ? "+${widget.phone}" : "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
              backgroundImage: NetworkImage(widget.image),
              onBackgroundImageError: (_, __) {},
              child: widget.image.isEmpty
                  ? Icon(Icons.person, color: Theme.of(context).primaryColor, size: 24)
                  : null,
            ),
            const SizedBox(width: 8),
            Expanded(child: Text(widget.name, style: const TextStyle(fontWeight: FontWeight.bold))),
            if (phone.isNotEmpty)
              Row(
                children: [
                  Text(phone, style: const TextStyle(fontSize: 14)),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: Icon(Icons.phone, color: Colors.purple),
                    onPressed: () async {
                      final Uri launchUri = Uri(scheme: 'tel', path: phone.replaceAll('+', ''));
                      if (await canLaunchUrl(launchUri)) {
                        await launchUrl(launchUri);
                      }
                    },
                  ),
                ],
              ),
          ],
        ),
      ),
      body: GetBuilder<ConversationController>( builder: (conversationController) {
        return !conversationController.isFirst ? Column(children: [
          conversationController.conversationList !=null && conversationController.conversationList!.isNotEmpty ?
          Expanded(child: ListView.builder(
            controller: conversationController.messageScrollController,
            padding: const EdgeInsets.fromLTRB(10, 15, 10, 0),
            itemCount: conversationController.conversationList!.length,
            reverse: true,
            itemBuilder: (context, index) {
              bool isRightMessage = conversationController.conversationList!.elementAt(index).userId == providerId;
              return ConversationBubbleWidget(
                conversationData:conversationController.conversationList!.elementAt(index),
                isRightMessage: isRightMessage,
                nextConversationData: index == (conversationController.conversationList!.length - 1)  ?
                null : conversationController.conversationList?.elementAt(index+1),
                previousConversationData:  index == 0  ?
                null : conversationController.conversationList?.elementAt(index-1),
              );
            },
          )) : Expanded(child: Center(child: Text('no_conversation_found'.tr),)),
          ConversationSendMessageWidget(channelId: widget.channelID,),
        ]) : const ConversationDetailsShimmer();
      }),
    );
  }
}
