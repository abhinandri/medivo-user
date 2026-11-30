import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:user_app/user/domain/entities/booking_entity.dart';
import 'package:user_app/user/domain/usecases/create_booking.dart';
import 'package:user_app/user/domain/usecases/make_payment.dart';
import 'package:user_app/user/domain/usecases/reschedule_appointment.dart';

import 'booking_event.dart';
import 'booking_state.dart';

class BookingBloc extends Bloc<BookingEvent, BookingState> {
  final CreateBooking createBooking;
  final MakePayment makePayment;
final RescheduleAppointment rescheduleAppointment;
  BookingBloc(this.createBooking, this.makePayment,  this.rescheduleAppointment,
)
    : super(const BookingState()) {
    on<SelectDateEvent>(_onSelectDate);
    on<SelectTimeEvent>(_onSelectTime);
    on<ConfirmBookingEvent>(_onConfirmBooking);
    on<RescheduleBookingEvent>(_onRescheduleBooking);

  }

  void _onSelectDate(SelectDateEvent event, Emitter<BookingState> emit) {
    emit(state.copyWith(selectedDate: event.date, selectedTime: null));
  }

  void _onSelectTime(SelectTimeEvent event, Emitter<BookingState> emit) {
    emit(state.copyWith(selectedTime: event.time));
  }

  Future<void> _onConfirmBooking(
    ConfirmBookingEvent event,
    Emitter<BookingState> emit,
  ) async {
    if (state.selectedDate == null || state.selectedTime == null) {
      emit(state.copyWith(errorMessage: "Please select date and time"));
      return;
    }

    emit(state.copyWith(isLoading: true, errorMessage: null, isSuccess: false));

    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;

      if (userId == null) {
        throw Exception("User not logged in");
      }

     await makePayment.call(
          doctorId: event.doctorId,
        );
      print("Doctor Fee: ${event.amount}");

      final booking = BookingEntity(
        bookingId: '',
        doctorId: event.doctorId,
        doctorName: event.doctorName,
        doctorImage: event.doctorImage,
        specialization: event.specialization,
        userId: userId,
        date: event.date,
        time: event.time,
        amount: event.amount,
        status: 'confirmed',
        createdAt: DateTime.now(),
      );


      final bookingId = await createBooking(booking);
      emit(state.copyWith(isLoading: false, isSuccess: true,bookingId: bookingId));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  Future<void> _onRescheduleBooking(
  RescheduleBookingEvent event,
  Emitter<BookingState> emit,
) async {
  emit(state.copyWith(
    isLoading: true,
    isSuccess: false,
    errorMessage: null,
  ));

  try {
    await rescheduleAppointment.call(
      appointmentId: event.appointmentId,
      date: event.date,
      time: event.time,
    );

    emit(state.copyWith(
      isLoading: false,
      isSuccess: true,
      bookingId: event.appointmentId,
    ));
  } catch (e) {
    emit(state.copyWith(
      isLoading: false,
      errorMessage: e.toString(),
    ));
  }
}

  void _onResetBooking(ResetBookingEvent event, Emitter<BookingState> emit) {
    emit(state.copyWith(isSuccess: false, errorMessage: null));
  }


}
