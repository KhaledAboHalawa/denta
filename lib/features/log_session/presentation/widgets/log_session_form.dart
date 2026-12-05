import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:denta/core/utils/media_picker.dart';
import 'package:denta/core/widgets/app_toggle.dart';
import 'package:denta/core/widgets/appointment_card.dart';
import 'package:denta/core/widgets/case_photos_section.dart';
import 'package:denta/core/widgets/case_text_field.dart';
import 'package:denta/features/log_session/domain/entities/log_session_field.dart';
import 'package:denta/features/log_session/domain/entities/log_session_limits.dart';
import 'package:denta/features/log_session/presentation/cubit/log_session_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class LogSessionForm extends StatelessWidget {
  const LogSessionForm({super.key});

  // Flutter gives focus back to the last field when a sheet or dialog closes,
  // which would reopen the keyboard.
  void _dismissKeyboard() => FocusManager.instance.primaryFocus?.unfocus();

  Future<void> _pickPhotos(BuildContext context) async {
    _dismissKeyboard();
    final cubit = context.read<LogSessionCubit>();
    final paths = await MediaPicker.pickImages();
    if (paths.isNotEmpty) cubit.doIntent(LogSessionAddPhotosEvent(paths));
  }

  Future<void> _pickNextAppointment(
    BuildContext context,
    DateTime? current,
  ) async {
    _dismissKeyboard();
    final cubit = context.read<LogSessionCubit>();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final date = await showDatePicker(
      context: context,
      initialDate: current != null && !current.isBefore(today)
          ? current
          : today.add(const Duration(days: 1)),
      firstDate: today,
      lastDate: today.add(const Duration(days: 365)),
    );
    if (date == null || !context.mounted) return;

    final time = await showTimePicker(
      context: context,
      initialTime: current != null
          ? TimeOfDay.fromDateTime(current)
          : const TimeOfDay(hour: 15, minute: 0),
    );
    if (time == null) return;

    cubit.doIntent(
      LogSessionSelectNextAppointmentEvent(
        DateTime(date.year, date.month, date.day, time.hour, time.minute),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.appColors;
    final locale = Localizations.localeOf(context).toString();

    return BlocBuilder<LogSessionCubit, LogSessionState>(
      builder: (context, state) {
        final params = state.params;
        final nextAppointment = params.nextAppointment;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 20,
          children: [
            Text(
              l10n.visitProgress(state.currentVisit, state.totalVisits),
              style: context.text.labelDefault.copyWith(color: colors.primary),
            ),
            CaseTextField(
              label: l10n.logSessionNoteLabel,
              hint: l10n.logSessionNoteHint,
              height: 101,
              maxLength: LogSessionLimits.noteMaxLength,
              counter:
                  '${params.note.length}/${LogSessionLimits.noteMaxLength}',
              errorText: state.hasError(LogSessionField.note)
                  ? l10n.thisFieldRequiredError
                  : null,
              onChanged: (value) => context.read<LogSessionCubit>().doIntent(
                LogSessionUpdateNoteEvent(value),
              ),
            ),
            CasePhotosSection(
              label: l10n.logSessionPhotosLabel,
              uploadLabel: l10n.logSessionPhotosUpload,
              paths: params.photoPaths,
              isFull: params.photoPaths.length >= LogSessionLimits.maxPhotos,
              onPick: () => _pickPhotos(context),
              onRemove: (path) => context.read<LogSessionCubit>().doIntent(
                LogSessionRemovePhotoEvent(path),
              ),
            ),
            if (state.isFinalVisit)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.logSessionExtraVisitNeeded,
                    style: context.text.bodyMedium,
                  ),
                  AppToggle(
                    value: params.extraVisitNeeded,
                    onChanged: (value) => context
                        .read<LogSessionCubit>()
                        .doIntent(LogSessionToggleExtraVisitEvent(value)),
                  ),
                ],
              ),
            if (state.needsNextAppointment)
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 16,
                children: [
                  if (!state.isFinalVisit)
                    Text(
                      l10n.nextAppointmentTitle,
                      style: context.text.heading3,
                    ),
                  AppointmentCard(
                    title: nextAppointment != null
                        ? DateFormat.MMMEd(locale)
                              .add_jm()
                              .format(nextAppointment)
                        : l10n.logSessionSelectDayAndTime,
                    subtitle: l10n.logSessionPatientNotified,
                    errorText: state.hasError(LogSessionField.nextAppointment)
                        ? l10n.logSessionNextAppointmentError
                        : null,
                    onTap: () => _pickNextAppointment(context, nextAppointment),
                  ),
                ],
              ),
          ],
        );
      },
    );
  }
}
