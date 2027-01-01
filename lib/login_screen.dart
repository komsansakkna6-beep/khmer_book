import 'package:flutter/material.dart';
import 'home_screen.dart';

class KhmerbookAccount {
  final String name;
  final String email;
  final String password;
  final String birthday;
  final String gender;

  const KhmerbookAccount({
    required this.name,
    required this.email,
    required this.password,
    this.birthday = 'Born November 8, 2008',
    this.gender = 'Female',
  });
}

class KhmerbookAuthStore {
  KhmerbookAuthStore._();

  static final KhmerbookAuthStore instance = KhmerbookAuthStore._();

  static const KhmerbookAccount primaryAccount = KhmerbookAccount(
    name: 'Komsan Sakkana',
    email: 'komsansakkana1@gmail.com',
    password: '11082008sak',
    birthday: 'Born November 8, 2008',
    gender: 'Female',
  );

  final Map<String, KhmerbookAccount> _accounts = {
    primaryAccount.email: primaryAccount,
  };

  KhmerbookAccount? currentUser;

  KhmerbookAccount? findByEmail(String email) {
    return _accounts[email.trim().toLowerCase()];
  }

  bool register({
    required String name,
    required String email,
    required String password,
  }) {
    final normalizedEmail = email.trim().toLowerCase();
    if (_accounts.containsKey(normalizedEmail)) {
      return false;
    }
    final account = KhmerbookAccount(
      name: name.trim(),
      email: normalizedEmail,
      password: password,
      birthday: 'Member',
      gender: 'Not specified',
    );
    _accounts[normalizedEmail] = account;
    currentUser = account;
    return true;
  }

  KhmerbookAccount? signIn(String email, String password) {
    final account = findByEmail(email);
    if (account == null) return null;
    if (account.password != password) return null;
    currentUser = account;
    return account;
  }
}

class LoginScreen extends StatefulWidget {
  final bool isDark;
  final ValueChanged<bool> onThemeChange;

  const LoginScreen({
    super.key,
    required this.isDark,
    required this.onThemeChange,
  });

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;
  String? _emailError;
  String? _passwordError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _openHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute<void>(
        builder: (_) => HomeScreen(
          isDark: widget.isDark,
          onThemeChange: widget.onThemeChange,
        ),
      ),
    );
  }

  void _login() {
    final rawEmail = _emailController.text.trim();
    final email = rawEmail.toLowerCase();
    final password = _passwordController.text;

    String? emailError;
    String? passwordError;

    if (email.isEmpty) {
      emailError = 'The mobile number or email you entered is not valid.';
    } else {
      final account = KhmerbookAuthStore.instance.findByEmail(email);
      if (account == null) {
        emailError =
            'The email address or mobile number you entered isn\'t connected to an account.';
      } else if (password.isEmpty) {
        passwordError = 'Password is required.';
      } else if (account.password != password) {
        passwordError =
            'The password that you\'ve entered is incorrect. Forgotten password?';
      }
    }

    if (email.isNotEmpty && password.isEmpty && emailError == null) {
      passwordError = 'Password is required.';
    }

    setState(() {
      _emailError = emailError;
      _passwordError = passwordError;
    });

    if (emailError != null || passwordError != null) {
      return;
    }

    KhmerbookAuthStore.instance.signIn(email, password);
    _openHome();
  }

  Future<void> _openSignUpSheet() async {
    final nameController = TextEditingController();
    final emailController = TextEditingController(
      text: _emailController.text.trim(),
    );
    final passwordController = TextEditingController();
    String? errorText;

    final created = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                20,
                20,
                MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Create Khmerbook account',
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: nameController,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Full name',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: emailController,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: passwordController,
                    obscureText: true,
                    textInputAction: TextInputAction.done,
                    decoration: const InputDecoration(
                      labelText: 'Password',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  if (errorText != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      errorText!,
                      style: const TextStyle(color: Color(0xFFBE4B49)),
                    ),
                  ],
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () {
                      final name = nameController.text.trim();
                      final email = emailController.text.trim().toLowerCase();
                      final pw = passwordController.text;

                      if (name.isEmpty || !email.contains('@') || pw.length < 6) {
                        setSheetState(() {
                          errorText =
                              'Enter your name, a valid email, and at least 6 characters for password.';
                        });
                        return;
                      }

                      final ok = KhmerbookAuthStore.instance.register(
                        name: name,
                        email: email,
                        password: pw,
                      );
                      if (!ok) {
                        setSheetState(() {
                          errorText =
                              'That email already has a Khmerbook account.';
                        });
                        return;
                      }
                      Navigator.pop(sheetContext, true);
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF1877F2),
                      minimumSize: const Size.fromHeight(46),
                    ),
                    child: const Text('Sign up'),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();

    if (created == true && mounted) {
      _openHome();
    }
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF18191A) : Colors.white;
    final fieldFill = isDark ? const Color(0xFF242526) : Colors.white;
    final borderColor =
        isDark ? const Color(0xFF3E4042) : const Color(0xFFCCD0D5);
    final labelColor =
        isDark ? const Color(0xFFB0B3B8) : const Color(0xFF606770);
    final textColor = isDark ? Colors.white : const Color(0xFF1C1E21);
    const fbBlue = Color(0xFF1877F2);
    const errorRed = Color(0xFFBE4B49);
    final availableHeight = MediaQuery.of(context).size.height -
        MediaQuery.of(context).padding.top -
        MediaQuery.of(context).padding.bottom -
        48;

    return Scaffold(
      backgroundColor: bgColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: availableHeight),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 16),
                const KhmerbookLogoBadge(size: 68),
                const SizedBox(height: 16),
                Text(
                  'Log in to Khmerbook',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
                const SizedBox(height: 24),
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  onChanged: (_) {
                    if (_emailError != null) {
                      setState(() => _emailError = null);
                    }
                  },
                  style: TextStyle(color: textColor, fontSize: 16),
                  decoration: InputDecoration(
                    labelText: 'Mobile number or email',
                    labelStyle: TextStyle(
                      color: _emailError != null ? errorRed : labelColor,
                    ),
                    errorText: _emailError,
                    errorMaxLines: 2,
                    filled: true,
                    fillColor: fieldFill,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 18,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: borderColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: fbBlue, width: 2),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: errorRed, width: 1.5),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: errorRed, width: 2),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  textInputAction: TextInputAction.done,
                  onChanged: (_) {
                    if (_passwordError != null) {
                      setState(() => _passwordError = null);
                    }
                  },
                  onSubmitted: (_) => _login(),
                  style: TextStyle(color: textColor, fontSize: 16),
                  decoration: InputDecoration(
                    labelText: 'Password',
                    labelStyle: TextStyle(
                      color: _passwordError != null ? errorRed : labelColor,
                    ),
                    errorText: _passwordError,
                    errorMaxLines: 2,
                    filled: true,
                    fillColor: fieldFill,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 18,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: borderColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: fbBlue, width: 2),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: errorRed, width: 1.5),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: const BorderSide(color: errorRed, width: 2),
                    ),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() => _obscurePassword = !_obscurePassword);
                      },
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: labelColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: FilledButton(
                    onPressed: _login,
                    style: FilledButton.styleFrom(
                      backgroundColor: fbBlue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: const Text(
                      'Log in',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () =>
                      _showSnack('Forgot password flow not connected yet.'),
                  child: Text(
                    'Forgot password?',
                    style: TextStyle(
                      color: textColor,
                      fontSize: 14.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: OutlinedButton(
                    onPressed: _openSignUpSheet,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: fbBlue,
                      side: const BorderSide(color: fbBlue, width: 1.2),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                    child: const Text(
                      'Create new account',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Khmerbook',
                  style: TextStyle(
                    color: labelColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.4,
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class KhmerbookLogoBadge extends StatelessWidget {
  final double size;

  const KhmerbookLogoBadge({super.key, this.size = 68});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _FacebookStyleKPainter(),
      ),
    );
  }
}

class _FacebookStyleKPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final radius = size.width / 2;
    final center = Offset(radius, radius);

    canvas.save();
    canvas.clipPath(
      Path()..addOval(Rect.fromCircle(center: center, radius: radius)),
    );

    final bgPaint = Paint()..color = const Color(0xFF1877F2);
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), bgPaint);

    final white = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final w = size.width;
    final h = size.height;

    final stemLeft = w * 0.27;
    final stemWidth = w * 0.185;
    final stemTop = h * 0.26;

    canvas.drawRRect(
      RRect.fromRectAndCorners(
        Rect.fromLTWH(stemLeft, stemTop, stemWidth, h - stemTop),
        topLeft: Radius.circular(stemWidth * 0.48),
        topRight: Radius.circular(stemWidth * 0.48),
      ),
      white,
    );

    final upperArm = Path()
      ..moveTo(stemLeft + stemWidth * 0.5, h * 0.56)
      ..lineTo(w * 0.67, h * 0.29)
      ..quadraticBezierTo(w * 0.72, h * 0.24, w * 0.78, h * 0.29)
      ..quadraticBezierTo(w * 0.82, h * 0.33, w * 0.78, h * 0.39)
      ..lineTo(w * 0.55, h * 0.65)
      ..close();
    canvas.drawPath(upperArm, white);

    final lowerLeg = Path()
      ..moveTo(w * 0.43, h * 0.55)
      ..lineTo(w * 0.59, h * 0.53)
      ..lineTo(w * 0.82, h)
      ..lineTo(w * 0.61, h)
      ..close();
    canvas.drawPath(lowerLeg, white);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}