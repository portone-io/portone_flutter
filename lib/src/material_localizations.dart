import 'package:material_ui/material_ui.dart';

// A host app using Flutter's bundled Material library only provides its own
// MaterialLocalizations type. Supply the standalone type for SDK widgets
// without replacing the host app's theme, localizations, or navigator.
Widget withPortOneMaterialLocalizations(BuildContext context, Widget child) {
  if (Localizations.of<MaterialLocalizations>(context, MaterialLocalizations) !=
      null) {
    return child;
  }

  return Localizations.override(
    context: context,
    delegates: const [GlobalMaterialLocalizations.delegate],
    child: child,
  );
}
