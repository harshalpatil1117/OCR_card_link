import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/models/contact_model.dart';
import '../widget/result_card.dart';

class ExtractedCardDetailsScreen extends StatelessWidget {
  final ContactModel contact;
  const ExtractedCardDetailsScreen({super.key,required this.contact});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
     appBar: AppBar(
      // backgroundColor: Colors.white,
      elevation: 0.5,
      title: const Text(
        'Extracted Card Details',
        style: TextStyle(
          color: Color(0xFF1976D2),
          fontWeight: FontWeight.w700,
        ),
      ),
      centerTitle: false,
    ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ResultCard(label: 'Name', value: contact.name ?? '-', icon: Icons.person),
              ResultCard(
                label: 'Company',
                value: contact.company ?? '-',
                icon: Icons.business,
              ),
              ResultCard(
                label: 'Designation',
                value: contact.designation ?? '-',
                icon: Icons.badge,
              ),
              ResultCard(label: 'Phone', value: contact.phone ?? '-', icon: Icons.phone),
              ResultCard(label: 'Email', value: contact.email ?? '-', icon: Icons.email),
              ResultCard(
                label: 'Website',
                value: contact.website ?? '-',
                icon: Icons.language,
              ),
              ResultCard(
                label: 'Address',
                value: contact.address ?? '-',
                icon: Icons.location_on,
              ),

              ResultCard(
                label: 'View LinkedIn Profile',
                value: contact.name ?? '-',
                icon: Icons.link,
                onTap: () async {
                  final url =  contact.linkedin;
                  if (await canLaunchUrl(Uri.parse(url))) {
                    await launchUrl(
                      Uri.parse(url),
                      mode: LaunchMode.externalApplication,
                    );
                  }
                },
              ),
              const SizedBox(height: 12),
              if (contact.email.isNotEmpty)
                OutlinedButton.icon(
                  onPressed: () => launchUrl(Uri.parse('mailto:${contact.email}')),
                  icon: const Icon(Icons.send),
                  label: const Text('Email'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
