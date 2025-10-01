import 'dart:math';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class SearchViewWidget extends GetView<AllMembersController> {
  const SearchViewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,

      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        surfaceTintColor: Colors.white,
        excludeHeaderSemantics: true,
        title: Row(
          children: [
            IconButton(
              onPressed: () {
                Get.back();
              },
              icon: Icon(GetPlatform.isIOS ? Icons.arrow_back_ios : Icons.arrow_back),
            ),
            Expanded(
              child: TextFormField(
                cursorColor: Colors.grey,
                cursorHeight: kPadding * 2.5,
                autocorrect: false,
                autofocus: true,
                onTapOutside: (e) {
                  FocusScope.of(context).unfocus();
                },
                decoration: InputDecoration(
                  hintText: 'search'.tr,
                  hintFadeDuration: const Duration(milliseconds: 300),
                  contentPadding: const EdgeInsets.symmetric(vertical: kPadding * 1.2, horizontal: kPadding * 2),
                  hintStyle: TextStyle(color: Colors.grey),
                  fillColor:  Colors.grey.shade100 ,
                  filled: true,
                  isDense: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(kBorderRadius * 3),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(kBorderRadius * 3),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(kBorderRadius * 3),
                    borderSide: BorderSide.none,
                  ),
                ),
                onChanged: (value) {
                  controller.filterMembers(value);
                },
              ),
            ),
          ],
        ),
        centerTitle: false,
      ),
      body: Obx(() {
        if(controller.isLoading.value) {
          return const LoadingWidget();
        }
        if(controller.listFilter.value.isEmpty) {
          return NoRecordsFoundWidget(
            onRefresh: controller.getMembers,
          );
        }
        return ListView(
          physics: const BouncingScrollPhysics(),
          children: List.generate(controller.listFilter.value.length, (index) {
            final member = controller.listFilter.value[index];
            return ListTileProfileAllMemberWidget(
              title: member.staff,
              urlImage: member.photo,
              tileColor: Colors.grey.shade50,
              subtitle: member.position,
            );
          }),
        );
      }),
    );
  }
}



class ListTileProfileAllMemberWidget extends StatelessWidget {
  const ListTileProfileAllMemberWidget({
    super.key,
    this.title,
    this.urlImage,
    this.subtitle,
    this.tileColor,
  });

  final String? title;
  final String? urlImage;
  final String? subtitle;
  final Color? tileColor;


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: kPadding / 2, horizontal: kPadding * 2),
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(kBorderRadius),
        ),
        tileColor: tileColor ?? Colors.transparent,
        contentPadding: const EdgeInsets.symmetric(horizontal: kPadding / 6),
        leading: CircleAvatar(
          minRadius: kBorderRadius * 2,
          maxRadius: kBorderRadius * 5,
          backgroundColor: Get.isDarkMode ? Theme.of(context).cardColor : kBgPrimary,
          child: urlImage == null ? const Icon(Icons.person) :  CachedNetworkImage(
            imageUrl: urlImage!.startsWith('http') ? urlImage! : '${RemoteConfigService.baseUrlBucket}/$urlImage',
            progressIndicatorBuilder: (context, url, downloadProgress) => CircularProgressIndicator(value: downloadProgress.progress),
            errorWidget: (context, url, error) => Icon(Icons.error),
          ),
        ),
        visualDensity: VisualDensity.compact,
        title: Text(title ?? "Guest ${Random().nextInt(100)}"),
        subtitle: Text(subtitle ?? 'NAN'),
      ),
    );
  }
}