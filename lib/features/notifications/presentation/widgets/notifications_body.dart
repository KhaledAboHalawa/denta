import 'package:denta/core/widgets/custom_app_bar.dart';
import 'package:denta/core/widgets/underline_tab_bar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/config/base_state/base_state.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../domain/entities/notification_entity.dart';
import '../bloc/notifications_bloc.dart';
import 'notification_empty_state.dart';
import 'notification_section_header.dart';
import 'notification_swipe_tile.dart';
import 'notification_tile.dart';
import 'notifications_skeleton.dart';

class NotificationsBody extends StatelessWidget {
  const NotificationsBody({super.key, this.onNotificationTap});

  final ValueChanged<NotificationEntity>? onNotificationTap;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationsCubit, NotificationsState>(
      builder: (context, state) {
        final l10n = AppLocalizations.of(context)!;
        final colors = context.appColors;
        final cubit = context.read<NotificationsCubit>();
        final category = state.selectedCategory;
        final allItems = state.response.data ?? const <NotificationEntity>[];
        final items = allItems
            .where((item) => item.category == category)
            .toList();
        final today = items.where((item) => item.isToday).toList();
        final earlier = items.where((item) => !item.isToday).toList();

        return Column(
          children: [
            CustomAppBar(title: l10n.notificationsTitle),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: UnderlineTabBar(
                labels: [
                  l10n.notificationsCasesTab,
                  l10n.notificationsMarketplaceTab,
                ],
                selectedIndex: category == NotificationCategory.cases ? 0 : 1,
                onChanged: (index) => cubit.doIntent(
                  SelectNotificationCategoryEvent(
                    index == 0
                        ? NotificationCategory.cases
                        : NotificationCategory.marketplace,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: state.response.isLoading
                  ? const NotificationsSkeleton()
                  : state.response.isError
                  ? Center(
                      child: Text(
                        state.response.error ?? l10n.notificationsEmpty,
                        style: context.text.bodyMedium.copyWith(
                          color: colors.info,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    )
                  : items.isEmpty
                  ? const NotificationEmptyState()
                  : ListView(
                      padding: EdgeInsets.only(
                        bottom: MediaQuery.of(context).padding.bottom,
                      ),
                      children: [
                        if (today.isNotEmpty) ...[
                          NotificationSectionHeader(
                            title: l10n.notificationsToday,
                            action: l10n.notificationsMarkAllRead,
                            onTap: () => cubit.doIntent(
                              MarkAllNotificationsAsReadEvent(
                                category: category,
                                isToday: true,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          ...today.map(
                            (item) => NotificationSwipeTile(
                              key: ValueKey(item.id),
                              onDelete: () => cubit.doIntent(
                                DeleteNotificationEvent(item.id),
                              ),
                              child: NotificationTile(
                                notification: item,
                                onTap: () =>
                                    _handleNotificationTap(cubit, item),
                              ),
                            ),
                          ),
                        ],
                        if (today.isNotEmpty && earlier.isNotEmpty)
                          const SizedBox(height: 12),
                        if (earlier.isNotEmpty) ...[
                          NotificationSectionHeader(
                            title: l10n.notificationsEarlier,
                            action: l10n.notificationsMarkAllRead,
                            onTap: () => cubit.doIntent(
                              MarkAllNotificationsAsReadEvent(
                                category: category,
                                isToday: false,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          ...earlier.map(
                            (item) => NotificationSwipeTile(
                              key: ValueKey(item.id),
                              onDelete: () => cubit.doIntent(
                                DeleteNotificationEvent(item.id),
                              ),
                              child: NotificationTile(
                                notification: item,
                                onTap: () =>
                                    _handleNotificationTap(cubit, item),
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 24),
                      ],
                    ),
            ),
          ],
        );
      },
    );
  }

  void _handleNotificationTap(
    NotificationsCubit cubit,
    NotificationEntity notification,
  ) {
    cubit.doIntent(MarkNotificationAsReadEvent(notification.id));
    // Navigation is intentionally injected: the project currently has no
    // case/appointment/marketplace detail routes to navigate to yet.
    onNotificationTap?.call(notification);
  }
}
