import 'package:flutter/material.dart';
import 'package:rive/rive.dart';
import 'game_button.dart';
import 'game_text.dart';
import 'game_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Call init before using Rive.
  await RiveNative.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(body: Center(child: ExampleBasic())),
    );
  }
}

class ExampleBasic extends StatefulWidget {
  const ExampleBasic({super.key});

  @override
  State<ExampleBasic> createState() => _ExampleBasicState();
}

class _ExampleBasicState extends State<ExampleBasic> {
  late File file;
  late RiveWidgetController controller;
  bool playGameTap = false;
  bool isRiveDisposed = false;
  bool isRiveInitialised = false;

  @override
  void initState() {
    super.initState();
    initRive();
  }

  void initRive() async {
    file = (await File.asset("assets/house.riv", riveFactory: Factory.rive))!;
    controller = RiveWidgetController(file);
    setState(() => isRiveInitialised = true);
  }

  @override
  void dispose() {
    if (!isRiveDisposed) {
      file.dispose();
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!isRiveInitialised) {
      return const Center(child: CircularProgressIndicator());
    }
    return Scaffold(
      body: AnimatedContainer(
        curve: Curves.easeOut,
        duration: const Duration(milliseconds: 1000),
        child: Stack(
          children: [
            AnimatedCrossFade(
              crossFadeState: playGameTap
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              duration: const Duration(milliseconds: 500),
              firstChild: Container(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                child: isRiveDisposed
                    ? const SizedBox()
                    : RiveWidget(controller: controller, fit: Fit.cover),
              ),
              secondChild: SizedBox(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                child: GameScreen(),
              ),
            ),
            AnimatedPositioned(
              curve: Curves.easeOut,
              duration: const Duration(milliseconds: 500),
              bottom: playGameTap ? -60 : 100,
              left: 0,
              right: 0,
              child: Center(
                child: GameButton(
                  onPressed: () {
                    setState(() {
                      playGameTap = true;
                    });
                    // Wait for animations to finish before disposing
                    Future.delayed(const Duration(milliseconds: 500), () {
                      if (mounted && !isRiveDisposed) {
                        file.dispose();
                        controller.dispose();
                        setState(() {
                          isRiveDisposed = true;
                        });
                      }
                    });
                  },
                  text: "Play Game",
                ),
              ),
            ),
            AnimatedPositioned(
              curve: Curves.easeOut,
              duration: Duration(milliseconds: 500),
              top: playGameTap ? -60 : 100,
              left: 0,
              right: 0,
              child: Center(child: GameText(text: "Card Game")),
            ),
          ],
        ),
      ),
    );
  }
}
