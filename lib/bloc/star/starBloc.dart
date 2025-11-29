import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:rick_morty_photocards/bloc/star/starEvents.dart';
import 'package:rick_morty_photocards/bloc/star/starStates.dart';

class StarBloc extends Bloc<StarEvent, StarState>{
  late bool toggle = false;
  StarBloc() : super(StarColor(false)){
    on<Toggle>((event, emit){
      emit(StarColor(!toggle));
      toggle = !toggle;
    });
  }
}