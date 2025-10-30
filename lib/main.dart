import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter_animate/flutter_animate.dart';

void main() => runApp(const SignupAdventureApp());

class SignupAdventureApp extends StatelessWidget {
  const SignupAdventureApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Signup Adventure',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Roboto',
      ),
      debugShowCheckedModeBanner: false,
      home: const WelcomeScreen(),
    );
  }
}

// ------------------- WELCOME SCREEN -------------------
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[50],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.explore, size: 120, color: Colors.deepPurple)
                .animate()
                .scale(duration: 800.ms)
                .shake(),
            const SizedBox(height: 40),
            AnimatedTextKit(
              animatedTexts: [
                TypewriterAnimatedText(
                  'Join The Adventure!',
                  textStyle: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                  speed: const Duration(milliseconds: 100),
                ),
              ],
              totalRepeatCount: 1,
            ),
            const SizedBox(height: 20),
            const Text(
              'Create your account and start your journey 🌟',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ).animate().fadeIn(duration: 800.ms),
            const SizedBox(height: 50),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    transitionDuration: const Duration(milliseconds: 700),
                    pageBuilder: (_, __, ___) => const SignupScreen(),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                      return FadeTransition(
                        opacity: animation,
                        child: ScaleTransition(
                          scale: animation,
                          child: child,
                        ),
                      );
                    },
                  ),
                );
              },
              icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
              label: const Text(
                "Start Adventure",
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ).animate().slideY(begin: 1, end: 0).fadeIn(),
          ],
        ),
      ),
    );
  }
}

// ------------------- SIGNUP SCREEN -------------------
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _dob = TextEditingController();
  bool _isPasswordVisible = false;
  bool _loading = false;
  double _progress = 0.0;
  int _selectedAvatar = -1;

  final List<String> avatars = ['🦸‍♂️', '🧙‍♀️', '🧑‍🚀', '🐉', '🦄'];

  Color get strengthColor {
    final len = _password.text.length;
    if (len < 4) return Colors.red;
    if (len < 7) return Colors.orange;
    return Colors.green;
  }

  void _updateProgress() {
    double value = 0.0;
    if (_name.text.isNotEmpty) value += 0.25;
    if (_email.text.isNotEmpty) value += 0.25;
    if (_dob.text.isNotEmpty) value += 0.25;
    if (_password.text.isNotEmpty) value += 0.25;
    setState(() => _progress = value);
  }

  Future<void> _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      _dob.text = "${picked.day}/${picked.month}/${picked.year}";
      _updateProgress();
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate() && _selectedAvatar != -1) {
      setState(() => _loading = true);
      Future.delayed(const Duration(seconds: 2), () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => SuccessScreen(
              name: _name.text,
              avatar: avatars[_selectedAvatar],
            ),
          ),
        );
      });
    } else if (_selectedAvatar == -1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select an avatar!")),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    _name.addListener(_updateProgress);
    _email.addListener(_updateProgress);
    _password.addListener(_updateProgress);
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _dob.dispose();
    super.dispose();
  }

  String get milestoneMessage {
    if (_progress < 0.25) return "Great start! 🌱";
    if (_progress < 0.5) return "Halfway there! 💪";
    if (_progress < 0.75) return "Almost done! 🚀";
    return "Ready for adventure! 🎉";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Signup Adventure 🧭"),
        backgroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 10),
              const Text(
                "Choose Your Avatar:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ).animate().fadeIn(),
              const SizedBox(height: 10),
              Wrap(
                spacing: 12,
                children: List.generate(avatars.length, (index) {
                  final selected = _selectedAvatar == index;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedAvatar = index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: selected
                            ? Colors.deepPurple
                            : Colors.deepPurple[50],
                        boxShadow: selected
                            ? [const BoxShadow(color: Colors.deepPurple, blurRadius: 6)]
                            : [],
                      ),
                      child: Text(
                        avatars[index],
                        style: TextStyle(
                            fontSize: selected ? 36 : 30,
                            color: selected ? Colors.white : Colors.black),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 20),

              // Progress Bar
              LinearProgressIndicator(
                value: _progress,
                color: Colors.deepPurple,
                backgroundColor: Colors.deepPurple[100],
                minHeight: 8,
                borderRadius: BorderRadius.circular(10),
              ).animate().fadeIn(duration: 600.ms),
              const SizedBox(height: 8),
              Text(
                milestoneMessage,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.deepPurple),
              ).animate().fadeIn(),

              const SizedBox(height: 20),
              _buildField(_name, "Name", Icons.person),
              const SizedBox(height: 15),
              _buildField(_email, "Email", Icons.email,
                  validator: (v) => !v!.contains('@')
                      ? "Enter a valid email"
                      : null),
              const SizedBox(height: 15),
              TextFormField(
                controller: _dob,
                readOnly: true,
                onTap: _pickDate,
                decoration: InputDecoration(
                  labelText: "Date of Birth",
                  prefixIcon:
                      const Icon(Icons.calendar_today, color: Colors.deepPurple),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                validator: (v) => v!.isEmpty ? "Pick a date" : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _password,
                obscureText: !_isPasswordVisible,
                onChanged: (_) => _updateProgress(),
                decoration: InputDecoration(
                  labelText: "Password",
                  prefixIcon:
                      const Icon(Icons.lock, color: Colors.deepPurple),
                  suffixIcon: IconButton(
                    icon: Icon(
                        _isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                        color: Colors.deepPurple),
                    onPressed: () =>
                        setState(() => _isPasswordVisible = !_isPasswordVisible),
                  ),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                validator: (v) =>
                    v!.length < 6 ? "Min 6 characters required" : null,
              ),
              const SizedBox(height: 10),

              // Password Strength Bar
              AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                height: 8,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: strengthColor,
                  borderRadius: BorderRadius.circular(10),
                ),
              ).animate().fadeIn(),

              const SizedBox(height: 30),
              _loading
                  ? const CircularProgressIndicator(color: Colors.deepPurple)
                  : ElevatedButton.icon(
                      icon: const Icon(Icons.rocket_launch),
                      label: const Text(
                        "Launch My Adventure",
                        style: TextStyle(fontSize: 18),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25)),
                      ),
                      onPressed: _submit,
                    ).animate().slideY(begin: 0.2, end: 0).fadeIn(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(TextEditingController c, String label, IconData icon,
      {String? Function(String?)? validator}) {
    return TextFormField(
      controller: c,
      validator: validator ??
          (v) => v!.isEmpty ? "Please fill this field" : null,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.deepPurple),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ).animate().fadeIn(duration: 400.ms);
  }
}

// ------------------- SUCCESS SCREEN -------------------
class SuccessScreen extends StatefulWidget {
  final String name;
  final String avatar;
  const SuccessScreen({super.key, required this.name, required this.avatar});

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen> {
  late ConfettiController _confetti;

  @override
  void initState() {
    super.initState();
    _confetti = ConfettiController(duration: const Duration(seconds: 8));
    _confetti.play();
  }

  @override
  void dispose() {
    _confetti.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[50],
      body: Stack(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confetti,
              blastDirectionality: BlastDirectionality.explosive,
              colors: const [
                Colors.deepPurple,
                Colors.pink,
                Colors.blue,
                Colors.green,
                Colors.orange,
              ],
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(widget.avatar,
                        style: const TextStyle(fontSize: 80))
                    .animate()
                    .scale(duration: 700.ms),
                const SizedBox(height: 20),
                AnimatedTextKit(
                  animatedTexts: [
                    TypewriterAnimatedText(
                      "Welcome, ${widget.name}!",
                      textStyle: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                      speed: const Duration(milliseconds: 100),
                    ),
                  ],
                  totalRepeatCount: 1,
                ),
                const SizedBox(height: 20),
                const Text(
                  "Adventure Unlocked! 🎉",
                  style: TextStyle(fontSize: 20, color: Colors.grey),
                ),
                const SizedBox(height: 40),
                ElevatedButton(
                  onPressed: () => _confetti.play(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 15),
                  ),
                  child: const Text(
                    "Celebrate Again!",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                )
                    .animate()
                    .fadeIn()
                    .shake(duration: 800.ms, hz: 3, offset: const Offset(3, 0)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
