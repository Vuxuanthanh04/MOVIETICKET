import 'package:flutter/material.dart';
import '../../../domain/entities/movie.dart';
import '../../../../routes/app_router.dart';

class GetTicketsButton extends StatelessWidget {
  final MovieEntity movie;
  const GetTicketsButton({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [const Color.fromARGB(81, 0, 0, 0), Colors.black],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 15),
            backgroundColor: Colors.redAccent,
            foregroundColor: Colors.white,
            textStyle: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          onPressed: () {
            Navigator.pushNamed(context, AppRouter.schedule, arguments: movie);
          },
          child: const Text("Get Tickets"),
        ),
      ),
    );
  }
}
