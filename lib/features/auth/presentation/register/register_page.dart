import 'package:authy_sim/features/auth/auth.dart';
import 'package:authy_sim/features/auth/presentation/register/register_state.dart';
import 'package:authy_sim/features/auth/presentation/ui/gender_notifier_provider.dart';
import 'package:authy_sim/features/auth/presentation/ui/radio_button_gender.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class RegisterPage extends ConsumerWidget {
  RegisterPage({super.key});

  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final firstNameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final dobCtrl = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(registerControllerProvider);
    final gender = ref.watch(genderNotifierProvider);

    ref.listen(registerControllerProvider, (prev, next) {
      if (next.error != null && next.error != prev?.error) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(next.error!)));
      }
    });

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF00020A),
              Color(0xFF01051B),
              Color(0xFF05062C),
              Color(0xFF0D053D),
              Color(0xFF1A0746),
              Color(0xFF26074F),
              Color(0xFF320757),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 40),

                const Text(
                  "Create Account",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 30),

                _field(emailCtrl, "Email", Icons.email),
                const SizedBox(height: 16),

                _field(passwordCtrl, "Password", Icons.lock, isPassword: true),
                const SizedBox(height: 16),

                _field(firstNameCtrl, "First name", Icons.person),
                const SizedBox(height: 16),

                _field(lastNameCtrl, "Last name", Icons.person_outline),
                const SizedBox(height: 16),

                _field(phoneCtrl, "Phone", Icons.phone),
                const SizedBox(height: 16),

                _field(dobCtrl, "Date of birth (YYYY-MM-DD)", Icons.cake),
                const SizedBox(height: 24),

                const GenderSelector(),

                const SizedBox(height: 30),

                state.isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : _registerButton(ref, gender, state),

                const SizedBox(height: 20),

                const SizedBox(height: 30),

                TextButton(
                  onPressed: () => context.go('/login'),
                  child: const Text(
                    "Already have an account? Login",
                    style: TextStyle(color: Color(0xFF8B5CF6)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _registerButton(WidgetRef ref, String? gender, RegisterState state) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          backgroundColor: Colors.orangeAccent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        onPressed: state.isLoading ? null : () {
          ref
              .read(registerControllerProvider.notifier)
              .register(
                emailCtrl.text,
                passwordCtrl.text,
                firstNameCtrl.text,
                lastNameCtrl.text,
                dobCtrl.text,
                gender ?? "MALE",
                phoneCtrl.text,
              );
        },
        child: const Text(
          "Create account",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _field(
    TextEditingController ctrl,
    String label,
    IconData icon, {
    bool isPassword = false,
  }) {
    return TextField(
      controller: ctrl,
      obscureText: isPassword,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.white),
        labelStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: const Color(0xFF01051B),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
