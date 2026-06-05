import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'core/theme/app_theme.dart';
import 'data/datasources/spend_local_datasource.dart';
import 'data/repositories/spend_repository_impl.dart';
import 'domain/usecases/get_spend_summary.dart';
import 'presentation/bloc/spend_bloc.dart';
import 'presentation/bloc/spend_event.dart';
import 'presentation/pages/spend_summary_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  runApp(const SpendApp());
}

class SpendApp extends StatelessWidget {
  const SpendApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ds = SpendLocalDatasource();
    final repo = SpendRepositoryImpl(ds);
    final usecase = GetSpendSummary(repo);

    return BlocProvider(
      create: (_) => SpendBloc(usecase, repo)..add(const LoadSpendSummary()),
      child: MaterialApp(
        title: 'Spend Summary',
        theme: AppTheme.dark,
        debugShowCheckedModeBanner: false,
        home: const SpendSummaryPage(),
      ),
    );
  }
}
