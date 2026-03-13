
import 'package:flutter/material.dart';
import 'package:stockmarkettask/Utils/text_helper.dart';

import '../Model/stock_list_get_model.dart';
import '../Services/common_service.dart';
import '../Utils/color_helper.dart';
import '../widgets/common_elevated_button.dart';

class StockProvider extends ChangeNotifier{
   bool isDarkTheme = true;
   double totalValue = 0.0;
  final String totalCo2 = "0.0";
  final String greenScore = "0.0";
  final String esgScore = "0.0";
  final String co2Score = "0.0";
  final CommonService commonService =CommonService();
   bool isLoading = false;
  List stackList = [];

  Future<void> themeChange()async {
    isDarkTheme = !isDarkTheme;
    if(isDarkTheme){
      ThemeData.dark();
    }else{
      ThemeData.light();
    }
    notifyListeners();
  }


  Future<void> getStockApi(context,name,amount)async{
    isLoading = true;
    notifyListeners();

    final response = await commonService.getApiCall(name);

    if(response==null||response['Global Quote']==null ){
      commonSnackBar(TextHelper.invalidShareName,ColorHelper.red);
      return;
    }

    try{
      if(response['Global Quote'] != ""&&response['Global Quote']!=null){
        StockListGetModel stock = StockListGetModel.fromJson(response);
        stock.globalQuote.shareAmount = amount;

        stackList.add(stock);
        totalValue = stackList.fold(0.0, (previousTotal, currentItem){
          double price = double.tryParse(currentItem.globalQuote.the05Price ?? "0")??0;
          return previousTotal+price;

        });
        totalValue.toStringAsFixed(2);
        Navigator.pop(context);

      }

    }catch(e){
      throw Exception(e);
    }finally{
      isLoading = false;
      notifyListeners();
    }






  }







}