import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'pages/appointment_detail_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, // usa tu firebase
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App de citas Médicas',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const MyHomepage(),
    );
  }
}

class MyHomepage extends StatelessWidget {
  const MyHomepage({super.key});

  // Función para probar conexión a Firestore
  Future<void> probarConexionFirestore() async {
    try {
      final snapshot =
          await FirebaseFirestore.instance.collection('DocApp').get();
      print(
        'Conexión exitosa, documentos encontrados: ${snapshot.docs.length}',
      );
    } catch (e) {
      print('Error al conectar con Firestore: $e');
    }
  }

  Future<void> _guardarCitasDemo(BuildContext context) async {
    // Lista de citas
    final List<Map<String, dynamic>> citas = [
      {
        'paciente': 'Erick Estrella',
        'motivo': 'Revisión general',
        'fecha': '2025-09-30',
      },
      {
        'paciente': 'Jessica Rodríguez',
        'motivo': 'Chequeo dental',
        'fecha': '2025-10-02',
      },
      {
        'paciente': 'Luis Pérez',
        'motivo': 'Examen de la vista',
        'fecha': '2025-10-05',
      },
      {
        'paciente': 'Ana López',
        'motivo': 'Control de presión',
        'fecha': '2025-10-07',
      },
      {
        'paciente': 'Carlos Hernández',
        'motivo': 'Dolor de espalda',
        'fecha': '2025-10-09',
      },
      {
        'paciente': 'María González',
        'motivo': 'Vacunación',
        'fecha': '2025-10-12',
      },
      {
        'paciente': 'José Ramírez',
        'motivo': 'Consulta cardiología',
        'fecha': '2025-10-15',
      },
      {
        'paciente': 'Fernanda Torres',
        'motivo': 'Chequeo embarazo',
        'fecha': '2025-10-18',
      },
      {
        'paciente': 'Ricardo Sánchez',
        'motivo': 'Dolor de rodilla',
        'fecha': '2025-10-20',
      },
      {
        'paciente': 'Claudia Martínez',
        'motivo': 'Consulta pediátrica',
        'fecha': '2025-10-22',
      },
      {
        'paciente': 'Andrés Jiménez',
        'motivo': 'Revisión auditiva',
        'fecha': '2025-10-25',
      },
      {
        'paciente': 'Jennifer Salas',
        'motivo': 'consulta ginecologica',
        'fecha': '2025-10-30',
      },
    ];

    // Guardar cada cita en Firestore
    for (var cita in citas) {
      await FirebaseFirestore.instance.collection('DocApp').add({
        ...cita,
        'creadoEn': FieldValue.serverTimestamp(),
      });
    }

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('¡11 citas guardadas en Firestore!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const exampleUserId = 'usuario_demo_123';
    const exampleAppointmentId = 'cita_demo_456';

    return Scaffold(
      appBar: AppBar(title: const Text('Inicio - Citas Médicas')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder:
                    (_) => const AppointmentDetailPage(
                      userId: exampleUserId,
                      appointmentId: exampleAppointmentId,
                    ),
              ),
            );
          },
          child: const Text('Ir a Detalle de Cita'),
        ),
      ),
    );
  }
}
