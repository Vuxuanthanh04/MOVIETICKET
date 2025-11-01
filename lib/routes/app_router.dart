import 'package:flutter/material.dart';
import 'package:tickets/features/domain/entities/booking.dart';
import 'package:tickets/features/domain/entities/movie.dart';
import 'package:tickets/features/domain/entities/schedule.dart';
import 'package:tickets/features/domain/entities/ticket.dart';
import 'package:tickets/features/presentation/payments/ui/payment_page.dart';
import 'package:tickets/features/presentation/schedule/ui/schedule_screen.dart';
import 'package:tickets/features/presentation/seat_selection/ui/seat_selection_page.dart';
import 'package:tickets/features/presentation/ticket/ui/ticket_detail.dart';
import 'package:tickets/features/presentation/ticket/ui/ticket_screen.dart';
import '../features/presentation/auth/UI/login_page.dart';
import '../features/presentation/auth/UI/register_page.dart';
import '../features/presentation/home/ui/home_page.dart';
import '../features/presentation/movie/ui/movie_detail.dart';

class AppRouter {
  // Authentication
  static const String login = '/login';
  static const String register = '/register';

  // Main Flow
  static const String home = '/home';
  static const String movieDetail = '/movie-detail';
  static const String schedule = '/schedule';
  static const String seatSelection = '/seat-selection';
  static const String payment = '/payment';

  // User Profile / Post-Booking
  static const String myTickets = '/my-tickets';
  static const String ticketDetail = '/ticket-detail';
      
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterPage());
      case home:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case movieDetail:
        final movie = settings.arguments as MovieEntity;
        return MaterialPageRoute(builder: (_) => MovieDetailPage(movie: movie));
    case schedule:
        final movie = settings.arguments as MovieEntity;
        return MaterialPageRoute(builder: (_) => SchedulePage(movie: movie));
    case seatSelection:
        final schedule = settings.arguments as ScheduleEntity;
        return MaterialPageRoute(builder: (_) => SeatSelectionPage(schedule: schedule));
    case payment:
        final booking = settings.arguments as BookingEntity;
        return MaterialPageRoute(builder: (_) => PaymentPage(booking: booking));
    case myTickets:
        return MaterialPageRoute(builder: (_) => const MyTicketsPage());
    case ticketDetail:
        final ticket = settings.arguments as TicketEntity;
        return MaterialPageRoute(builder: (_) => TicketDetailPage(ticket: ticket));
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Route không tồn tại'))),
        );
    }
  }
}
