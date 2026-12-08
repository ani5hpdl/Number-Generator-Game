import 'package:material_ui/material_ui.dart';
import 'package:number_generator/models/game_model.dart';
import 'package:number_generator/widgets/number_box_widget.dart';
import 'package:number_generator/widgets/score_item_widget.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final GameModel _game = GameModel();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Number Generator'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Pick the bigger number',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey,
                    ),
                  ),
                  const SizedBox(height: 28),
                  Row(
                    children: [
                      Expanded(
                        child: NumberBox(
                          text: _game.leftNumber.toString(),
                          onTap: _game.isFinished
                              ? null
                              : () => setState(() => _game.chooseNumber(true)),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 14),
                        child: Text(
                          'OR',
                          style: TextStyle(
                            color: Colors.blueGrey,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Expanded(
                        child: NumberBox(
                          text: _game.rightNumber.toString(),
                          onTap: _game.isFinished
                              ? null
                              : () => setState(() => _game.chooseNumber(false)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      children: [
                        Text(
                          _game.isFinished ? 'FINAL SCORE' : 'SCORE',
                          style: const TextStyle(
                            color: Colors.blueGrey,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            ScoreItem(
                              label: 'Correct',
                              value: _game.correctAnswers,
                              color: Colors.green[700]!,
                            ),
                            ScoreItem(
                              label: 'Incorrect',
                              value: _game.incorrectAnswers,
                              color: Colors.red[700]!,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (_game.isFinished) ...[
                    const SizedBox(height: 18),
                    Text(
                      _game.message,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: _game.correctAnswers > _game.incorrectAnswers
                            ? Colors.green[800]
                            : Colors.red[800],
                      ),
                    ),
                  ],
                  if (_game.isFinished) ...[
                    const SizedBox(height: 18),
                    FilledButton(
                      onPressed: () => setState(() => _game.startAgain()),
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text('Play again'),
                    ),
                  ],
                  const SizedBox(height: 14),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
