import 'package:flutter/material.dart';
import 'package:hrm_system/xcore.dart';

class DatePickerFieldWidget extends StatelessWidget {
  const DatePickerFieldWidget({super.key, required this.label, required this.hintText, this.controllerInput, this.onTap});
  final String label;
  final String hintText;
  final TextEditingController? controllerInput;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter some text';
        }
        return null;
      },
      cursorColor: Colors.black,
      autocorrect: true,
      keyboardType: TextInputType.text,
      controller: controllerInput,
      readOnly: true,
      style: const TextStyle(
        fontWeight: FontWeight.w400,
      ),
      onTap: onTap,
      decoration: InputDecoration(
        label: Text(label),
        hintText: hintText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(kBorderRadius),
        ),
        suffixIcon: const Icon(
          Icons.calendar_today,
        ),
      ),
    );
  }
}


class TimePickerFieldWidget extends StatelessWidget {
  const TimePickerFieldWidget({super.key, this.controllerInput, required this.hintText, required this.label, this.onTap});
  final TextEditingController? controllerInput;
  final String hintText;
  final String label;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter some text';
        }
        return null;
      },
      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        suffixIcon: const Icon(Icons.timelapse),
      ),
      readOnly: true,
      controller: controllerInput,
      onTap: onTap,
    );
  }
}
