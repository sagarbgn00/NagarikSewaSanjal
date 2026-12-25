import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import 'package:nagarik_sewa_sanjal/core/constants/app_colors.dart';
import 'package:nagarik_sewa_sanjal/core/utils/validators.dart';
import 'package:nagarik_sewa_sanjal/widgets/custom_text_field.dart';
import 'package:nagarik_sewa_sanjal/widgets/primary_button.dart';
import 'package:nagarik_sewa_sanjal/widgets/secondary_button.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

enum SignupRole { citizen, professional }

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  SignupRole _selectedRole = SignupRole.citizen;

  late final TapGestureRecognizer _termsTap = TapGestureRecognizer()
    ..onTap = () => _showPlaceholderDialog('Terms of Service');
  late final TapGestureRecognizer _privacyTap = TapGestureRecognizer()
    ..onTap = () => _showPlaceholderDialog('Privacy Policy');

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _termsTap.dispose();
    _privacyTap.dispose();
    super.dispose();
  }

  void _onCreateAccountPressed() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${_selectedRole == SignupRole.citizen ? 'Citizen' : 'Professional'} account setup will be available in a future sprint.',
          ),
        ),
      );
    }
  }

  void _showPlaceholderDialog(String title) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text('The $title will be added in a future sprint.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const linkStyle = TextStyle(
      color: AppColors.primaryGreen,
      fontWeight: FontWeight.w600,
      decoration: TextDecoration.underline,
    );

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'NagarikSewa Sanjal',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryGreen,
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  'Create your account',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  _selectedRole == SignupRole.citizen
                      ? 'Find trusted professionals closer to home.'
                      : 'Offer your professional services to citizens.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 32),
                Text(
                  'Create account as',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: _roleOption(
                        role: SignupRole.citizen,
                        icon: Icons.person_outline,
                        label: 'Citizen',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _roleOption(
                        role: SignupRole.professional,
                        icon: Icons.badge_outlined,
                        label: 'Professional',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                CustomTextField(
                  label: 'Full name',
                  hintText: 'Enter your full name',
                  controller: _nameController,
                  keyboardType: TextInputType.name,
                  validator: (value) =>
                      Validators.requiredField(value, 'Full name'),
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  label: 'Email',
                  hintText: 'Enter your email address',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: Validators.email,
                ),
                const SizedBox(height: 20),
                CustomTextField(
                  label: 'Password',
                  hintText: 'Create a password',
                  helperText: 'Use at least 8 characters.',
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  textInputAction: TextInputAction.done,
                  validator: Validators.password,
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: AppColors.textSecondary,
                    ),
                    onPressed: () {
                      setState(() => _obscurePassword = !_obscurePassword);
                    },
                  ),
                ),
                const SizedBox(height: 24),
                Text.rich(
                  TextSpan(
                    style: Theme.of(context).textTheme.bodyMedium,
                    children: [
                      const TextSpan(
                        text: 'By creating an account, you agree to the ',
                      ),
                      TextSpan(
                        text: 'Terms of Service',
                        style: linkStyle,
                        recognizer: _termsTap,
                      ),
                      const TextSpan(text: ' and '),
                      TextSpan(
                        text: 'Privacy Policy',
                        style: linkStyle,
                        recognizer: _privacyTap,
                      ),
                      const TextSpan(text: '.'),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                PrimaryButton(
                  text: 'Create Account',
                  onPressed: _onCreateAccountPressed,
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Already have an account?',
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                    SecondaryButton(
                      text: 'Log in',
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _roleOption({
    required SignupRole role,
    required IconData icon,
    required String label,
  }) {
    final colors = Theme.of(context).colorScheme;
    final isSelected = _selectedRole == role;

    return OutlinedButton(
      onPressed: () => setState(() => _selectedRole = role),
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        foregroundColor: isSelected ? colors.onPrimaryContainer : colors.onSurface,
        backgroundColor: isSelected ? colors.primaryContainer : colors.surface,
        side: BorderSide(
          color: isSelected ? colors.primary : colors.outlineVariant,
          width: isSelected ? 2 : 1,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      child: Column(
        children: [
          Icon(icon),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
