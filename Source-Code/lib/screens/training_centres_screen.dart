import 'package:flutter/material.dart';

import '../models/training_centre.dart';
import '../widgets/training_centre_card.dart';
import 'training_centre_details_screen.dart';

class TrainingCentresScreen extends StatelessWidget {
  const TrainingCentresScreen({super.key});

  void _openCentre(BuildContext context, TrainingCentre centre) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TrainingCentreDetailsScreen(centre: centre),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final nearbyCentres = sampleTrainingCentres.where((centre) => !centre.isOnline);
    final onlineCentres = sampleTrainingCentres.where((centre) => centre.isOnline);

    return Scaffold(
      appBar: AppBar(title: const Text('Training centres')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Nearby centres',
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              for (final centre in nearbyCentres)
                TrainingCentreCard(
                  centre: centre,
                  onTap: () => _openCentre(context, centre),
                ),
              const SizedBox(height: 12),
              Text(
                'Online centres',
                style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              for (final centre in onlineCentres)
                TrainingCentreCard(
                  centre: centre,
                  onTap: () => _openCentre(context, centre),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
