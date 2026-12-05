import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/utils/app_icons.dart';
import 'package:denta/core/utils/media_picker.dart';
import 'package:denta/core/widgets/case_photos_section.dart';
import 'package:denta/core/widgets/case_text_field.dart';
import 'package:denta/core/widgets/custom_button.dart';
import 'package:denta/core/widgets/removable_chip.dart';
import 'package:denta/core/widgets/selection_bottom_sheet.dart';
import 'package:denta/core/widgets/selector_field.dart';
import 'package:denta/features/request_case/domain/entities/case_request_field.dart';
import 'package:denta/features/request_case/domain/entities/case_request_limits.dart';
import 'package:denta/features/request_case/domain/entities/case_type_entity.dart';
import 'package:denta/features/request_case/presentation/cubit/request_case_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/config/base_state/base_state.dart';
import 'add_item_field.dart';
import 'case_tap_field.dart';
import 'question_chip.dart';

class RequestCaseForm extends StatefulWidget {
  const RequestCaseForm({super.key});

  @override
  State<RequestCaseForm> createState() => _RequestCaseFormState();
}

class _RequestCaseFormState extends State<RequestCaseForm> {
  RequestCaseCubit get _cubit => context.read<RequestCaseCubit>();

  // Flutter gives focus back to the last field when a sheet or dialog closes,
  // which would reopen the keyboard.
  Future<void> _dismissKeyboard() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final view = View.of(context);
    if (view.viewInsets.bottom == 0) return;

    // استنى لحد ما الكيبورد تقفل، بحد أقصى حوالي نص ثانية كأمان
    var frames = 0;
    while (mounted && view.viewInsets.bottom > 0 && frames < 30) {
      await WidgetsBinding.instance.endOfFrame;
      frames++;
    }
  }

  Future<void> _pickCaseType(RequestCaseState state) async {
    final caseTypes = state.caseTypes;
    if (caseTypes.isLoading) return;
    if (caseTypes.isError || caseTypes.isInitial) {
      _cubit.doIntent(const RequestCaseLoadCaseTypesEvent());
      return;
    }

    await _dismissKeyboard();
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    final picked = await showSelectionSheet<CaseTypeEntity>(
      context,
      title: l10n.requestCaseCaseTypeLabel,
      items: (caseTypes.data ?? [])
          .map((type) => SelectionItem(value: type, label: type.name))
          .toList(),
      selected: state.params.caseType,
    );
    if (picked != null) {
      _cubit.doIntent(RequestCaseSelectCaseTypeEvent(picked));
    }
  }

  Future<void> _pickAvailability(RequestCaseState state) async {
    await _dismissKeyboard();
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final start = state.params.availabilityStart;
    final end = state.params.availabilityEnd;

    final range = await showDateRangePicker(
      context: context,
      helpText: l10n.requestCaseAvailabilityLabel,
      firstDate: today,
      lastDate: today.add(const Duration(days: 365)),
      initialDateRange: start != null && end != null && !start.isBefore(today)
          ? DateTimeRange(start: start, end: end)
          : null,
    );
    if (range != null) {
      _cubit.doIntent(
        RequestCaseSelectAvailabilityEvent(start: range.start, end: range.end),
      );
    }
  }

  Future<void> _pickPhotos() async {
    await _dismissKeyboard();
    if (!mounted) return;
    final paths = await MediaPicker.pickImages();
    if (paths.isNotEmpty) _cubit.doIntent(RequestCaseAddPhotosEvent(paths));
  }

  void _submit() async {
    await _dismissKeyboard();
    if (!mounted) return;
    _cubit.doIntent(const RequestCaseSubmitEvent());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final dates = MaterialLocalizations.of(context);

    return BlocBuilder<RequestCaseCubit, RequestCaseState>(
      builder: (context, state) {
        final params = state.params;
        String? errorOf(CaseRequestField field) =>
            state.hasError(field) ? l10n.thisFieldRequiredError : null;

        final start = params.availabilityStart;
        final end = params.availabilityEnd;
        final availability = start != null && end != null
            ? '${dates.formatCompactDate(start)} - '
                  '${dates.formatCompactDate(end)}'
            : null;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 20,
              children: [
                SelectorField(
                  label: l10n.requestCaseCaseTypeLabel,
                  hint: l10n.requestCaseCaseTypeHint,
                  value: params.caseType?.name,
                  isLoading: state.caseTypes.isLoading,
                  errorText: state.caseTypes.isError
                      ? l10n.requestCaseLoadCaseTypesFailed
                      : errorOf(CaseRequestField.caseType),
                  onTap: () => _pickCaseType(state),
                ),
                CaseTextField(
                  label: l10n.requestCaseRequirementsLabel,
                  hint: l10n.requestCaseRequirementsHint,
                  height: 101,
                  maxLength: CaseRequestLimits.requirementsMaxLength,
                  counter:
                      '${params.requirements.length}/'
                      '${CaseRequestLimits.requirementsMaxLength}',
                  errorText: errorOf(CaseRequestField.requirements),
                  onChanged: (value) => _cubit.doIntent(
                    RequestCaseUpdateRequirementsEvent(value),
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 12,
                  children: [
                    AddItemField(
                      label: l10n.requestCaseKeywordsLabel,
                      hint: l10n.requestCaseKeywordsHint,
                      onAdd: (value) =>
                          _cubit.doIntent(RequestCaseAddKeywordEvent(value)),
                    ),
                    if (params.keywords.isNotEmpty)
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          for (final keyword in params.keywords)
                            RemovableChip(
                              label: keyword,
                              onRemove: () => _cubit.doIntent(
                                RequestCaseRemoveKeywordEvent(keyword),
                              ),
                            ),
                        ],
                      ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 12,
                  children: [
                    AddItemField(
                      label: l10n.requestCaseQuestionsLabel,
                      hint: l10n.requestCaseQuestionsHint,
                      counter:
                          '${params.patientQuestions.length}/'
                          '${CaseRequestLimits.maxQuestions}',
                      onAdd: (value) =>
                          _cubit.doIntent(RequestCaseAddQuestionEvent(value)),
                    ),
                    for (final (index, question)
                        in params.patientQuestions.indexed)
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: QuestionChip(
                          number: index + 1,
                          text: question,
                          onRemove: () => _cubit.doIntent(
                            RequestCaseRemoveQuestionEvent(question),
                          ),
                        ),
                      ),
                  ],
                ),
                CaseTapField(
                  label: l10n.requestCaseAvailabilityLabel,
                  hint: l10n.requestCaseAvailabilityHint,
                  leadingIcon: AppIcons.calendarRange,
                  value: availability,
                  errorText: errorOf(CaseRequestField.availability),
                  onTap: () => _pickAvailability(state),
                ),
                CaseTextField(
                  label: l10n.requestCaseClinicLabel,
                  hint: l10n.requestCaseClinicHint,
                  leadingIcon: AppIcons.mapPin,
                  errorText: errorOf(CaseRequestField.clinicLocation),
                  onChanged: (value) => _cubit.doIntent(
                    RequestCaseUpdateClinicLocationEvent(value),
                  ),
                ),
                CaseTextField(
                  label: l10n.requestCaseSupervisorLabel,
                  hint: l10n.requestCaseSupervisorHint,
                  helperText: l10n.requestCaseSupervisorHelper,
                  errorText: errorOf(CaseRequestField.supervisorName),
                  onChanged: (value) => _cubit.doIntent(
                    RequestCaseUpdateSupervisorNameEvent(value),
                  ),
                ),
                CasePhotosSection(
                  label: l10n.requestCasePhotosLabel,
                  uploadLabel: l10n.requestCasePhotosUpload,
                  paths: params.photoPaths,
                  isFull:
                      params.photoPaths.length >= CaseRequestLimits.maxPhotos,
                  onPick: _pickPhotos,
                  onRemove: (path) =>
                      _cubit.doIntent(RequestCaseRemovePhotoEvent(path)),
                ),
              ],
            ),
            const SizedBox(height: 32),
            CustomButton(
              isLoading: state.submitResponse.isLoading,
              height: 56,
              title: l10n.requestCaseSubmit,
              onPressed: _submit,
            ),
          ],
        );
      },
    );
  }
}
