import 'package:flutter/material.dart';

class TextController extends ChangeNotifier{
  String text='';
  bool isLoading = false;

  void sharedText(String output){
    text =output;
    notifyListeners();
  }


Future<void> startLoading() async {
  
    isLoading = true;
    notifyListeners();

    await Future.delayed(Duration(seconds: 3));

    isLoading = false;
    notifyListeners();
  }


}