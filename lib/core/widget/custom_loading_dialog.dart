import 'package:flutter/material.dart';
import 'package:to_do_app_flutter/core/theme/app_custom_color.dart';

class CustomLoadingDialog extends StatelessWidget {
  const CustomLoadingDialog({
    super.key,
    this.title = "Please wait...",
    this.message = "This will only take a moment",
  });

  /// Main line under the spinner.
  final String title;

  /// Smaller secondary line. Pass null to hide it.
  final String? message;

  @override
  Widget build(BuildContext context) {
    final customColor = Theme.of(context).extension<AppCustomColors>()!;

    return PopScope(
      canPop: false,
      child: Dialog(
        backgroundColor: customColor.dashboardCardColor!,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: customColor.dashboardStrongBorderColor!),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64,
                height: 64,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: customColor.dashboardAccentSoft!,
                ),
                child: CircularProgressIndicator(
                  strokeWidth: 4,
                  strokeCap: StrokeCap.round,
                  color: customColor.dashboardAccent!,
                  backgroundColor: customColor.dashboardChartTrackColor!,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: customColor.dashboardTextPrimary!,
                ),
              ),
              if (message != null) ...[
                const SizedBox(height: 6),
                Text(
                  message!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: customColor.dashboardTextSecondary!,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
