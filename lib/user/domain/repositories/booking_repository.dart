import 'package:user_app/user/domain/entities/booking_entity.dart';

abstract class BookingRepository {
  Future<String> createBookingWithSlotUpdate(BookingEntity booking);
}
