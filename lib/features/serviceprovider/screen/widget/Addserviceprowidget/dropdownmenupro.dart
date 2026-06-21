import 'package:fixora/config/type_def.dart';
import 'package:fixora/theme/AppPallete.dart';
import 'package:flutter/material.dart';
class Dropdownmenupro extends StatelessWidget {
  final String label;
  final ValidatorCallBack? validatorCallBack;
  final String? value;
  final String? hint;
  final List<String> items;
  final Function(String?) onChanged;
  final bool isRequired;

  const Dropdownmenupro({super.key, required this.label, required this.items, required this.onChanged, this.value, this.hint, this.validatorCallBack, this.isRequired = true });

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery
        .of(context)
        .size
        .width;
    return DropdownButtonFormField(
      decoration: InputDecoration(
          label: isRequired ? RichText(text: TextSpan(
              text: label,
              style: TextStyle(color: AppPallete.black,
                  fontWeight: FontWeight.bold,
                  fontSize: width * 0.04),
              children: const[
                TextSpan(text: "*",
                    style: TextStyle(color: Colors.red,
                        fontSize: 2,
                        fontWeight: FontWeight.bold))

              ]
          )) : Text(label),
          border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(width * 0.03),
              borderSide: BorderSide(
                  color: AppPallete.black, width: width * 0.005
              )
          )
      ),
      value: value,
      hint: hint != null ? Text(hint!) : null,
      items: items.map((String item) {
        return DropdownMenuItem<String>(
          value: item,
          child: Text(item),
        );
      }).toList(),
      onChanged: onChanged,
      validator: validatorCallBack,
    );
  }
}