import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user_app/user/domain/usecases/cancel_appointment.dart';

import '../../domain/usecases/get_user_appointments.dart';
import 'appointment_event.dart';
import 'appointment_state.dart';


class AppointmentBloc 
    extends Bloc<AppointmentEvent, AppointmentState> {


  final GetUserAppointments getUserAppointments;

  final CancelAppointment cancelAppointment;


  AppointmentBloc(
    this.getUserAppointments,
    this.cancelAppointment
  ) : super(const AppointmentState()) {


    on<FetchAppointmentsEvent>(
      _onFetchAppointments,
    );

    on<CancelAppointmentEvent>(
  _onCancelAppointment,
);

  }



  Future<void> _onFetchAppointments(
    FetchAppointmentsEvent event,
    Emitter<AppointmentState> emit,
  ) async {


    emit(
      state.copyWith(
        isLoading: true,
        errorMessage: null,
      ),
    );


    try {


      final appointments =
          await getUserAppointments();



      emit(
        state.copyWith(
          isLoading: false,
          appointments: appointments,
        ),
      );


    } catch(e) {


      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: e.toString(),
        ),
      );


    }


  }

  Future<void> _onCancelAppointment(
    CancelAppointmentEvent event,
    Emitter<AppointmentState> emit,
) async {


  try {


    await cancelAppointment(
      event.appointmentId,
    );


    add(
      const FetchAppointmentsEvent(),
    );


  } catch(e) {


    emit(
      state.copyWith(
        errorMessage: e.toString(),
      ),
    );


  }

}


}