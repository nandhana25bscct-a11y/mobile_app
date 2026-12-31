class TrainingCentre {
  const TrainingCentre({
    required this.name,
    required this.location,
    required this.address,
    required this.phone,
    required this.email,
    required this.fee,
    required this.rating,
    required this.description,
    required this.isOnline,
    required this.feeAmount,
    required this.categories,
    this.distance,
  });

  final String name;
  final String location;
  final String address;
  final String phone;
  final String email;
  final String fee;
  final double rating;
  final String description;
  final bool isOnline;
  final int feeAmount;
  final List<String> categories;
  final String? distance;
}

const sampleTrainingCentres = <TrainingCentre>[
  TrainingCentre(
    name: 'Northstar Training Centre',
    location: 'Austin, TX',
    address: '1200 Learning Way, Austin, TX 78701',
    phone: '+1 (512) 555-0142',
    email: 'hello@northstar.example',
    distance: '1.2 mi',
    fee: '\$240 / course',
    feeAmount: 240,
    rating: 4.8,
    description: 'Small-group classes in design and technology.',
    isOnline: false,
    categories: ['Design', 'Technology'],
  ),
  TrainingCentre(
    name: 'BrightPath Learning Hub',
    location: 'Austin, TX',
    address: '250 Congress Avenue, Austin, TX 78701',
    phone: '+1 (512) 555-0168',
    email: 'contact@brightpath.example',
    distance: '3.4 mi',
    fee: '\$180 / course',
    feeAmount: 180,
    rating: 4.7,
    description: 'Practical courses for communication and business skills.',
    isOnline: false,
    categories: ['Communication', 'Business'],
  ),
  TrainingCentre(
    name: 'SkillWorks Academy',
    location: 'Austin, TX',
    address: '810 West 5th Street, Austin, TX 78703',
    phone: '+1 (512) 555-0116',
    email: 'info@skillworks.example',
    distance: '5.1 mi',
    fee: '\$210 / course',
    feeAmount: 210,
    rating: 4.9,
    description: 'Career-focused learning led by experienced instructors.',
    isOnline: false,
    categories: ['Business', 'Technology'],
  ),
  TrainingCentre(
    name: 'SkillFlow Online Academy',
    location: 'Online - Worldwide',
    address: 'Online courses; no physical campus',
    phone: '+1 (800) 555-0125',
    email: 'support@skillflowonline.example',
    fee: '\$120 / course',
    feeAmount: 120,
    rating: 4.9,
    description: 'Flexible, self-paced courses available from anywhere.',
    isOnline: true,
    categories: ['Design', 'Technology', 'Communication'],
  ),
  TrainingCentre(
    name: 'OpenPath Virtual Campus',
    location: 'Online - Worldwide',
    address: 'Online courses; no physical campus',
    phone: '+1 (800) 555-0184',
    email: 'hello@openpathvirtual.example',
    fee: '\$95 / course',
    feeAmount: 95,
    rating: 4.8,
    description: 'Live virtual workshops and guided learning paths.',
    isOnline: true,
    categories: ['Finance', 'Wellbeing'],
  ),
];
