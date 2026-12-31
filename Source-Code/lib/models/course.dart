import 'package:flutter/material.dart';

class Course {
  const Course({
    required this.title,
    required this.category,
    required this.lessonCount,
    required this.level,
    required this.icon,
    required this.fee,
    required this.duration,
    required this.rating,
    required this.eligibility,
    required this.description,
  });

  final String title;
  final String category;
  final int lessonCount;
  final String level;
  final IconData icon;
  final String fee;
  final String duration;
  final double rating;
  final String eligibility;
  final String description;
}

const sampleCourses = <Course>[
  Course(
    title: 'Foundations of UI Design',
    category: 'Design',
    lessonCount: 8,
    level: 'Beginner',
    icon: Icons.draw_outlined,
    fee: '\$120 / course',
    duration: '4 weeks',
    rating: 4.8,
    eligibility: 'No prior design experience required.',
    description: 'Learn the fundamentals of layout, color, and visual hierarchy.',
  ),
  Course(
    title: 'Flutter for Beginners',
    category: 'Technology',
    lessonCount: 12,
    level: 'Beginner',
    icon: Icons.code_rounded,
    fee: '\$180 / course',
    duration: '6 weeks',
    rating: 4.9,
    eligibility: 'Basic computer skills; no coding experience needed.',
    description: 'Build your first mobile interfaces with Flutter and Dart.',
  ),
  Course(
    title: 'Confident Communication',
    category: 'Communication',
    lessonCount: 6,
    level: 'All levels',
    icon: Icons.forum_outlined,
    fee: '\$90 / course',
    duration: '3 weeks',
    rating: 4.7,
    eligibility: 'Open to all learners.',
    description: 'Practice clear, confident communication in everyday settings.',
  ),
  Course(
    title: 'Mindful Wellbeing',
    category: 'Wellbeing',
    lessonCount: 5,
    level: 'Beginner',
    icon: Icons.spa_outlined,
    fee: '\$75 / course',
    duration: '2 weeks',
    rating: 4.8,
    eligibility: 'Open to all learners.',
    description: 'Explore simple habits for focus, balance, and wellbeing.',
  ),
  Course(
    title: 'Business Essentials',
    category: 'Business',
    lessonCount: 10,
    level: 'Intermediate',
    icon: Icons.business_center_outlined,
    fee: '\$160 / course',
    duration: '5 weeks',
    rating: 4.6,
    eligibility: 'Basic workplace experience is recommended.',
    description: 'Build practical skills in planning, teamwork, and leadership.',
  ),
  Course(
    title: 'Personal Finance Basics',
    category: 'Finance',
    lessonCount: 7,
    level: 'Beginner',
    icon: Icons.account_balance_wallet_outlined,
    fee: '\$110 / course',
    duration: '4 weeks',
    rating: 4.9,
    eligibility: 'Open to all learners.',
    description: 'Get started with budgeting, saving, and everyday finances.',
  ),
];
