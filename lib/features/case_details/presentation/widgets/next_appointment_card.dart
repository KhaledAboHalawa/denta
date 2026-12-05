import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/theme/app_typography.dart';
import 'package:denta/core/widgets/appointment_card.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class NextAppointmentCard extends StatelessWidget {
  const NextAppointmentCard({
    super.key,
    required this.appointment,
    required this.address,
  });

  final DateTime appointment;
  final String address;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final locale = Localizations.localeOf(context).toString();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 16,
      children: [
        Text(l10n.nextAppointmentTitle, style: context.text.heading3),
        AppointmentCard(
          title: DateFormat.MMMEd(locale).add_jm().format(appointment),
          subtitle: address,
        ),
      ],
    );
  }
}
