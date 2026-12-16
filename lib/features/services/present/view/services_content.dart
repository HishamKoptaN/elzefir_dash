import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../domain/service_entity.dart';
import '../blocs/services_cubit.dart';
import '../blocs/services_state.dart';
import '../form/service_form.dart';
import '../services_feedback.dart';
import '../widgets/service_card.dart';

class ServicesContent extends StatelessWidget {
  const ServicesContent({super.key});

  Future<void> _openForm(BuildContext context, [ServiceEntity? service]) async {
    final cubit = context.read<ServicesCubit>();
    final result = await showDialog<ServiceEntity>(
      context: context,
      builder: (_) =>
          ServiceForm(service: service, nextOrder: cubit.state.services.length),
    );
    if (result == null || !context.mounted) return;
    await context.guardServiceAction(cubit.save(result));
  }

  Future<void> _delete(BuildContext context, ServiceEntity service) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('حذف الخدمة'),
        content: Text('حذف ${service.name} نهائياً؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('حذف'),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;
    await context.guardServiceAction(
      context.read<ServicesCubit>().delete(service.id),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<ServicesCubit>().state;
    // العنوان داخل نفس التمرير كـ sliver، فيتلاشى مع التمرير وتأخذ
    // القائمة المساحة الكاملة بدلاً من حجز صف العنوان ثابتاً أعلى الشاشة.
    return Padding(
      padding: .all(16.r),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Row(
              children: [
                const Expanded(child: Text('خدمات التسوية')),
                FilledButton.icon(
                  onPressed: () => _openForm(context),
                  icon: const Icon(Icons.add),
                  label: const Text('إضافة خدمة'),
                ),
              ],
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          if (state.status == ServicesStatus.loading)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: Center(child: CircularProgressIndicator()),
            )
          else if (state.status == ServicesStatus.failure)
            SliverToBoxAdapter(
              child: Text('تعذر تحميل الخدمات: ${state.error}'),
            )
          else if (state.services.isEmpty)
            const SliverToBoxAdapter(child: Text('لا توجد خدمات بعد'))
          else
            _list(context, state.services),
        ],
      ),
    );
  }

  Widget _list(BuildContext context, List<ServiceEntity> services) {
    return SliverList.builder(
      itemCount: services.length,
      itemBuilder: (context, index) {
        final service = services[index];
        return ServiceCard(
          service: service,
          canMoveUp: index != 0,
          canMoveDown: index != services.length - 1,
          onMoveUp: () => context.read<ServicesCubit>().move(service.id, -1),
          onMoveDown: () => context.read<ServicesCubit>().move(service.id, 1),
          onEdit: () => _openForm(context, service),
          onDelete: () => _delete(context, service),
          onAvailableChanged: (v) =>
              context.read<ServicesCubit>().setAvailable(service.id, v),
        );
      },
    );
  }
}
