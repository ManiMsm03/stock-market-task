// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/material.dart';
import 'package:stockmarkettask/Utils/color_helper.dart';

import '../Provider/stock_market_provider.dart';
import '../Utils/text_style_helper.dart';
import 'package:provider/provider.dart';

class CommonElevatedButton extends StatelessWidget {
  final VoidCallback onTap;
  final String labelText;
  final Color bgColor;
  final double width;
  final double height;
  const CommonElevatedButton({super.key, required this.onTap, required this.labelText, required this.bgColor, required this.width, required this.height});

  @override
  Widget build(BuildContext context) {
    final stackProvider = Provider.of<StockProvider>(context,listen : false);
    return  SizedBox(
        width:MediaQuery.of(context).size.width * width ,
        height:MediaQuery.of(context).size.height * height ,
        child: ElevatedButton(onPressed: onTap,style: ElevatedButton.styleFrom(backgroundColor: stackProvider.isDarkTheme?ColorHelper.red:bgColor), child: Text(labelText,style:TextStyleHelper.fourteenWhite,)));
  }
}


SnackBar commonSnackBar(String message,
Color bgColor){
  return SnackBar(content: Text(message,style: TextStyle(color: ColorHelper.white),),backgroundColor:bgColor,);
}