import '../entities/ticket.dart';

abstract class TicketRepository {
  Future<TicketEntity> issueTicket(String bookingId);
  Future<TicketEntity?> getTicketById(String id);
}
