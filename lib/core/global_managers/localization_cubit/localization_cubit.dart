import 'package:bloc/bloc.dart';
import 'package:donationist_app/core/config/app_constants.dart';
import 'package:donationist_app/core/services/cache_service.dart';
import 'package:meta/meta.dart';


class LocalizationCubit extends Cubit<String> {
  LocalizationCubit() : super('en');


  String currentAppLanguage='en';


  switchLanguage() async
  {
   if( CacheService().getString(key: AppConstants.currentAppLanguage)=='ar'||
       CacheService().getString(key: AppConstants.currentAppLanguage)==null)
     {
       currentAppLanguage='en';
       await CacheService().setString(key: AppConstants.currentAppLanguage ,value: 'en');
       emit('en');
     }
   else
     {
       currentAppLanguage='ar';
       await CacheService().setString(key: AppConstants.currentAppLanguage ,value: 'ar');
       emit('ar');
     }

  }



}
