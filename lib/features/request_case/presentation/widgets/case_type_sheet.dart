import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:denta/core/widgets/custom_text_field.dart';
import 'package:denta/features/request_case/domain/entities/case_type_entity.dart';
import 'package:material_ui/material_ui.dart';

/// Searchable list of case types. Returns the chosen one, or null.
Future<CaseTypeEntity?> showCaseTypeSheet(
  BuildContext context, {
  required String title,
  required List<CaseTypeEntity> caseTypes,
  CaseTypeEntity? selected,
}) {
  return showModalBottomSheet<CaseTypeEntity>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: context.appColors.background,
    builder: (_) =>
        _CaseTypeSheet(title: title, caseTypes: caseTypes, selected: selected),
  );
}

class _CaseTypeSheet extends StatefulWidget {
  const _CaseTypeSheet({
    required this.title,
    required this.caseTypes,
    this.selected,
  });

  final String title;
  final List<CaseTypeEntity> caseTypes;
  final CaseTypeEntity? selected;

  @override
  State<_CaseTypeSheet> createState() => _CaseTypeSheetState();
}

class _CaseTypeSheetState extends State<_CaseTypeSheet> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final filtered = widget.caseTypes
        .where((e) => e.name.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.75,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(widget.title, style: context.text.heading3),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: CustomTextField(
                hint: l10n.requestCaseSearchHint,
                onChange: (value) => setState(() => _query = value),
                prefixIcon: Icons.search,
              ),
            ),
            const SizedBox(height: 8),
            Flexible(
              child: filtered.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.all(24),
                      child: Center(
                        child: Text(
                          l10n.requestCaseNoResults,
                          style: context.text.captionDefault,
                        ),
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: filtered.length,
                      itemBuilder: (context, index) {
                        final item = filtered[index];
                        final isSelected = item == widget.selected;
                        return ListTile(
                          selected: isSelected,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                          ),
                          title: Text(
                            item.name,
                            style: context.text.bodyDefault.copyWith(
                              color: isSelected ? colors.primary : null,
                            ),
                          ),
                          trailing: isSelected
                              ? Icon(Icons.check_rounded, color: colors.primary)
                              : null,
                          onTap: () => Navigator.of(context).pop(item),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
