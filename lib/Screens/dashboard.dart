// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:stockmarkettask/Screens/add_stock_screen.dart';
import 'package:stockmarkettask/Utils/color_helper.dart';
import 'package:stockmarkettask/Utils/text_helper.dart';
// ignore: depend_on_referenced_packages
import 'package:provider/provider.dart';

import '../Provider/stock_market_provider.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
        statusBarColor: Colors.transparent
    ));
    return Consumer<StockProvider>(
      builder: (context, stackProvider, child) {
        return WillPopScope(
          onWillPop: ()async{
            SystemNavigator.pop();
            return false;
          },
          child: Scaffold(
            backgroundColor: stackProvider.isDarkTheme?ColorHelper.black:ColorHelper.white,
            appBar: AppBar(
              backgroundColor: stackProvider.isDarkTheme?ColorHelper.black:ColorHelper.white,
              title: Text(TextHelper.stock,style:TextStyle(color: stackProvider.isDarkTheme?ColorHelper.white:ColorHelper.black) ,),
              centerTitle: true,
                automaticallyImplyLeading:false,
              actions: [
                IconButton(
                  onPressed: () {
                    stackProvider.themeChange();
                  },
                  icon: Icon(
                    stackProvider.isDarkTheme?Icons.dark_mode_outlined: Icons.dark_mode,
                  ),
                ),
                SizedBox(width: 32,)
              ],
            ),
            floatingActionButton: FloatingActionButton(
              backgroundColor:stackProvider.isDarkTheme?ColorHelper.red:ColorHelper.teal,
              shape: const CircleBorder(),
              child: Icon(Icons.add,color: ColorHelper.white,),

              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => AddStockScreen()),
                );
              },
            ),
            body: Column(
              children: [
                Card(
                  color: stackProvider.isDarkTheme?ColorHelper.cardDark:ColorHelper.cardLight,
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8),side: BorderSide(color: stackProvider.isDarkTheme?ColorHelper.white:ColorHelper.black)),


                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * 1,
                    height:MediaQuery.of(context).size.height *.1 ,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text("${TextHelper.totalPortfolio}: \$${stackProvider.totalValue}",style: TextStyle( color: stackProvider.isDarkTheme?ColorHelper.white:ColorHelper.black,),),
                        Text("${TextHelper.totalCo2} : ${stackProvider.totalCo2}",style: TextStyle( color: stackProvider.isDarkTheme?ColorHelper.white:ColorHelper.black,)),
                        Text("${TextHelper.greenScore}: ${stackProvider.greenScore}",style: TextStyle( color: stackProvider.isDarkTheme?ColorHelper.white:ColorHelper.black,)),
                      ],
                    ),
                  ),
                ),

                Divider(),

                Expanded(
                  child: ListView.builder(
                    itemCount: stackProvider.stackList.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      final stock = stackProvider.stackList[index].globalQuote;
                      final price = double.parse(stock.the05Price).toStringAsFixed(2);
                      return Card(
                        color: stackProvider.isDarkTheme?ColorHelper.cardDark:ColorHelper.cardLight,
                        elevation: 4,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8),side: BorderSide(color: stackProvider.isDarkTheme?ColorHelper.white:ColorHelper.black)),
                        child: ListTile(
                          title: Text(stock.the01Symbol,style: TextStyle( color: stackProvider.isDarkTheme?ColorHelper.white:ColorHelper.black,)),

                          subtitle: Text(
                            "${TextHelper.shares}: ${stock.shareAmount} | ${TextHelper.esg}: ${stackProvider.esgScore} | ${TextHelper.co}${TextHelper.numericTwo}: ${stackProvider.co2Score}",style: TextStyle( color: stackProvider.isDarkTheme?ColorHelper.white:ColorHelper.black,)
                          ),

                          trailing: Text(price,style: TextStyle( color: stackProvider.isDarkTheme?ColorHelper.white:ColorHelper.black,)),
                        ),
                      );
                    },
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
