import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/widgets/gradient_pill_button.dart';
import 'package:material_ui/material_ui.dart';

/// Returns the typed reason, '' for Skip, or null if dismissed.
class RejectReasonDialog extends StatefulWidget {
  const RejectReasonDialog({super.key});

  @override
  State<RejectReasonDialog> createState() => _RejectReasonDialogState();
}

class _RejectReasonDialogState extends State<RejectReasonDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    final reason = _controller.text.trim();
    if (reason.isNotEmpty) Navigator.pop(context, reason);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(23),
        child: SizedBox(
          width: 176,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Reason :',
                    style: TextStyle(
                      color: AppColors.black,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context, ''),
                    child: const Text(
                      'Skip',
                      style: TextStyle(color: AppColors.black, fontSize: 12),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              CustomPaint(
                painter: _DottedBorder(),
                child: SizedBox(
                  height: 184,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: TextField(
                      controller: _controller,
                      autofocus: true,
                      expands: true,
                      maxLines: null,
                      maxLength: 20,
                      textAlignVertical: TextAlignVertical.top,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _send(),
                      style: const TextStyle(
                        color: AppColors.black,
                        fontSize: 14,
                      ),
                      decoration: const InputDecoration(
                        isDense: true,
                        filled: false,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 9),
              ValueListenableBuilder(
                valueListenable: _controller,
                builder: (_, value, _) {
                  final empty = value.text.trim().isEmpty;
                  return Opacity(
                    opacity: empty ? 0.5 : 1,
                    child: GradientPillButton(
                      label: 'Send',
                      height: 40,
                      width: double.infinity,
                      fontWeight: FontWeight.w700,
                      colors: const [
                        Color(0xFFFF1200),
                        Color(0xFFFF8A00),
                        Color(0xFFE3E53A),
                      ],
                      onTap: empty ? null : _send,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DottedBorder extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..shader = const LinearGradient(
        colors: [Color(0xFFFF1200), Color(0xFFFF8A00), Color(0xFFE3E53A)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(rect);
    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(rect, const Radius.circular(14)));
    for (final metric in path.computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += 4) {
        canvas.drawPath(metric.extractPath(d, d + 2), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_DottedBorder oldDelegate) => false;
}
