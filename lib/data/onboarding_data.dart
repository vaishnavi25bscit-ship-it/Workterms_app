import 'package:flutter/material.dart';

/// Content for the three onboarding pages.
@immutable
class OnboardingPageData {
  const OnboardingPageData({
    required this.title,
    required this.description,
    required this.icon,
    required this.accent,
    required this.chips,
    required this.floatingIcons,
  });

  final String title;
  final String description;
  final IconData icon;
  final Color accent;
  final List<String> chips;
  final List<IconData> floatingIcons;
}

const List<OnboardingPageData> onboardingPages = <OnboardingPageData>[
  OnboardingPageData(
    title: 'Understand every work term',
    description: 'Decode contracts, salary structures, HR policies and workplace rules in plain language — with practical examples, no legal background needed.',
    icon: Icons.menu_book_rounded,
    accent: Color(0xFF1B4B8F),
    chips: <String>['130+ terms', 'Simple examples', 'Real scenarios'],
    floatingIcons: <IconData>[
      Icons.description_rounded,
      Icons.payments_rounded,
      Icons.search_rounded,
    ],
  ),
  OnboardingPageData(
    title: 'Know your rights at work',
    description: 'From wages, working hours and leave to safety and dignity, learn the protections that apply to you in India — and the right way to speak up.',
    icon: Icons.verified_user_rounded,
    accent: Color(0xFFD4AF37),
    chips: <String>['Employee rights', 'Indian labour law', 'Practical steps'],
    floatingIcons: <IconData>[
      Icons.balance_rounded,
      Icons.health_and_safety_rounded,
      Icons.gavel_rounded,
    ],
  ),
  OnboardingPageData(
    title: 'Know workplace responsibilities',
    description: 'See what every employer must get right — written contracts, timely wages, safe workplaces, anti-harassment policies and fair treatment for everyone.',
    icon: Icons.handshake_rounded,
    accent: Color(0xFF0F766E),
    chips: <String>['Employer duties', 'Safe workplaces', 'Fair treatment'],
    floatingIcons: <IconData>[
      Icons.apartment_rounded,
      Icons.health_and_safety_rounded,
      Icons.fact_check_rounded,
    ],
  ),
];
