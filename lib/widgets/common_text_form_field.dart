// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:stockmarkettask/Utils/color_helper.dart';
import 'package:stockmarkettask/Utils/text_style_helper.dart';
import 'package:provider/provider.dart';
import '../Provider/stock_market_provider.dart';

class CommonTextFormField extends StatelessWidget {
  final String titleText;
  final String hintText;
  final String labelText;
  final String? Function(String?) validator;
  final String? Function(String) onChanged;
  final TextInputType textInputType;
  final TextInputAction textInputAction;
  final TextEditingController controller;
  final List<TextInputFormatter> textInputFormatter;
  const CommonTextFormField({super.key, required this.labelText, required this.controller, required this.titleText, required this.hintText, required this.textInputType, required this.textInputAction, required this.textInputFormatter, required this.validator, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final stackProvider = Provider.of<StockProvider>(context,listen : false);
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(titleText,style:!stackProvider.isDarkTheme?TextStyleHelper.sixteenBlkBold:TextStyleHelper.sixteenWhiteBold,),
            ],
          ),
          SizedBox(height: 8,),
          TextFormField(
            controller: controller,
            inputFormatters:textInputFormatter,
            validator: validator,
            onChanged:onChanged,
            keyboardType:textInputType ,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            textInputAction:textInputAction ,
            decoration: InputDecoration(
              hintText: hintText,
              labelText: labelText,
              hintStyle: TextStyle(color: stackProvider.isDarkTheme?ColorHelper.hintWhite:ColorHelper.grey),
              labelStyle: TextStyle(color: stackProvider.isDarkTheme?ColorHelper.hintWhite:ColorHelper.grey),
              counterText: "",
              isDense: true,
              filled: true,
              fillColor:stackProvider.isDarkTheme?ColorHelper.black: Colors.white,
              border: OutlineInputBorder(borderSide: BorderSide(color:stackProvider.isDarkTheme?ColorHelper.white: ColorHelper.black,)),
              focusedBorder:  OutlineInputBorder(borderSide: BorderSide(color: stackProvider.isDarkTheme?ColorHelper.white:ColorHelper.black,)),

            ),



          )







        ],
      ),
    );
  }
}
