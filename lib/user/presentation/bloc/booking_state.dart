// import 'package:equatable/equatable.dart';

// class BookingState extends Equatable {
//   final String? selectedDate;
//   final String? selectedTime;
//   final bool isLoading;
//   final bool isSuccess;
//   final String? errorMessage;

//   const BookingState({
//     this.selectedDate,
//     this.selectedTime,
//     this.isLoading = false,
//     this.isSuccess = false,
//     this.errorMessage,
//   });

//   BookingState copyWith({
//     String? selectedDate,
//     String? selectedTime,
//     bool? isLoading,
//     bool? isSuccess,
//     String? errorMessage,
//   }) {
//     return BookingState(
//       selectedDate: selectedDate ?? this.selectedDate,
//       selectedTime: selectedTime ?? this.selectedTime,
//       isLoading: isLoading ?? this.isLoading,
//       isSuccess: isSuccess ?? this.isSuccess,
//       errorMessage: errorMessage,
//     );
//   }

//   @override
//   List<Object?> get props =>
//       [selectedDate, selectedTime, isLoading, isSuccess, errorMessage];
// }
import 'package:equatable/equatable.dart';

class BookingState extends Equatable {

  final String? selectedDate;
  final String? selectedTime;

  final String? bookingId;

  final bool isLoading;
  final bool isSuccess;
  final String? errorMessage;


  const BookingState({
    this.selectedDate,
    this.selectedTime,
    this.bookingId,
    this.isLoading = false,
    this.isSuccess = false,
    this.errorMessage,
  });


  BookingState copyWith({
    String? selectedDate,
    String? selectedTime,
    String? bookingId,
    bool? isLoading,
    bool? isSuccess,
    String? errorMessage,
  }) {

    return BookingState(
      selectedDate: selectedDate ?? this.selectedDate,
      selectedTime: selectedTime ?? this.selectedTime,
      bookingId: bookingId ?? this.bookingId,
      isLoading: isLoading ?? this.isLoading,
      isSuccess: isSuccess ?? this.isSuccess,
      errorMessage: errorMessage,
    );
  }


  @override
  List<Object?> get props => [
    selectedDate,
    selectedTime,
    bookingId,
    isLoading,
    isSuccess,
    errorMessage,
  ];
}