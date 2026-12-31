import 'package:flutter/material.dart';

import '../models/training_centre.dart';
import '../services/training_centre_reviews_store.dart';
import '../widgets/training_centre_card.dart';
import 'training_centre_details_screen.dart';

class TrainingCentresScreen extends StatefulWidget {
  const TrainingCentresScreen({
    super.key,
    required this.centreReviews,
  });

  final TrainingCentreReviewsStore centreReviews;

  @override
  State<TrainingCentresScreen> createState() => _TrainingCentresScreenState();
}

class _TrainingCentresScreenState extends State<TrainingCentresScreen> {
  static const _categories = [
    'All categories',
    'Business',
    'Communication',
    'Design',
    'Finance',
    'Technology',
    'Wellbeing',
  ];
  static const _locations = ['All locations', 'Austin, TX', 'Online'];
  static const _budgets = ['Any budget', 'Under \$100', '\$100 - \$200', 'Over \$200'];

  String _selectedCategory = 'All categories';
  String _selectedLocation = 'All locations';
  String _selectedBudget = 'Any budget';

  List<TrainingCentre> get _filteredCentres {
    return sampleTrainingCentres.where((centre) {
      final location = centre.isOnline ? 'Online' : centre.location;
      final matchesCategory = _selectedCategory == 'All categories' ||
          centre.categories.contains(_selectedCategory);
      final matchesLocation = _selectedLocation == 'All locations' ||
          location == _selectedLocation;

      return matchesCategory && matchesLocation && _matchesBudget(centre);
    }).toList();
  }

  bool _matchesBudget(TrainingCentre centre) {
    switch (_selectedBudget) {
      case 'Under \$100':
        return centre.feeAmount < 100;
      case '\$100 - \$200':
        return centre.feeAmount >= 100 && centre.feeAmount <= 200;
      case 'Over \$200':
        return centre.feeAmount > 200;
      default:
        return true;
    }
  }

  Widget _buildDropdown({
    required String keyName,
    required String label,
    required String value,
    required List<String> options,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      key: ValueKey(keyName),
      initialValue: value,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),
      items: [
        for (final option in options)
          DropdownMenuItem(value: option, child: Text(option)),
      ],
      onChanged: onChanged,
    );
  }

  void _openCentre(BuildContext context, TrainingCentre centre) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => TrainingCentreDetailsScreen(
          centre: centre,
          reviews: widget.centreReviews,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filteredCentres = _filteredCentres;
    final nearbyCentres = filteredCentres.where((centre) => !centre.isOnline);
    final onlineCentres = filteredCentres.where((centre) => centre.isOnline);
    final resultCount = filteredCentres.length == 1
        ? '1 centre found'
        : '${filteredCentres.length} centres found';

    return Scaffold(
      appBar: AppBar(title: const Text('Training centres')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Filter centres',
                        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 16),
                      _buildDropdown(
                        keyName: 'centre_category_filter',
                        label: 'Course category',
                        value: _selectedCategory,
                        options: _categories,
                        onChanged: (value) => setState(() {
                          _selectedCategory = value ?? 'All categories';
                        }),
                      ),
                      const SizedBox(height: 12),
                      _buildDropdown(
                        keyName: 'centre_location_filter',
                        label: 'Location',
                        value: _selectedLocation,
                        options: _locations,
                        onChanged: (value) => setState(() {
                          _selectedLocation = value ?? 'All locations';
                        }),
                      ),
                      const SizedBox(height: 12),
                      _buildDropdown(
                        keyName: 'centre_budget_filter',
                        label: 'Budget',
                        value: _selectedBudget,
                        options: _budgets,
                        onChanged: (value) => setState(() {
                          _selectedBudget = value ?? 'Any budget';
                        }),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                resultCount,
                style: theme.textTheme.bodyMedium,
              ),
              if (filteredCentres.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 36),
                  child: Center(child: Text('No training centres match these filters.')),
                )
              else ...[
                if (nearbyCentres.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    'Nearby centres',
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  for (final centre in nearbyCentres)
                    TrainingCentreCard(
                      centre: centre,
                      reviews: widget.centreReviews,
                      onTap: () => _openCentre(context, centre),
                    ),
                ],
                if (onlineCentres.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    'Online centres',
                    style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  for (final centre in onlineCentres)
                    TrainingCentreCard(
                      centre: centre,
                      reviews: widget.centreReviews,
                      onTap: () => _openCentre(context, centre),
                    ),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}
