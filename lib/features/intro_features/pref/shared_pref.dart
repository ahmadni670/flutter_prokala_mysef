import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {
  late SharedPreferences prefs;
Future<bool> getIntroStatus()async{
   prefs= await SharedPreferences.getInstance();
   final bool status = prefs.getBool('intro')??false;
   return status;
}
Future<void> setIntroStatus()async{
  prefs= await SharedPreferences.getInstance();
  await prefs.setBool('intro', true);
}
}