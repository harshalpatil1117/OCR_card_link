import 'dart:io';
import 'package:cardlink_app/screen/extracted_card_details_screen.dart';
import 'package:cardlink_app/widget/result_card.dart';
import 'package:cardlink_app/widget/shimmer_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/models/contact_model.dart';
import '../core/services/providers.dart';

class CardScanScreen extends ConsumerWidget {
  const CardScanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ocrState = ref.watch(ocrControllerProvider);

    return Scaffold(
      appBar: AppBar(
        elevation: 0.5,
        title: const Text(
          'CardLink — Card Scan',
          style: TextStyle(
            color: Color(0xFF1976D2),
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _Uploader(
              onPick: (file) async =>
                  ref.read(ocrControllerProvider.notifier).runOcr(file),
            ),
            const SizedBox(height: 16),
            ocrState.when(
              data: (contact) {
                if (contact == null) {
                  return const _EmptyState();
                }
                return const _ResultList();
              },
              loading: () => const ShimmerLoader(),
              error: (err, _) => _ErrorState(
                message: err.toString(),
                onClear: () =>
                    ref.read(ocrControllerProvider.notifier).reset(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Uploader extends ConsumerWidget {
  final Future<void> Function(File file) onPick;
  const _Uploader({required this.onPick});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final picker = ref.read(imagePickerProvider);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            const Icon(Icons.credit_card, size: 36, color: Color(0xFF1976D2)),
            const SizedBox(height: 12),
            const Text(
              'Upload a business card from gallery or use your camera.\nWe’ll extract Name, Company, Phone & Email.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF495057)),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FilledButton(
                  onPressed: () async {
                    final image = await picker.pickImageFromCamera();
                    if (image != null) await onPick(File(image.path));
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF1976D2),
                  ),
                  child: const Text('Camera'),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  onPressed: () async {
                    final image = await picker.pickImageFromGallery();
                    if (image != null) await onPick(File(image.path));
                  },
                  child: const Text('Gallery'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ResultList extends ConsumerWidget {
  const _ResultList();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final contactsAsync = ref.watch(allContactsProvider);

    return contactsAsync.when(
      data: (contacts) {
        if (contacts.isEmpty) return const _EmptyState();

        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: contacts.length,
          itemBuilder: (context, index) {
            final contact = contacts[index];
            print('ccccc ${contact.linkedin}');
            return ResultCard(
              label: 'Name',
              value: contact.name,
              icon: Icons.person,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ExtractedCardDetailsScreen(contact: contact),
                  ),
                );
              },
            );
          },
        );
      },
      loading: () => const ShimmerLoader(),
      error: (err, _) => _ErrorState(
        message: err.toString(),
        onClear: () => ref.refresh(allContactsProvider),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'No card scanned yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: Color(0xFF212529),
              ),
            ),
            SizedBox(height: 6),
            Text(
              'Upload a business card image to extract details.',
              style: TextStyle(color: Color(0xFF6C757D)),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onClear;
  const _ErrorState({required this.message, required this.onClear});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/offline.png',
                height: 120,
              ),
              const SizedBox(height: 12),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.black87,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: onClear,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1976D2),
                  minimumSize: const Size.fromHeight(50),
                ),
                child: const Text(
                  "Try Again",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
