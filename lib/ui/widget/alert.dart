import 'package:flutter/material.dart';
import 'package:rflutter_alert/rflutter_alert.dart';

void showROKAlert(
    {BuildContext? context, String title = '', String messge = ''}) {
  var alertStyle = const AlertStyle(
    animationType: AnimationType.grow,
    isCloseButton: false,
    isOverlayTapDismiss: false,
    descTextAlign: TextAlign.start,
    descStyle: TextStyle(fontSize: 14),
    titleStyle: TextStyle(fontSize: 18),
    animationDuration: Duration(milliseconds: 400),
    alertAlignment: Alignment.center,
  );

  Alert(
      style: alertStyle,
      context: context!,
      title: title,
      desc: messge,
      buttons: [
        DialogButton(
          color: const Color(0xff34495e),
          onPressed: () => Navigator.pop(context),
          width: 180,
          child: const Text(
            "OK",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
        )
      ]).show();
}

void showROKConfirm(
    {BuildContext? context,
    String title = '',
    String messge = '',
    String button = 'OK',
    bool isCloseButton = true,
    TextAlign descTextAlign = TextAlign.start,
    Function? onPressed}) {
  var alertStyle = AlertStyle(
    animationType: AnimationType.grow,
    isCloseButton: isCloseButton,
    isOverlayTapDismiss: false,
    descTextAlign: descTextAlign,
    descStyle: const TextStyle(fontSize: 14),
    titleStyle: const TextStyle(fontSize: 18),
    animationDuration: const Duration(milliseconds: 400),
    alertAlignment: Alignment.center,
  );

  Alert(
      style: alertStyle,
      context: context!,
      title: title,
      desc: messge,
      buttons: [
        DialogButton(
          color: Colors.blue,
          onPressed: () {
            Navigator.pop(context);
            if (onPressed != null) onPressed();
          },
          width: 180,
          child: Text(
            button,
            style: const TextStyle(color: Colors.white, fontSize: 18),
          ),
        )
      ]).show();
}
