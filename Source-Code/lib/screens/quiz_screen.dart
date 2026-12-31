import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const _questions = <_QuizQuestion>[
    _QuizQuestion(
      question: 'What is the very first priority immediately after a road accident?',
      options: [
        'Check for injuries and move to a safe location',
        'Argue about who caused the accident',
        'Leave the scene quickly',
      ],
      correctIndex: 0,
      explanation: 'Personal safety and medical help always come before property or liability discussions.',
    ),
    _QuizQuestion(
      question: 'Which details should you document at the accident scene?',
      options: [
        'Only the other driver’s first name',
        'Photos, time, location, vehicle details, and witness contacts',
        'Nothing if the damage looks minor',
      ],
      correctIndex: 1,
      explanation: 'Thorough, objective documentation helps support insurance claims and official reports.',
    ),
  ];

  int _current = 0;
  int? _selected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final q = _questions[_current];

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Text(
            'Quiz',
            style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Test your accident response knowledge',
            style: theme.textTheme.titleMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'QUESTION ${_current + 1} OF ${_questions.length}',
                    style: const TextStyle(
                      color: AppTheme.brandRed,
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                      letterSpacing: 0.6,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    q.question,
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 16),
                  ...List.generate(q.options.length, (i) {
                    final isSelected = _selected == i;
                    final isCorrect = i == q.correctIndex;
                    Color? borderColor;
                    if (_selected != null && isCorrect) {
                      borderColor = Colors.green;
                    } else if (isSelected && !isCorrect) {
                      borderColor = AppTheme.brandRed;
                    }
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.all(14),
                          side: BorderSide(
                            color: borderColor ?? colors.outlineVariant,
                            width: borderColor != null ? 2 : 1,
                          ),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        onPressed: () => setState(() => _selected = i),
                        child: Text(q.options[i]),
                      ),
                    );
                  }),
                  if (_selected != null) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: colors.primaryContainer.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(q.explanation, style: theme.textTheme.bodyMedium),
                    ),
                    const SizedBox(height: 14),
                    Align(
                      alignment: Alignment.centerRight,
                      child: FilledButton(
                        onPressed: () => setState(() {
                          _selected = null;
                          _current = (_current + 1) % _questions.length;
                        }),
                        child: Text(_current == _questions.length - 1 ? 'Restart Quiz' : 'Next Question'),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuizQuestion {
  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}
