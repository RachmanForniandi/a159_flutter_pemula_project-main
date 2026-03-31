import 'package:flutter/material.dart';

import '../model/google_office.dart';

class DetailPage extends StatelessWidget {
  final GoogleOffice googleOffice;
  final String? googleOfficeId;

  DetailPage({super.key, GoogleOffice? googleOffice, this.googleOfficeId})
    : googleOffice =
          googleOffice ??
          listOfGoogleOffice.firstWhere(
            (element) => element.id == googleOfficeId,
          );
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('DetailPage'),
      ),
      // TODO 2: change the widget below and add the selected Google office details
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 8,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  googleOffice.image,
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // 👇 lanjut konten lain
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                googleOffice.name,
                style: const TextStyle(fontSize: 20),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text("Address: ${googleOffice.address}"),
            ),

            const SizedBox(height: 8),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text("Region: ${googleOffice.region}"),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text("Phone: ${googleOffice.phone}"),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text("Latitude: ${googleOffice.lat}"),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text("Longitude: ${googleOffice.lng}"),
            ),

            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
