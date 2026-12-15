import 'package:confetti/confetti.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';

class _Question {
  final String text;
  final List<String> options;
  final int answerIndex;

  const _Question(this.text, this.options, this.answerIndex);
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final ConfettiController _confetti =
      ConfettiController(duration: const Duration(seconds: 3));

  final List<_Question> _questions = const [
    _Question('Which dynasty built the Brihadeeswarar Temple in Thanjavur?',
        ['Pallava', 'Chola', 'Pandya', 'Nayak'], 1),
    _Question('The Shore Temple is in which town?',
        ['Madurai', 'Thanjavur', 'Mahabalipuram', 'Chennai'], 2),
    _Question('Meenakshi Amman Temple is in which city?',
        ['Madurai', 'Trichy', 'Salem', 'Vellore'], 0),
    _Question('Gingee Fort is in which district?',
        ['Madurai', 'Villupuram', 'Thanjavur', 'Erode'], 1),
    _Question('Which dynasty built the Thirumalai Nayak Palace?',
        ['Chola', 'Pallava', 'Nayak', 'Chera'], 2),
  ];

  int _index = 0;
  int? _selected;
  int _score = 0;
  bool _finished = false;

  @override
  void dispose() {
    _confetti.dispose();
    super.dispose();
  }

  void _answer(int i) {
    if (_selected != null) return; // already answered
    setState(() {
      _selected = i;
      if (i == _questions[_index].answerIndex) _score++;
    });
  }

  void _next() {
    if (_index == _questions.length - 1) {
      setState(() => _finished = true);
      if (_score >= 4) _confetti.play();
    } else {
      setState(() {
        _index++;
        _selected = null;
      });
    }
  }

  void _restart() {
    setState(() {
      _index = 0;
      _selected = null;
      _score = 0;
      _finished = false;
    });
  }

  Color _optionColor(int i) {
    if (_selected == null) return Colors.white;
    if (i == _questions[_index].answerIndex) return Colors.green.shade200;
    if (i == _selected) return Colors.red.shade200;
    return Colors.white;
  }

  Widget _buildQuestion() {
    final q = _questions[_index];
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LinearProgressIndicator(
            value: (_index + 1) / _questions.length,
            color: AppTheme.maroon,
            backgroundColor: Colors.brown.shade100,
          ),
          const SizedBox(height: 8),
          Text('Question ${_index + 1} of ${_questions.length}'),
          const SizedBox(height: 24),
          Text(q.text, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 24),
          for (int i = 0; i < q.options.length; i++)
            GestureDetector(
              onTap: () => _answer(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _optionColor(i),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppTheme.maroon),
                ),
                child: Text(q.options[i], style: const TextStyle(fontSize: 16)),
              ),
            ),
          const Spacer(),
          if (_selected != null)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _next,
                child: Text(
                  _index == _questions.length - 1 ? 'See result' : 'Next',
                ),
              ),
            ).animate().fadeIn(),
        ],
      ),
    ).animate(key: ValueKey(_index)).fadeIn().slideX(begin: 0.1, end: 0);
  }

  Widget _buildResult() {
    final great = _score >= 4;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(great ? Icons.emoji_events : Icons.menu_book,
                size: 96, color: AppTheme.gold),
            const SizedBox(height: 16),
            Text('$_score / ${_questions.length}',
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(great
                ? 'Brilliant! You know your heritage.'
                : 'Good try! Explore more places and try again.'),
            const SizedBox(height: 24),
            ElevatedButton(onPressed: _restart, child: const Text('Try again')),
          ],
        ),
      ).animate().fadeIn().scale(
            begin: const Offset(0.8, 0.8),
            end: const Offset(1, 1),
            curve: Curves.easeOutBack,
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Heritage Quiz')),
      body: Stack(
        children: [
          _finished ? _buildResult() : _buildQuestion(),
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confetti,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: const [AppTheme.maroon, AppTheme.gold, Colors.orange],
            ),
          ),
        ],
      ),
    );
  }
}