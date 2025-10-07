import 'package:bloc/bloc.dart';
import 'package:donationist_app/core/config/app_constants.dart';
import 'package:donationist_app/core/services/cache_service.dart';


class ThemeCubit extends Cubit<int> {
  ThemeCubit() : super(0);


  int currentTheme=0;


  switchTheme() async
  {
    if(CacheService().getInt(key: AppConstants.currentAppTheme)==0||
        CacheService().getInt(key: AppConstants.currentAppTheme)==null)
      {
        currentTheme=1;
        await CacheService().setInt(key: AppConstants.currentAppTheme, value: 1);
        emit(1);
      }
    else
     {
          currentTheme=0;
          await CacheService().setInt(key: AppConstants.currentAppTheme, value: 0);
          emit(0);
     }

  }

}
