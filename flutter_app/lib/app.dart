
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/config/app_theme.dart';
import 'core/providers/app_providers.dart';
import 'router/app_router.dart';

class MaterialiqApp extends ConsumerStatefulWidget {
  const MaterialiqApp({super.key});

  @override
  ConsumerState<MaterialiqApp> createState() => _MaterialiqAppState();
}

class _MaterialiqAppState extends ConsumerState<MaterialiqApp> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      ref.read(outboxDispatcherProvider).dispatchDue().catchError((error) {
  debugPrint('MATERIALIQ outbox dispatch failed: $error');
  return 0;
	});
    });
  }

  @override
  Widget build(BuildContext context) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'MATERIALIQ',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      routerConfig: router,
    );
  }
}
