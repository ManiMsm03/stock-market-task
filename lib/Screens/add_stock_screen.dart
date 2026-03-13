// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:stockmarkettask/Utils/color_helper.dart';
import 'package:stockmarkettask/widgets/common_elevated_button.dart';
import 'package:stockmarkettask/widgets/common_text_form_field.dart';
import 'package:provider/provider.dart';
import '../Provider/stock_market_provider.dart';
import '../Utils/text_helper.dart';

class AddStockScreen extends StatefulWidget {
  const AddStockScreen({super.key});

  @override
  State<AddStockScreen> createState() => _AddStockScreenState();
}

class _AddStockScreenState extends State<AddStockScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final GlobalKey<FormState> _globalKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(statusBarColor: Colors.transparent),
    );
    final stackProvider = Provider.of<StockProvider>(context,listen : false);
    return Scaffold(
      backgroundColor: stackProvider.isDarkTheme?ColorHelper.black:ColorHelper.white,
      appBar: AppBar(
        backgroundColor: stackProvider.isDarkTheme?ColorHelper.black:ColorHelper.white,
        title: Text(TextHelper.addStack,style:TextStyle(color: stackProvider.isDarkTheme?ColorHelper.white:ColorHelper.black)),
        centerTitle: true,
        leading: GestureDetector(
            onTap: (){
              Navigator.pop(context);
            },
            child: Icon(Icons.arrow_back_ios_new,color: stackProvider.isDarkTheme?ColorHelper.white:ColorHelper.black,)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Form(
          key: _globalKey,
          child: Column(
            children: [
              CommonTextFormField(
                labelText: TextHelper.nameLabel,
                controller: _nameController,
                titleText: TextHelper.name,
                hintText: TextHelper.nameLabel,
                textInputType: TextInputType.name,
                textInputAction: TextInputAction.next,
                textInputFormatter: [
                  FilteringTextInputFormatter.deny(RegExp('[0-9]')),
                ],
                validator: (value) {
                  if(value==null||value.isEmpty){
                    return TextHelper.stockValidation;
                  }
                  return null;
                },
                onChanged: (value){
                  setState(() {
                    _nameController.text = value;
                  });
                  return null;
                },
              ),
              CommonTextFormField(
                labelText: TextHelper.amountLabel,
                controller: _amountController,
                titleText: TextHelper.amount,
                hintText: TextHelper.amountLabel,
                textInputType: TextInputType.number,
                textInputAction: TextInputAction.next,
                textInputFormatter: [
                  FilteringTextInputFormatter.allow(RegExp('[0-9]')),
                ],
                validator: (value) {
                  if(value==null||value.isEmpty){
                    return TextHelper.amountValidation;
                  }else if(value.startsWith(TextHelper.numericZero)){
                    return TextHelper.zeroValidation;
                  }
                  return null;
                },
                onChanged: (value){
                  setState(() {
                    _amountController.text = value;
                  });
                  return null;
                },
              ),
              SizedBox(height: 16,),
              CommonElevatedButton(
                  onTap: ()async{
                final stackProvider = Provider.of<StockProvider>(context,listen : false);
                if(_globalKey.currentState!.validate()){
                  FocusScope.of(context).unfocus();
                   stackProvider.getStockApi(context,_nameController.text.toUpperCase(),_amountController.text);
                }

              }, labelText: TextHelper.addStack, bgColor: ColorHelper.teal, width: .35, height: .05)
            ],
          ),
        ),
      ),
    );
  }
}
