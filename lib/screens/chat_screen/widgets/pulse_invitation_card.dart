import 'package:bluenote/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:bluenote/widgets/app_image.dart';
import 'package:bluenote/models/chat_message.dart';
import 'package:bluenote/widgets/gradient_pill_button.dart';

/// One card for the three states: invite, accepted and rejected.
class PulseInvitationCard extends StatelessWidget {
  const PulseInvitationCard({
    super.key,
    required this.type,
    required this.onChoice,
    this.onOpen,
    this.reason,
  });

  final ChatType type;
  final ValueChanged<bool> onChoice;
  final VoidCallback? onOpen;
  final String? reason; // custom rejection text

  static const _colors = [
    Color(0xFFFF1200),
    Color(0xFFFF8A00),
    Color(0xFFE3E53A),
  ];

  @override
  Widget build(BuildContext context) {
    final rejected = type == ChatType.rejected;
    return Container(
      width: 256,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 144,
            child: AppImage(
              'assets/images/chat/${rejected ? 'pulse_rejected' : 'pulse'}.png',
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(12, 12, 12, rejected ? 11 : 13),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Pulse with Yash Chauhan${rejected ? ' rejected' : ''}',
                  style: const TextStyle(
                    color: AppColors.black,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (rejected)
                  Container(
                    margin: const EdgeInsets.only(top: 9),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFFF8A00)),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      reason ?? "I don't want to show you my likes",
                      style: const TextStyle(
                        color: AppColors.black,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  )
                else ...[
                  const Text(
                    "See each other's liked reels",
                    style: TextStyle(color: AppColors.muted, fontSize: 13),
                  ),
                  const SizedBox(height: 8),
                  if (type == ChatType.invite) ...[
                    GestureDetector(
                      onTap: () => onChoice(false),
                      child: Container(
                        height: 42,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF3E8F7),
                          border: Border.all(color: AppColors.border),
                          borderRadius: BorderRadius.circular(21),
                        ),
                        child: const Text(
                          'Reject',
                          style: TextStyle(
                            color: AppColors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 9),
                  ],
                  GradientPillButton(
                    label: type == ChatType.invite ? 'Accept' : 'Go to pulse',
                    height: 40,
                    width: double.infinity,
                    fontWeight: FontWeight.w500,
                    colors: _colors,
                    onTap: type == ChatType.invite
                        ? () => onChoice(true)
                        : onOpen,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
