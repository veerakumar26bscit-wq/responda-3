import 'package:material_ui/material_ui.dart';

import '../services/progress_service.dart';
import '../theme/app_theme.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const _questions = <_QuizQuestion>[
    _QuizQuestion(
      question: 'Under Section 134A of the Motor Vehicles (Amendment) Act, 2019, what protection does a Good Samaritan receive?',
      options: [
        'Protection from civil and criminal liability when helping in good faith',
        'Automatic financial reward for every rescue',
        'Exemption from all traffic rules permanently',
      ],
      correctIndex: 0,
      explanation: 'A Good Samaritan who voluntarily helps an accident victim in good faith is legally protected from liability and unnecessary detention.',
    ),
    _QuizQuestion(
      question: 'What is the very first priority immediately after a road accident?',
      options: [
        'Argue about who caused the accident',
        'Check for injuries and ensure safety first',
        'Leave the scene before police arrive',
      ],
      correctIndex: 1,
      explanation: 'Ensuring safety and arranging emergency medical help (112 / 108) always come first.',
    ),
    _QuizQuestion(
      question: 'Within how many hours must a driver report an accident causing injury to the nearest police station?',
      options: [
        '7 days',
        '72 hours',
        '24 hours',
      ],
      correctIndex: 2,
      explanation: 'Section 134 of the Motor Vehicles Act, 1988 requires reporting the accident to the nearest police station within 24 hours.',
    ),
    _QuizQuestion(
      question: 'Which tribunal handles compensation claims from victims of motor vehicle accidents in India?',
      options: [
        'Motor Accidents Claims Tribunal (MACT)',
        'Small Causes Rent Tribunal',
        'Regional Passport Office',
      ],
      correctIndex: 0,
      explanation: 'Sections 165 and 166 of the Motor Vehicles Act, 1988 empower the MACT to adjudicate accident compensation claims.',
    ),
    _QuizQuestion(
      question: 'Which law covers fixed compensation for victims of hit-and-run accidents where the vehicle is unidentified?',
      options: [
        'Section 161 of the Motor Vehicles Act, 1988',
        'Companies Act, 2013',
        'Right to Information Act, 2005',
      ],
      correctIndex: 0,
      explanation: 'Section 161 and the 2022 Hit and Run Compensation Scheme provide relief for grievous hurt or death in hit-and-run cases.',
    ),
  ];

  int _current = 0;
  int _score = 0;
  int? _selected;
  bool _finished = false;
  final List<int?> _answers = List<int?>.filled(_questions.length, null);

  void _selectOption(int index) {
    if (_selected != null) return;
    setState(() {
      _selected = index;
      _answers[_current] = index;
      if (index == _questions[_current].correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_current == _questions.length - 1) {
      ProgressService.instance.recordQuizResult(_score, _questions.length);
      setState(() => _finished = true);
    } else {
      setState(() {
        _current++;
        _selected = null;
      });
    }
  }

  void _restart() {
    setState(() {
      _current = 0;
      _score = 0;
      _selected = null;
      _finished = false;
      for (var i = 0; i < _answers.length; i++) {
        _answers[i] = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    if (_finished) {
      final percent = ((_score / _questions.length) * 100).round();
      final passed = percent >= 60;

      return SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(
                      passed ? Icons.emoji_events_rounded : Icons.menu_book_rounded,
                      size: 60,
                      color: passed ? AppTheme.brandBlue : AppTheme.brandRed,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      passed ? 'Great Awareness!' : 'Keep Learning!',
                      style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Score: $_score / ${_questions.length} ($percent%)',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppTheme.brandBlue,
                      ),
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppTheme.brandBlue,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: _restart,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retake Quiz'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Answer Review & Explanations',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            ...List.generate(_questions.length, (i) {
              final q = _questions[i];
              final userIdx = _answers[i];
              final isCorrect = userIdx == q.correctIndex;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                    side: BorderSide(
                      color: isCorrect ? Colors.green : AppTheme.brandRed,
                      width: 1.2,
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              isCorrect ? Icons.check_circle : Icons.cancel,
                              color: isCorrect ? Colors.green : AppTheme.brandRed,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                'Q${i + 1}. ${q.question}',
                                style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        if (userIdx != null && !isCorrect) ...[
                          Text(
                            'Your answer: ${q.options[userIdx]}',
                            style: theme.textTheme.bodySmall?.copyWith(color: AppTheme.brandRed),
                          ),
                          const SizedBox(height: 4),
                        ],
                        Text(
                          'Correct answer: ${q.options[q.correctIndex]}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: Colors.green.shade700,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: colors.primaryContainer.withValues(alpha: 0.35),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(q.explanation, style: theme.textTheme.bodySmall),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      );
    }

    final q = _questions[_current];
    final progress = (_current + 1) / _questions.length;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Quiz',
                style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
              Chip(
                label: Text('Score: $_score'),
                avatar: const Icon(Icons.star_outline, size: 18, color: AppTheme.brandBlue),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Interactive legal awareness check',
            style: theme.textTheme.titleMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              color: AppTheme.brandBlue,
              backgroundColor: colors.primaryContainer.withValues(alpha: 0.4),
            ),
          ),
          const SizedBox(height: 18),
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(color: colors.outlineVariant.withValues(alpha: 0.5)),
            ),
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
                    Color? fillColor;
                    if (_selected != null && isCorrect) {
                      borderColor = Colors.green;
                      fillColor = Colors.green.withValues(alpha: 0.08);
                    } else if (isSelected && !isCorrect) {
                      borderColor = AppTheme.brandRed;
                      fillColor = AppTheme.brandRed.withValues(alpha: 0.08);
                    }
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          alignment: Alignment.centerLeft,
                          backgroundColor: fillColor,
                          padding: const EdgeInsets.all(14),
                          side: BorderSide(
                            color: borderColor ?? colors.outlineVariant,
                            width: borderColor != null ? 2 : 1,
                          ),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        onPressed: () => _selectOption(i),
                        child: Text(q.options[i]),
                      ),
                    );
                  }),
                  if (_selected != null) ...[
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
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
                        style: FilledButton.styleFrom(
                          backgroundColor: AppTheme.brandBlue,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: _nextQuestion,
                        child: Text(_current == _questions.length - 1 ? 'View Results' : 'Next Question'),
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
