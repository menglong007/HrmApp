import 'package:hrm_system/xcore.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CardAttendanceWidget extends StatelessWidget {
  const CardAttendanceWidget({super.key, required this.date, this.list});

  final String date;
  final List<TableItemModel>? list;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: kPadding, horizontal: kPadding * 3),
          decoration: const BoxDecoration(
            color: kPrimaryColor,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(kBorderRadius * 2),
              topLeft: Radius.circular(kBorderRadius * 2),
            ),
          ),
          child: Text(
            date.toDateFormat(),
            textAlign: TextAlign.start,
            style: const TextStyle(
              fontSize: kFontSize,
              color: Colors.white,
            ),
          ),
        ),
        if (list != null && list!.isNotEmpty)
          ItemCardAttendanceWidget(
            item: list!.first,
            borderRadius: BorderRadius.only(
              topLeft: Radius.zero,
              topRight: Radius.circular(kBorderRadius * 2),
              bottomLeft: Radius.zero,
              bottomRight: Radius.zero,
            ),
          ),
        if (list != null && list!.length > 2)
          ...List.generate(list!.length - 2, (index) {
            final item = list![index + 1];
            return Padding(
              padding: EdgeInsets.only(
                top: index == 0 ? kSpace / 2 : 0,
                bottom: kSpace / 2,
              ),
              child: ItemCardAttendanceWidget(
                item: item,
                borderRadius: BorderRadius.zero,
              ),
            );
          }),
        if (list != null && list!.length > 1)
          ItemCardAttendanceWidget(
            item: list!.last,
            borderRadius: BorderRadius.only(
              topLeft: Radius.zero,
              topRight: Radius.zero,
              bottomLeft: Radius.circular(kBorderRadius * 2),
              bottomRight: Radius.circular(kBorderRadius * 2),
            ),
          ),
      ],
    );
  }
}

class ItemCardAttendanceWidget extends StatelessWidget {
  const ItemCardAttendanceWidget({
    super.key,
    required this.item,
    this.borderRadius,
  });
  final TableItemModel item;
  final BorderRadius? borderRadius;
  @override
  Widget build(BuildContext context) {
    return Card.filled(
      color: Colors.grey.shade100,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius ?? BorderRadius.circular(kBorderRadius)
      ),
      child: Padding(
        padding: const EdgeInsets.all(kPadding / 1.2),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${"time".tr} : ${item.at.toTimeFormat()}",
                  style: const TextStyle(fontSize: kFontSize),
                ),
                Text(
                  "${statusMap[item.type]}".tr,
                  style: TextStyle(
                    fontSize: kFontSize,
                  ).forStatus(statusMap[item.type] ?? ""),
                ),
              ],
            ),
            const Gap(kSpace),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${"location".tr} : ${item.location}",
                  style: const TextStyle(fontSize: kFontSize),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}




class TableAttendanceWidget extends StatelessWidget {
  const TableAttendanceWidget(
      {super.key, required this.list, required this.date});

  final String date;
  final List<TableItemModel>? list;

  @override
  Widget build(BuildContext context) {
    if (list == null) {
      return Expanded(
        child: Center(
          child: Text("not_arrived".tr),
        ),
      );
    }
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.symmetric(vertical: kPadding, horizontal: kPadding * 3),
          decoration: const BoxDecoration(
              color: kPrimaryColor,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(kBorderRadius),
                topLeft: Radius.circular(kBorderRadius),
              ),
          ),
          child: Text(
            date.toDateFormat(),
            textAlign: TextAlign.start,
            style: const TextStyle(
              fontSize: kFontSize,
              color: Colors.white,
            ),
          ),
        ),
        const TableHeader(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: list!.map((TableItemModel item) {
            return TableItem(
              item: item,
            );
          }).toList(),
        ),
      ],
    );
  }
}

class TableHeader extends StatelessWidget {
  const TableHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(kPadding),
      decoration: BoxDecoration(
        color: Get.isDarkMode
            ? Theme.of(context).cardColor
            : Colors.grey.shade400.withValues(alpha: 0.3),
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(kBorderRadius),
          bottomRight: Radius.circular(kBorderRadius),
          bottomLeft: Radius.circular(kBorderRadius),
        ),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Text(
              "time".tr,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: kFontSize,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Text(
              "status".tr,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: kFontSize,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Text(
              "location".tr,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: kFontSize,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TableItem extends StatelessWidget {
  const TableItem({super.key, required this.item});

  final TableItemModel item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: kPadding, vertical: kPadding - 6),
      child: Row(
        children: <Widget>[
          Expanded(
            child: Text(
              item.at.toTimeFormat(),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: kFontSize,
              ),
            ),
          ),
          Expanded(
            child: Text(
              item.type.tr,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: kFontSize,
                textBaseline: TextBaseline.alphabetic,
              ),
            ),
          ),
          // if (item == true) const Expanded(child: Icon(Icons.check_circle, color: kSuccessColor)) else const Expanded(child: Text("-", textAlign: TextAlign.center,style: TextStyle(fontSize: kFontSize * 1.1))),
          Expanded(
            child: Text(
              item.location,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: kFontSize,
                textBaseline: TextBaseline.alphabetic,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ListLocationWidget extends GetView<AttendanceController> {
  const ListLocationWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.isLoading.value) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              LoadingAnimationWidget.flickr(
                leftDotColor: const Color(0xFF0063DC),
                rightDotColor: const Color(0xFFFF0084),
                size: 30,
              ),
              const SizedBox(height: 12),
              const Text(
                "Finding the location...",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        );
      }


      if (controller.listLocation.value.isEmpty) {
        return const Center(
          child: Text("You have not arrived at any location."),
        );
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
                vertical: kPadding, horizontal: kPadding * 3),
            decoration: const BoxDecoration(
              color: kPrimaryColor,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(kBorderRadius),
                topLeft: Radius.circular(kBorderRadius),
              ),
            ),
            child: Text(
              "location".tr,
              textAlign: TextAlign.start,
              style: const TextStyle(
                fontSize: kFontSize,
                color: Colors.white,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(kBorderRadius),
                bottomLeft: Radius.circular(kBorderRadius),
                bottomRight: Radius.circular(kBorderRadius),
              ),
            ),
            child: Column(
              children: ListTile.divideTiles(
                context: context,
                color: Colors.grey.shade300,
                tiles: List.generate(controller.listLocation.value.length, (index) {
                  final l = controller.listLocation.value[index];
                  return ListTile(
                    tileColor: Colors.grey.shade100,
                    title: Text(l.name),
                    onTap: () {
                      controller.selectLocation.value = index;
                    },
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(kBorderRadius)),
                    visualDensity: VisualDensity.compact,
                    trailing: Transform.scale(
                      scale: 1.2,
                      child: Radio(
                        value: index,
                        groupValue: controller.selectLocation.value,
                        onChanged: (value) {
                          controller.selectLocation.value = value ?? 0;
                        },
                      ),
                    ),
                  );
                }),
              ).toList(),
            ),
          ),
        ],
      );
    });
  }
}
