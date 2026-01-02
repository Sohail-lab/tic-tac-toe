import 'package:get_it/get_it.dart';
import 'package:tic_tac_toe/services/sound_service.dart';

GetIt locator =  GetIt.instance;

void setupLocator() {
  locator.registerSingleton(SoundService());
}
