import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

// Add more choices here, for example 'Other'.
const genderOptions = ['Male', 'Female'];

// Opens the small radio menu under the right side of the tapped widget.
// Returns the chosen value, or null when closed without choosing.
Future<String?> showGenderMenu(BuildContext context, String? selected) {
  final box = context.findRenderObject()! as RenderBox;
  final overlay =
      Navigator.of(context).overlay!.context.findRenderObject()! as RenderBox;
  final corner = box.localToGlobal(
    box.size.bottomRight(Offset.zero),
    ancestor: overlay,
  );

  return showMenu<String>(
    context: context,
    color: AppColors.white,
    elevation: 6,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    constraints: const BoxConstraints(minWidth: 132),
    position: RelativeRect.fromLTRB(
      corner.dx - 16,
      corner.dy - 8,
      overlay.size.width - corner.dx + 16,
      0,
    ),
    items: [
      for (final option in genderOptions)
        PopupMenuItem(
          value: option,
          height: 40,
          child: Row(
            children: [
              Icon(
                option == selected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                size: 20,
                color: AppColors.chipText,
              ),
              const SizedBox(width: 12),
              Text(option, style: const TextStyle(fontSize: 14)),
            ],
          ),
        ),
    ],
  );
}
