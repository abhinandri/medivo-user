import '../entities/booking_entity.dart';
import '../repositories/booking_repository.dart';

class CreateBooking {

  final BookingRepository repository;

  CreateBooking(this.repository);

  Future<String> call(BookingEntity booking) {
    return repository.createBookingWithSlotUpdate(booking);
  }
}
