import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rick_morty_photocards/bloc/photocard/photocardEvents.dart';
import 'package:rick_morty_photocards/bloc/photocard/photocardStates.dart';

class photocardBloc extends Bloc<photocardEvent, photocardStates>{
  photocardBloc() : super(photocardLoading()){
    on<LoadPhotocard>((event, emit){
      emit(photocardLoaded());
    });
  }
}