import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/theme/app_colors.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:denta/features/case_details/domain/entities/symptom_answer_entity.dart';
import 'package:material_ui/material_ui.dart';

import 'network_photo.dart';

/// "Patient Report" tab: the case photos and the patient's answers.
class PatientReportTab extends StatelessWidget {
  const PatientReportTab({
    super.key,
    required this.photoUrls,
    required this.symptoms,
  });

  final List<String> photoUrls;
  final List<SymptomAnswerEntity> symptoms;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.appColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 20,
      children: [
        if (photoUrls.isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [
              Row(
                spacing: 4,
                children: [
                  Text(l10n.casePhotosTitle, style: context.text.bodyMedium),
                  Container(
                    width: 24,
                    height: 24,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.secondaryLight,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${photoUrls.length}',
                      style: context.text.captionDefault.copyWith(
                        color: colors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              _PhotosMosaic(urls: photoUrls),
            ],
          ),
        if (symptoms.isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [
              Text(l10n.patientSymptomsTitle, style: context.text.bodyMedium),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: colors.secondaryLight,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: colors.primaryActive, width: 0.8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 12,
                  children: [
                    for (final item in symptoms)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 8,
                        children: [
                          Text(
                            item.question,
                            style: context.text.labelDefault,
                          ),
                          Text(
                            item.answer,
                            style: context.text.captionDefault.copyWith(
                              color: colors.info,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
      ],
    );
  }
}

/// Up to three photos: one large one and two stacked next to it.
class _PhotosMosaic extends StatelessWidget {
  const _PhotosMosaic({required this.urls});

  final List<String> urls;

  @override
  Widget build(BuildContext context) {
    final shown = urls.take(3).toList();

    return SizedBox(
      height: 226,
      child: switch (shown.length) {
        1 => NetworkPhoto(url: shown[0]),
        2 => Row(
          spacing: 16,
          children: [
            Expanded(child: NetworkPhoto(url: shown[0])),
            Expanded(child: NetworkPhoto(url: shown[1])),
          ],
        ),
        _ => Row(
          spacing: 16,
          children: [
            Expanded(flex: 203, child: NetworkPhoto(url: shown[0])),
            Expanded(
              flex: 171,
              child: Column(
                spacing: 16,
                children: [
                  Expanded(child: NetworkPhoto(url: shown[1])),
                  Expanded(child: NetworkPhoto(url: shown[2])),
                ],
              ),
            ),
          ],
        ),
      },
    );
  }
}
