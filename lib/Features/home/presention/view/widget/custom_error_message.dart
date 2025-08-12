import 'package:bookly/core/theme/styles.dart';
import 'package:flutter/cupertino.dart';

class CustomErrorMessage extends StatelessWidget {
  const CustomErrorMessage({ required this.errMessage, super.key});
final String errMessage;
  @override
  Widget build(BuildContext context) {
    return Text(errMessage ,style: AppStyle.text20,);
  }
}