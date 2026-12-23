import 'package:material_ui/material_ui.dart';

enum SnackbarType { success, error }

class AppSnackbar {
  static const Color _green = Color(0xFF90D8AD);
  static const Color _red = Color(0xFFF38A83);

  static void show(
    BuildContext context, {
    required String title,
    required String message,
    required SnackbarType type,
  }) {
    final Color color = type == SnackbarType.success ? _green : _red;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        padding: EdgeInsets.zero,
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
        content: _SnackbarContent(
          title: title,
          message: message,
          color: color,
        ),
      ),
    );
  }
}

class _SnackbarContent extends StatelessWidget {
  const _SnackbarContent({
    required this.title,
    required this.message,
    required this.color,
  });

  final String title;
  final String message;
  final Color color;

  static const Color _bg = Color(0xFF222222);
  static const Color _border = Color(0xFF3B3B3B);
  static const Color _title = Color(0xFFDEDEDE);
  static const Color _text = Color(0xFFABABAB);
  static const Color _dismiss = Color(0xFFD3D3D3);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 16, top: 12, right: 12, bottom: 12),
      decoration: BoxDecoration(
        color: _bg,
        border: Border.all(color: _border),
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.28),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 4,
            height: 38,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: _title,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  message,
                  style: const TextStyle(
                    color: _text,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 68,
            height: 44,
            child: TextButton(
              onPressed: () => ScaffoldMessenger.of(context).clearSnackBars(),
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                foregroundColor: _dismiss,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Dismiss',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
