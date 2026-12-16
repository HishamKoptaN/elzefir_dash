import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/firestore_services_repo.dart';
import '../blocs/services_cubit.dart';
import 'services_content.dart';

class ServicesView extends StatelessWidget {
  const ServicesView({super.key});
  static const String routeName = 'services';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ServicesCubit(FirestoreServicesRepo())..init(),
      child: const ServicesContent(),
    );
  }
}
