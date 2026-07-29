import 'package:flutter/material.dart';

class Doctor {
  final String name;
  final String specialty;
  final double rating;
  final bool isOnline;

  const Doctor({
    required this.name,
    required this.specialty,
    required this.rating,
    required this.isOnline,
  });
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const List<Doctor> doctors = [
    Doctor(name: 'Dr. Ama Mensah',   specialty: 'General Practitioner', rating: 4.9, isOnline: true),
    Doctor(name: 'Dr. Kofi Asante',  specialty: 'Cardiologist',         rating: 4.8, isOnline: true),
    Doctor(name: 'Dr. Efua Boateng', specialty: 'Pediatrician',         rating: 4.7, isOnline: false),
    Doctor(name: 'Dr. Yaw Owusu',    specialty: 'Dermatologist',        rating: 4.6, isOnline: true),
    Doctor(name: 'Dr. Akosua Darko', specialty: 'Psychiatrist',         rating: 4.9, isOnline: false),
    Doctor(name: 'Dr. Kwame Mensah', specialty: 'Neurologist',          rating: 4.8, isOnline: true),
  ];

  @override
  Widget build(BuildContext context) {
    final email = ModalRoute.of(context)?.settings.arguments as String? ?? '';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Available doctors'),
        backgroundColor: const Color(0xFF1B5E4F),
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            tooltip: 'Profile',
            onPressed: () {
              Navigator.pushNamed(context, '/profile', arguments: email);
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context, '/login', (route) => false),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Text(
              'Tap a doctor to start a consultation',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: doctors.length,
              itemBuilder: (context, index) {
                final doctor = doctors[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    leading: CircleAvatar(
                      radius: 26,
                      backgroundColor: const Color(0xFFD0EAE5),
                      child: const Icon(Icons.person,
                          color: Color(0xFF1B5E4F), size: 30),
                    ),
                    title: Text(doctor.name,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(doctor.specialty),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.star,
                                size: 16, color: Colors.amber),
                            Text(' ${doctor.rating}'),
                            const SizedBox(width: 12),
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: doctor.isOnline
                                    ? Colors.green
                                    : Colors.grey,
                              ),
                            ),
                            Text(
                              doctor.isOnline ? ' Online' : ' Offline',
                              style: TextStyle(
                                fontSize: 12,
                                color: doctor.isOnline
                                    ? Colors.green
                                    : Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    trailing: const Icon(Icons.chat_bubble_outline,
                        color: Color(0xFF1B5E4F)),
                    onTap: () => Navigator.pushNamed(
                      context,
                      '/chat',
                      arguments: doctor,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}