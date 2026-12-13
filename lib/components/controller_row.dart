import 'package:material_ui/material_ui.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ValueController extends StatelessWidget {
  final VoidCallback onPlusPressed;
  final VoidCallback onMinusPressed;

  const ValueController(
      {super.key, required this.onPlusPressed, required this.onMinusPressed});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        RawMaterialButton(
          onPressed: onMinusPressed,
          constraints: const BoxConstraints.tightFor(width: 36, height: 36),
          child: FaIcon(FontAwesomeIcons.minus,
            color: Theme.of(context).colorScheme.secondary,
          ),
        ),
        const SizedBox(
          width: 10,
        ),
        RawMaterialButton(
          onPressed: onPlusPressed,
          constraints: const BoxConstraints.tightFor(width: 36, height: 36),
          child: FaIcon(FontAwesomeIcons.plus,
            color: Theme.of(context).colorScheme.secondary,
          ),
        ),
      ],
    );
  }
}
