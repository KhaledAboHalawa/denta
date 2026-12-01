import 'package:denta/core/di/dependency_injection.dart';
import 'package:denta/core/l10n/app_localizations.dart';
import 'package:denta/core/widgets/custom_app_bar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/config/base_state/base_state.dart';
import '../cubit/request_case_cubit.dart';
import '../utils/request_case_navigation.dart';
import '../widgets/request_case_form.dart';

class RequestCaseScreen extends StatelessWidget {
  const RequestCaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocProvider(
      create: (_) =>
          getIt<RequestCaseCubit>()
            ..doIntent(const RequestCaseLoadCaseTypesEvent()),
      child: BlocListener<RequestCaseCubit, RequestCaseState>(
        listenWhen: (previous, current) =>
            previous.submitResponse != current.submitResponse,
        listener: (context, state) {
          if (state.submitResponse.isSuccess) {
            context.openRequestSubmitted();
          } else if (state.submitResponse.isError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.requestCaseSubmitFailed)),
            );
          }
        },
        child: Scaffold(
          appBar: CustomAppBar(title: l10n.requestNewCase),
          body: const SafeArea(
            child: SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.fromLTRB(20, 8, 20, 24),
              child: RequestCaseForm(),
            ),
          ),
        ),
      ),
    );
  }
}
