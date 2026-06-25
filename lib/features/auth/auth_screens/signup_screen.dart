import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '/core/theme/app_colors.dart';
import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final supabase = Supabase.instance.client;

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  String? nameError;
  String? emailError;
  String? passwordError;
  String? confirmPasswordError;

  String role = "candidate";
  bool loading = false;
  bool obscurePassword = true;
  bool obscureConfirm = true;
  bool get hasMinLength => passwordController.text.length >= 8;

  bool get hasUppercase => RegExp(r'[A-Z]').hasMatch(passwordController.text);

  bool get hasNumber => RegExp(r'[0-9]').hasMatch(passwordController.text);

  bool get hasSpecialChar => RegExp(
    r'[!@#\$&*~%^()_\-+=\[\]{};:,.<>?/\\|]',
  ).hasMatch(passwordController.text);

  String? _validateName(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return 'Full name is required';
    if (trimmed.length < 2) return 'Name must be at least 2 characters';
    if (!RegExp(r"^[a-zA-Z\s'-]+$").hasMatch(trimmed)) {
      return 'Name can only contain letters, spaces, hyphens, or apostrophes';
    }
    return null;
  }

  String? _validateEmail(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) return 'Email address is required';
    if (!RegExp(
      r'^[\w.+\-]+@[a-zA-Z0-9\-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(trimmed)) {
      return 'Enter a valid email address (e.g. name@example.com)';
    }
    return null;
  }

  String? _validatePassword(String value) {
    if (value.isEmpty) return 'Password is required';
    if (value.length < 8) return 'Password must be at least 8 characters';
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Password must contain at least one uppercase letter';
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Password must contain at least one number';
    }
    if (!RegExp(r'[!@#\$&*~%^()_\-+=\[\]{};:,.<>?/\\|]').hasMatch(value)) {
      return 'Password must contain at least one special character';
    }
    return null;
  }

  String? _validateConfirmPassword(String value) {
    if (value.isEmpty) return 'Please confirm your password';
    if (value != passwordController.text) return 'Passwords do not match';
    return null;
  }

  bool get _isFormValid =>
      _validateName(nameController.text) == null &&
      _validateEmail(emailController.text) == null &&
      _validatePassword(passwordController.text) == null &&
      _validateConfirmPassword(confirmPasswordController.text) == null;

  bool _validateAll() {
    final ne = _validateName(nameController.text);
    final ee = _validateEmail(emailController.text);
    final pe = _validatePassword(passwordController.text);
    final cpe = _validateConfirmPassword(confirmPasswordController.text);
    setState(() {
      nameError = ne;
      emailError = ee;
      passwordError = pe;
      confirmPasswordError = cpe;
    });
    return ne == null && ee == null && pe == null && cpe == null;
  }

  Future<void> signup() async {
    if (!_validateAll()) return;

    try {
      setState(() => loading = true);

      final response = await supabase.auth.signUp(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
        data: {'full_name': nameController.text.trim(), 'role': role},
      );

      final user = response.user;
      if (user == null) throw Exception("User creation failed");

      if (!mounted) return;

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green),
              SizedBox(width: 8),
              Text("Success"),
            ],
          ),
          content: const Text("Signup completed successfully!"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // close popup
                Navigator.pop(context); // back to login page
              },
              child: const Text("OK"),
            ),
          ],
        ),
      );
    } on AuthException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.message)));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  Widget roleCard({
    required String value,
    required String title,
    required IconData icon,
  }) {
    final selected = role == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => role = value),
        child: Container(
          height: 80,
          decoration: BoxDecoration(
            color: selected ? const Color(0xFFEAF2FF) : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selected
                  ? const Color(0xFFB8D1FF)
                  : const Color(0xFFE0E0E0),
              width: 1.5,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 20, color: const Color(0xFF034EA2)),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF231F20),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(
      text,
      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
    ),
  );

  // ── Single password rule row (live tick/cross)
  Widget _passwordRuleRow(String label, bool passed) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        children: [
          Icon(
            passed ? Icons.check_circle : Icons.cancel,
            size: 14,
            color: passed ? const Color(0xFF2E7D32) : const Color(0xFFB0B0B0),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: passed ? const Color(0xFF2E7D32) : const Color(0xFF9E9E9E),
            ),
          ),
        ],
      ),
    );
  }

  Widget _ruleChip(String text, bool passed) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: passed
            ? Colors.green.withOpacity(0.1)
            : Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: passed ? Colors.green : Colors.red),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            passed ? Icons.check : Icons.close,
            size: 14,
            color: passed ? Colors.green : Colors.red,
          ),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: passed ? Colors.green : Colors.red,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 768;

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: Column(
        children: [
          // Mobile top banner
          if (isMobile)
            Container(
              width: double.infinity,
              color: AppColors.yellow,
              padding: const EdgeInsets.symmetric(vertical: 30),
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Join Sigmanix Tech",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

          Expanded(
            child: Row(
              children: [
                // Desktop left panel
                if (!isMobile)
                  Expanded(
                    child: Container(
                      color: AppColors.yellow,
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              "Join Sigmanix Tech",
                              style: TextStyle(
                                fontSize: 42,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                height: 1.1,
                              ),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              "Find the job that matches your skills\nor hire top talent for your company",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.white.withValues(alpha: 0.9),
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                // Form panel
                Expanded(
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width,
                    height: MediaQuery.of(context).size.height,
                    child: Center(
                      child: ScrollConfiguration(
                        behavior: const ScrollBehavior().copyWith(
                          scrollbars: false,
                        ),
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          padding: const EdgeInsets.all(20),
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 420),
                            child: Container(
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(24),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.08),
                                    blurRadius: 30,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  // Logo
                                  Center(
                                    child: Image.asset(
                                      'assets/images/logo.png',
                                      height: 60,
                                    ),
                                  ),
                                  const SizedBox(height: 16),

                                  // Heading
                                  const Center(
                                    child: Text(
                                      "Create your account",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  const Center(
                                    child: Text(
                                      "Join Sigmanix Hiring Platform today.",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 12),

                                  // Role cards
                                  Row(
                                    children: [
                                      Expanded(
                                        child: roleCard(
                                          value: "candidate",
                                          title: "Candidate",
                                          icon: Icons.person_outline,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: roleCard(
                                          value: "recruiter",
                                          title: "Recruiter",
                                          icon: Icons.work_outline,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 14),

                                  // Full Name
                                  _label("Full Name"),
                                  TextField(
                                    controller: nameController,
                                    onChanged: (_) =>
                                        setState(() => nameError = null),
                                    decoration: InputDecoration(
                                      hintText: "Enter your full name",
                                      isDense: true,
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 14,
                                            vertical: 12,
                                          ),
                                      errorText: nameError,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 12),

                                  // Email
                                  _label("Email Address"),
                                  TextField(
                                    controller: emailController,
                                    keyboardType: TextInputType.emailAddress,
                                    onChanged: (_) =>
                                        setState(() => emailError = null),
                                    decoration: InputDecoration(
                                      hintText: "Enter your email",
                                      errorText: emailError,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 12),

                                  //  Password
                                  _label("Password"),
                                  TextField(
                                    controller: passwordController,
                                    obscureText: obscurePassword,
                                    // re-evaluate confirm match too when password changes
                                    onChanged: (value) {
                                      setState(() {
                                        passwordError = null;
                                        if (confirmPasswordController
                                            .text
                                            .isNotEmpty) {
                                          confirmPasswordError =
                                              _validateConfirmPassword(
                                                confirmPasswordController.text,
                                              );
                                        }
                                      });
                                    },
                                    decoration: InputDecoration(
                                      hintText: "At least 8 characters",
                                      errorText: passwordError,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      suffixIcon: IconButton(
                                        icon: Icon(
                                          obscurePassword
                                              ? Icons.visibility_off_outlined
                                              : Icons.visibility_outlined,
                                        ),
                                        onPressed: () => setState(
                                          () => obscurePassword =
                                              !obscurePassword,
                                        ),
                                      ),
                                    ),
                                  ),

                                  // Password Rules
                                  Padding(
                                    padding: const EdgeInsets.only(top: 8),
                                    child: Wrap(
                                      spacing: 4,
                                      children: [
                                        Text(
                                          "8+ chars",
                                          style: TextStyle(
                                            color: hasMinLength
                                                ? Colors.green
                                                : Colors.red,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        Text(
                                          "•",
                                          style: TextStyle(
                                            color: Colors.grey.shade600,
                                          ),
                                        ),
                                        Text(
                                          "Uppercase",
                                          style: TextStyle(
                                            color: hasUppercase
                                                ? Colors.green
                                                : Colors.red,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        Text(
                                          "•",
                                          style: TextStyle(
                                            color: Colors.grey.shade600,
                                          ),
                                        ),
                                        Text(
                                          "Number",
                                          style: TextStyle(
                                            color: hasNumber
                                                ? Colors.green
                                                : Colors.red,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        Text(
                                          "•",
                                          style: TextStyle(
                                            color: Colors.grey.shade600,
                                          ),
                                        ),
                                        Text(
                                          "Special Character",
                                          style: TextStyle(
                                            color: hasSpecialChar
                                                ? Colors.green
                                                : Colors.red,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(height: 12),

                                  // Confirm Password
                                  _label("Confirm Password"),
                                  TextField(
                                    controller: confirmPasswordController,
                                    obscureText: obscureConfirm,
                                    onChanged: (value) {
                                      setState(() {
                                        confirmPasswordError =
                                            _validateConfirmPassword(value);
                                      });
                                    },
                                    decoration: InputDecoration(
                                      hintText: "Re-enter your password",
                                      errorText: confirmPasswordError,
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      suffixIcon: IconButton(
                                        icon: Icon(
                                          obscureConfirm
                                              ? Icons.visibility_off_outlined
                                              : Icons.visibility_outlined,
                                        ),
                                        onPressed: () => setState(
                                          () =>
                                              obscureConfirm = !obscureConfirm,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 16),

                                  // Create Account button
                                  SizedBox(
                                    height: 40,
                                    child: ElevatedButton(
                                      onPressed: loading || !_isFormValid
                                          ? null
                                          : signup,
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.yellow,
                                        foregroundColor: AppColors.white,
                                        disabledBackgroundColor: AppColors
                                            .yellow
                                            .withValues(alpha: 0.4),
                                        disabledForegroundColor: Colors.white70,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                      ),
                                      child: loading
                                          ? const CircularProgressIndicator(
                                              color: Colors.white,
                                              strokeWidth: 2,
                                            )
                                          : const Text(
                                              "Create Account",
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                    ),
                                  ),
                                  const SizedBox(height: 12),

                                  // Sign in link
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const Text(
                                         "Already have an account? ",
                                        style: TextStyle(fontSize: 14),
                                      ),
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pushReplacement(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    const LoginScreen(),
                                              ),
                                            ),
                                        style: TextButton.styleFrom(
                                          padding: EdgeInsets.zero,
                                          minimumSize: const Size(0, 0),
                                          tapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                        ),
                                        child: Text(
                                          "Sign In",
                                          style: TextStyle(
                                            color: AppColors.yellow,
                                            fontWeight: FontWeight.w700,
                                            fontSize: 14,
                                            decoration:
                                                TextDecoration.underline,
                                            decorationColor: AppColors.yellow,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
