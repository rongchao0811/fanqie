import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../../utils/device_utils.dart';

class CupertinoSwitchListTile extends StatelessWidget {
  CupertinoSwitchListTile({
    Key? key,
    required this.value,
    required this.onChanged,
    required this.title,
  }) : super(key: key);

  final bool value;
  final ValueChanged<bool> onChanged;
  final String title;
  Widget? subtitle;
  Color? activeColor;
  final bool isThreeLine = false;
  final bool dense = true;

  Color _getDefaultActiveColor() {
    return const Color(0xff34495e);
  }

  TextStyle _getTextStyle(ThemeData theme) {
    TextStyle textStyle = theme.useMaterial3
        ? theme.textTheme.titleMedium!
        : theme.textTheme.labelSmall!;
    return textStyle;
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    final Widget control = Transform.scale(
        scale: 0.65,
        child: CupertinoSwitch(
          value: value,
          onChanged: onChanged,
          activeColor: activeColor ?? _getDefaultActiveColor(),
        ));

    return MergeSemantics(
      child: Padding(
        padding: const EdgeInsets.only(top: 4, bottom: 4),
        child: ListTileTheme.merge(
          selectedColor: activeColor ?? _getDefaultActiveColor(),
          child: ListTile(
              //leading: Text(text),
              title: Text(title,
                  style: TextStyle(
                      fontSize: DeviceUtils.get_size(context, 17, 19, 22))),
              subtitle: subtitle,
              trailing: control,
              isThreeLine: isThreeLine,
              dense: dense,
              enabled: true,
              onTap: () {
                onChanged(!value);
              }),
        ),
      ),
    );
  }
}
