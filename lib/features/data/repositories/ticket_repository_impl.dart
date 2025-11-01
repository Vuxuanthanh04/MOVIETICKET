import '../../domain/entities/ticket.dart';
import '../../domain/repositories/ticket_repository.dart';
import '../datasources/firebase_ticket_datasource.dart';

class TicketRepositoryImpl implements TicketRepository {
  final FirebaseTicketDatasource
  datasource; 
  TicketRepositoryImpl(this.datasource);

  @override
  Future<TicketEntity> issueTicket(String bookingId) async {
    final ticketModel = await datasource.issueTicket(bookingId);
    return ticketModel.toEntity();
  }

  @override
  Future<TicketEntity?> getTicketById(String id) async {
    final ticketModel = await datasource.getTicketById(id);
    return ticketModel?.toEntity();
  }
}
