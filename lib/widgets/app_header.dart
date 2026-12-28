import 'package:bluenote/theme/app_colors.dart';
import 'package:bluenote/theme/app_size.dart';
import 'package:material_ui/material_ui.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({
    super.key,
    required this.title,
    this.height = 56,
    this.titleSize = AppSizes.appBarTitle,
    this.titleColor,
    this.iconColor,
    this.backgroundColor,
    this.titleGradient,
    this.titleWeight = FontWeight.w600,
    this.leading,
    this.titleTrailing,
    this.actions = const [],
    this.actionText,
    this.onActionTap,
    this.showHeader = true,
    this.showLeading = true,
    this.showActions = true,
    this.showActionButton = true,
    this.showLeadingOnWide = true,
    this.padding = const EdgeInsets.symmetric(horizontal: 8),
  });

  final String title;

  final double height;
  final double titleSize;

  final Color? titleColor;
  final Color? iconColor;
  final Color? backgroundColor;

  final Gradient? titleGradient;
  final FontWeight titleWeight;

  final Widget? leading;
  final Widget? titleTrailing;

  final List<Widget> actions;

  final String? actionText;
  final VoidCallback? onActionTap;

  final bool showHeader;
  final bool showLeading;
  final bool showActions;
  final bool showActionButton;
  final bool showLeadingOnWide;

  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    if (!showHeader) {
      return const SizedBox.shrink();
    }

    final isWide = MediaQuery.sizeOf(context).width >= 900;

    final effectiveGradient =
        titleGradient ??
        (titleColor == null
            ? const LinearGradient(
                colors: [AppColors.primary, AppColors.primary2],
              )
            : null);

    return Container(
      height: height,
      width: double.infinity,
      padding: padding,
      color: backgroundColor ?? AppColors.white,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Center title with optional trailing widget
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                effectiveGradient != null
                    ? ShaderMask(
                        blendMode: BlendMode.srcIn,
                        shaderCallback: (bounds) =>
                            effectiveGradient.createShader(bounds),
                        child: _buildTitle(),
                      )
                    : _buildTitle(),

                if (titleTrailing != null) ...[
                  const SizedBox(width: 4),
                  titleTrailing!,
                ],
              ],
            ),
          ),

          // Leading widget
          if (showLeading && leading != null && (showLeadingOnWide || !isWide))
            Align(
              alignment: Alignment.centerLeft,
              child: IconTheme.merge(
                data: IconThemeData(color: iconColor ?? AppColors.black),
                child: leading!,
              ),
            ),

          // Right-side actions and button
          if ((showActions && actions.isNotEmpty) ||
              (showActionButton && actionText != null))
            Align(
              alignment: Alignment.centerRight,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (showActions) ...actions,

                  if (showActionButton && actionText != null)
                    _buildActionButton(),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: titleSize,
        fontWeight: titleWeight,
        color: titleColor ?? AppColors.black,
      ),
    );
  }

  Widget _buildActionButton() {
    return GestureDetector(
      onTap: onActionTap,
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [AppColors.primary, Color(0xFF00639B)],
          ),
        ),
        child: Text(
          actionText!,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
