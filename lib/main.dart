import 'package:donationist_app/core/common/bloc_observer.dart';
import 'package:donationist_app/core/services/cache_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/services/service_locator.dart';
import 'donation_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupServiceLocator();
  await CacheService().initCacheService();
  runApp(const DonationApp());
  Bloc.observer = DonationAppBlocObserver();
}
