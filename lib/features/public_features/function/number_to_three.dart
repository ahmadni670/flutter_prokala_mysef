import 'dart:ffi';

import 'package:intl/intl.dart';

final formatPattern=NumberFormat('###,###,###');
String getFormatPrice(price){
  return formatPattern.format(double.parse(price));
}