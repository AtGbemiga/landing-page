import 'package:flutter/material.dart';
import 'package:trial/feed.dart';

void main() {
  runApp(const MyApp());
}

const imageAssets = "assets/images";

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Onboarding UI',
      theme: ThemeData(
        fontFamily: 'Aeonik',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        textTheme: const TextTheme(
          headlineSmall: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          bodyMedium: TextStyle(fontSize: 14, color: Colors.white70),
          labelLarge: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        useMaterial3: true,
      ),
      home: const OnboardingScreen(),
    );
  }
}

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // Background image
          SizedBox.expand(
            child: Image.asset(
              'assets/images/bg.png', // Replace with your image
              fit: BoxFit.cover,
              alignment: const Alignment(0.5, 0),
            ),
          ),

          // Dark gradient overlay
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.transparent, Colors.black87],
              ),
            ),
          ),

          // Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  // Top bar: Language selector
                  Align(
                    alignment: Alignment.topCenter,
                    child: OutlinedButton.icon(
                      onPressed: () => _showLanguageSheet(context),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        side: const BorderSide(
                          color: Colors.white,
                          width: 2,
                        ), // white outline
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                      ),
                      icon:
                          const SizedBox(), // empty placeholder (so text stays left-aligned)
                      label: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Text(
                            "English (US)",
                            style: TextStyle(color: Colors.white),
                          ),
                          SizedBox(width: 6),
                          Icon(Icons.keyboard_arrow_down, color: Colors.white),
                        ],
                      ),
                    ),
                  ),

                  const Spacer(),

                  // Headline
                  Align(
                    alignment: Alignment.centerLeft,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: 250.0),
                      child: Text(
                        "Connect with your community wherever you are",
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(
                              // fontFamily: "Aeonik",
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                        textAlign: TextAlign.left,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Buttons
                  _AuthButton(
                    text: "Continue with Apple ID",
                    color: Color(0xFF5925DC),
                    iconPath: '$imageAssets/apple.png',
                  ),
                  const SizedBox(height: 12),
                  _AuthButton(
                    text: "Continue with Google",
                    color: Color(0xFF2E90FA),
                    iconPath: '$imageAssets/google.png',
                  ),
                  const SizedBox(height: 12),
                  _AuthButton(
                    text: "Continue with E-mail",
                    color: Colors.black.withOpacity(0.7),
                    iconPath: '$imageAssets/email.png',
                    outlined: true,
                  ),

                  const SizedBox(height: 20),

                  // Terms
                  Text(
                    "By signing up, you accept the Terms of Use and Privacy Policy of our service.",
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: Colors.white),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showLanguageSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => const LanguageSheet(),
    );
  }
}

class _AuthButton extends StatelessWidget {
  final String text;
  final Color? color; // nullable for transparent
  final String iconPath;
  final bool outlined; // new flag

  const _AuthButton({
    required this.text,
    required this.iconPath,
    this.color,
    this.outlined = false,
  });

  @override
  Widget build(BuildContext context) {
    final buttonChild = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(iconPath, height: 24, width: 24, color: Colors.white),
        const SizedBox(width: 8),
        Text(
          text,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: Colors.white,
            fontFamily: "Aeonik",
          ),
        ),
      ],
    );

    return SizedBox(
      width: double.infinity,
      child: outlined
          ? OutlinedButton(
              style: OutlinedButton.styleFrom(
                backgroundColor: Colors.transparent,
                side: const BorderSide(color: Colors.white, width: 2),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                foregroundColor: Colors.white,
              ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MyFeed()),
          );
        },
              child: buttonChild,
            )
          : ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const MyFeed()),
          );
        },
              child: buttonChild,
            ),
    );
  }
}

class LanguageSheet extends StatefulWidget {
  const LanguageSheet({super.key});

  @override
  State<LanguageSheet> createState() => _LanguageSheetState();
}

class _LanguageSheetState extends State<LanguageSheet> {
  String _selected = "English";

  final List<String> languages = [
    "English",
    "Español",
    "Français",
    "German",
    "Chinese",
    "Japanese",
    "Korean",
  ];

  static const Color _textColor = Color(0xFF2C0A84);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: DefaultTextStyle(
        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
          color: _textColor,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Transform.translate(
                offset: const Offset(-50, 0), // dx = X offset, dy = Y offset
                child: Text(
                  "Select your preferred language",
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: _textColor,
                    fontWeight: FontWeight.bold
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Language list
              // Language list
              SizedBox(
                height: 61 * 6, // show 6 items max
                child: ListView.builder(
                  itemCount: languages.length,
                  itemBuilder: (context, index) {
                    final lang = languages[index];
                    return RadioListTile<String>(
                      title: Text(
                        lang,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: _textColor,
                        ),
                      ),
                      value: lang,
                      groupValue: _selected,
                      onChanged: (val) {
                        setState(() {
                          _selected = val!;
                        });
                      },
                      controlAffinity: ListTileControlAffinity.trailing,
                      activeColor: _textColor, // radio color
                    );
                  },
                ),
              ),


              // Bottom drag indicator
              Container(
                margin: const EdgeInsets.only(top: 20, bottom: 8),
                width: 50,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

