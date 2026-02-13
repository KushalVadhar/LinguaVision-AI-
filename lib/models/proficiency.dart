class ProficiencyLevel {
  final String title;
  final String description;
  final List<String> examples;
  final String emoji;

  const ProficiencyLevel({
    required this.title,
    required this.description,
    required this.examples,
    required this.emoji,
  });
}

const List<ProficiencyLevel> proficiencyLevels = [
  ProficiencyLevel(
    title: 'Beginner',
    emoji: '🌱',
    description:
        'You are just starting to discover the sounds and basic structure. We\'ll focus on building your foundation with essential vocabulary.',
    examples: [
      'Greet people politely',
      'Count from 1 to 100',
      'Identify common objects',
    ],
  ),
  ProficiencyLevel(
    title: 'Intermediate',
    emoji: '🌿',
    description:
        'You have a solid grasp of the basics and can handle everyday situations. We\'ll help you bridge the gap to conversational fluency.',
    examples: [
      'Order food at a restaurant',
      'Describe your weekend',
      'Follow simple news stories',
    ],
  ),
  ProficiencyLevel(
    title: 'Advanced',
    emoji: '🌳',
    description:
        'You speak with ease and understand subtle nuances. We\'ll provide challenging dialogues to help you master professional contexts.',
    examples: [
      'Debate abstract topics',
      'Understand fast-paced movies',
      'Write professional emails',
    ],
  ),
];
