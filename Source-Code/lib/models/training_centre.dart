class TrainingCentre {
  const TrainingCentre({
    required this.name,
    required this.location,
    required this.fee,
    required this.rating,
    required this.description,
    required this.isOnline,
    this.distance,
  });

  final String name;
  final String location;
  final String fee;
  final double rating;
  final String description;
  final bool isOnline;
  final String? distance;
}

const sampleTrainingCentres = <TrainingCentre>[
  TrainingCentre(
    name: 'Northstar Training Centre',
    location: 'Austin, TX',
    distance: '1.2 mi',
    fee: '\$240 / course',
    rating: 4.8,
    description: 'Small-group classes in design and technology.',
    isOnline: false,
  ),
  TrainingCentre(
    name: 'BrightPath Learning Hub',
    location: 'Austin, TX',
    distance: '3.4 mi',
    fee: '\$180 / course',
    rating: 4.7,
    description: 'Practical courses for communication and business skills.',
    isOnline: false,
  ),
  TrainingCentre(
    name: 'SkillWorks Academy',
    location: 'Austin, TX',
    distance: '5.1 mi',
    fee: '\$210 / course',
    rating: 4.9,
    description: 'Career-focused learning led by experienced instructors.',
    isOnline: false,
  ),
  TrainingCentre(
    name: 'SkillFlow Online Academy',
    location: 'Online - Worldwide',
    fee: '\$120 / course',
    rating: 4.9,
    description: 'Flexible, self-paced courses available from anywhere.',
    isOnline: true,
  ),
  TrainingCentre(
    name: 'OpenPath Virtual Campus',
    location: 'Online - Worldwide',
    fee: '\$95 / course',
    rating: 4.8,
    description: 'Live virtual workshops and guided learning paths.',
    isOnline: true,
  ),
];
