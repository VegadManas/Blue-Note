/*
 The row under the header with the round "New" button (add a highlight). Only
 the New button exists for now. Later the user's own highlights can be added
 to this row. onNewTap is the place for the action.
 The button has a purple to blue gradient ring, a small gap and a grey
 circle with a plus. The gap uses the page background colour.
*/
import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class ProfileHighlightsRow extends StatelessWidget {
  const ProfileHighlightsRow({super.key, this.onNewTap});

  final VoidCallback? onNewTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: GestureDetector(
          onTap: onNewTap,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 60,
                padding: const EdgeInsets.all(2.5),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.button, AppColors.primary2],
                  ),
                ),
                child: Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    color: AppColors.offWhite,
                    shape: BoxShape.circle,
                  ),
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Color.fromARGB(255, 190, 188, 192),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.add,
                      color: AppColors.text,
                      size: 26,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'New',
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
