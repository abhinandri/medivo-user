
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class PrescriptionScreen extends StatelessWidget {
  final String appointmentId;

  const PrescriptionScreen({
    super.key,
    required this.appointmentId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Prescription'),
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance
            .collection('prescriptions')
            .where('appointmentId', isEqualTo: appointmentId)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(
              child: Text('Could not load prescription.'),
            );
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final documents = snapshot.data?.docs ?? [];

          if (documents.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No prescription available yet.\nPlease check again later.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final prescriptions = [...documents]
            ..sort((a, b) {
              final aTime = a.data()['createdAt'] as Timestamp?;
              final bTime = b.data()['createdAt'] as Timestamp?;
              return (bTime?.millisecondsSinceEpoch ?? 0)
                  .compareTo(aTime?.millisecondsSinceEpoch ?? 0);
            });

          return ListView.separated(
            padding: const EdgeInsets.all(20),
            itemCount: prescriptions.length,
            separatorBuilder: (_, __) =>
                const SizedBox(height: 16),
            itemBuilder: (context, index) {
              final data = prescriptions[index].data();
              final notes = data['notes'] as String? ?? '';
              final fileUrl = data['fileUrl'] as String? ?? '';
              final fileName = data['fileName'] as String? ??
                  'Prescription file';
              final createdAt = data['createdAt'] as Timestamp?;

              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.description_outlined,
                            color: Colors.teal,
                            size: 28,
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Doctor Prescription',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (createdAt != null) ...[
                        const SizedBox(height: 10),
                        Text(
                          'Uploaded: ${DateFormat('dd MMM yyyy, hh:mm a').format(createdAt.toDate())}',
                        ),
                      ],
                      const SizedBox(height: 18),
                      const Text(
                        'Doctor’s Notes',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        notes.isEmpty
                            ? 'No additional notes.'
                            : notes,
                      ),
                      const SizedBox(height: 18),
                      OutlinedButton.icon(
                        onPressed: fileUrl.isEmpty
                            ? null
                            : () async {
                                final uri = Uri.tryParse(fileUrl);

                                if (uri == null ||
                                    uri.scheme != 'https') {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Invalid prescription URL.',
                                      ),
                                    ),
                                  );
                                  return;
                                }

                                final opened = await launchUrl(
                                  uri,
                                  mode: LaunchMode.externalApplication,
                                );

                                if (!opened && context.mounted) {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        'Could not open prescription.',
                                      ),
                                    ),
                                  );
                                }
                              },
                        icon: const Icon(Icons.open_in_new),
                        label: Text('Open $fileName'),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
