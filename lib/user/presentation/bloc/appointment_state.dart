import 'package:equatable/equatable.dart';
import '../../domain/entities/appointment_entity.dart';


class AppointmentState extends Equatable {


  final bool isLoading;

  final List<AppointmentEntity> appointments;

  final String? errorMessage;



  const AppointmentState({

    this.isLoading = false,

    this.appointments = const [],

    this.errorMessage,

  });



  AppointmentState copyWith({

    bool? isLoading,

    List<AppointmentEntity>? appointments,

    String? errorMessage,

  }){

    return AppointmentState(

      isLoading: isLoading ?? this.isLoading,

      appointments: appointments ?? this.appointments,

      errorMessage: errorMessage,

    );

  }



  @override
  List<Object?> get props => [

    isLoading,

    appointments,

    errorMessage,

  ];

}