import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:denta/core/widgets/case_text_field.dart';
import 'package:material_ui/material_ui.dart';

/// Text field with an "Add" button inside it, used for keywords and patient
/// questions. The field clears itself after an item is added.
class AddItemField extends StatefulWidget {
  const AddItemField({
    super.key,
    required this.label,
    required this.hint,
    required this.onAdd,
    this.counter,
  });

  final String label;
  final String hint;
  final String? counter;
  final ValueChanged<String> onAdd;

  @override
  State<AddItemField> createState() => _AddItemFieldState();
}

class _AddItemFieldState extends State<AddItemField> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _add() {
    widget.onAdd(_controller.text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return CaseTextField(
      label: widget.label,
      hint: widget.hint,
      counter: widget.counter,
      controller: _controller,
      textInputAction: TextInputAction.done,
      onSubmitted: (_) => _add(),
      trailing: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _add,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 9),
          decoration: BoxDecoration(
            color: colors.primary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            AppLocalizations.of(context)!.requestCaseAdd,
            style: context.text.labelDefault.copyWith(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
