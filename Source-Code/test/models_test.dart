import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:responda/models/emergency_contact.dart';
import 'package:responda/models/legal_module.dart';
import 'package:responda/models/quiz_question.dart';
import 'package:responda/models/witness_step.dart';

void main() {
  test('LegalModule holds title, key points, and official reference', () {
    const module = LegalModule(
      title: 'Good Samaritan Protection',
      summary: 'Protects bystanders helping in good faith.',
      keyPoints: ['No forced personal details'],
      officialReference: 'MV Amendment Act, 2019 — Section 134A',
      icon: Icons.volunteer_activism_outlined,
      accent: Color(0xFFC62828),
    );
    expect(module.title, 'Good Samaritan Protection');
    expect(module.keyPoints.length, 1);
  });

  test('EmergencyContact holds name and dialable number', () {
    const contact = EmergencyContact(
      name: 'National Emergency',
      number: '112',
      description: 'All-in-one helpline',
      icon: Icons.emergency_rounded,
      accent: Color(0xFFC62828),
    );
    expect(contact.number, '112');
  });

  test('WitnessStep holds title and description', () {
    const step = WitnessStep(
      title: 'Ensure Safety',
      description: 'Park away from traffic.',
      icon: Icons.health_and_safety_outlined,
    );
    expect(step.title, 'Ensure Safety');
  });

  test('QuizQuestion holds valid correctIndex', () {
    const question = QuizQuestion(
      question: 'Sample?',
      options: ['A', 'B'],
      correctIndex: 0,
      explanation: 'A is correct.',
    );
    expect(question.options[question.correctIndex], 'A');
  });
}
