import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class PrefMethod {  
static const names = "NameKey"; 
  static saveNames(key , value) async
  {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString(key, jsonEncode(value));

  }

  static getNames(key) async {
    SharedPreferences pref =await  SharedPreferences.getInstance();
   var data =  pref.getString(key);
    if(data != null){
      return jsonDecode(data);
    }
    
  }
}

  