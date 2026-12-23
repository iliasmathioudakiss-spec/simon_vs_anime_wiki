import 'package:flutter/material.dart';

class WikiCategory {
  const WikiCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
}

const wikiCategories = <WikiCategory>[
  WikiCategory(
    id: 'characters',
    title: 'Χαρακτήρες',
    subtitle: 'Ήρωες, αντίπαλοι και σύμμαχοι',
    icon: Icons.people_alt_outlined,
  ),
  WikiCategory(
    id: 'factions',
    title: 'Φατρίες',
    subtitle: 'Ομάδες και οργανισμοί',
    icon: Icons.groups_outlined,
  ),
  WikiCategory(
    id: 'abilities',
    title: 'Δυνάμεις',
    subtitle: 'Ικανότητες, τεχνικές και πρωτόκολλα',
    icon: Icons.auto_awesome_outlined,
  ),
  WikiCategory(
    id: 'items',
    title: 'Αντικείμενα',
    subtitle: 'Όπλα, artifacts και σύμβολα',
    icon: Icons.inventory_2_outlined,
  ),
  WikiCategory(
    id: 'locations',
    title: 'Τοποθεσίες',
    subtitle: 'Μέρη, realms και πεδία μάχης',
    icon: Icons.location_on_outlined,
  ),
  WikiCategory(
    id: 'events',
    title: 'Timeline',
    subtitle: 'Κεφάλαια και σημαντικά γεγονότα',
    icon: Icons.timeline_outlined,
  ),
];
