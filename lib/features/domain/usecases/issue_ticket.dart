import '../entities/ticket.dart';
import '../repositories/ticket_repository.dart';

class IssueTicket {
  final TicketRepository repository;
  IssueTicket(this.repository);

  Future<TicketEntity> call(String bookingId) =>
      repository.issueTicket(bookingId);
}
