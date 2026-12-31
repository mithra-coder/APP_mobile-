import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/user_profile.dart';
import '../widgets/heritage_card.dart';
import '../widgets/kolam_pattern.dart';

/// Registration screen for MarabuBridge supporting name, email, phone number,
/// password, and user role selection (Artisan or Learner).
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({
    super.key,
    required this.onRegistered,
    this.initialProfile,
  });

  final ValueChanged<UserProfile> onRegistered;
  final UserProfile? initialProfile;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  final TextEditingController _passwordController = TextEditingController();

  late UserRole _selectedRole;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    _nameController =
        TextEditingController(text: widget.initialProfile?.name ?? '');
    _emailController =
        TextEditingController(text: widget.initialProfile?.email ?? '');
    _phoneController =
        TextEditingController(text: widget.initialProfile?.phone ?? '');
    _selectedRole = widget.initialProfile?.role ?? UserRole.learner;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    final trimmed = value?.trim() ?? '';
    if (trimmed.length < 2) {
      return 'Please enter your full name';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    final trimmed = value?.trim() ?? '';
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailRegex.hasMatch(trimmed)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  String? _validatePhone(String? value) {
    final digits = (value ?? '').replaceAll(RegExp(r'\D'), '');
    if (digits.length < 10 || digits.length > 15) {
      return 'Enter a valid 10–15 digit phone number';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if ((value ?? '').length < 6) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    final profile = UserProfile(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      role: _selectedRole,
      createdAt: DateTime.now().toUtc(),
    );
    widget.onRegistered(profile);
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Join MarabuBridge')),
      body: KolamBackdrop(
        opacity: 0.05,
        child: SafeArea(
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
              children: [
                Center(
                  child: Column(
                    children: [
                      const MandalaBadge(size: 56),
                      const SizedBox(height: 10),
                      Text(
                        'Create Account',
                        style: theme.textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        AppConstants.appTagline,
                        style: theme.textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                const TempleBorderDivider(verticalPadding: 16),
                Text('I am joining as', style: theme.textTheme.titleMedium),
                const SizedBox(height: 10),
                Row(
                  children: UserRole.values.map((role) {
                    final isSelected = _selectedRole == role;
                    final icon = role == UserRole.artisan
                        ? Icons.handyman_outlined
                        : Icons.school_outlined;
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(
                          right: role == UserRole.artisan ? 6 : 0,
                          left: role == UserRole.learner ? 6 : 0,
                        ),
                        child: HeritageCard(
                          onTap: () => setState(() => _selectedRole = role),
                          padding: const EdgeInsets.all(14),
                          backgroundColor: isSelected
                              ? colors.primary.withValues(alpha: 0.12)
                              : colors.surfaceContainerLow,
                          borderColor:
                              isSelected ? colors.primary : colors.outline,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    icon,
                                    color: isSelected
                                        ? colors.primary
                                        : colors.onSurfaceVariant,
                                    size: 22,
                                  ),
                                  const Spacer(),
                                  Icon(
                                    isSelected
                                        ? Icons.check_circle
                                        : Icons.radio_button_unchecked,
                                    color: isSelected
                                        ? colors.primary
                                        : colors.outline,
                                    size: 20,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(
                                role.label,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: isSelected
                                      ? colors.primary
                                      : colors.onSurface,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                role.description,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: _nameController,
                  textInputAction: TextInputAction.next,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Full Name',
                    hintText: 'Enter your name',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  validator: _validateName,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Email Address',
                    hintText: 'you@example.com',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  validator: _validateEmail,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(
                    labelText: 'Phone Number',
                    hintText: '10-digit mobile number',
                    prefixIcon: Icon(Icons.phone_outlined),
                  ),
                  validator: _validatePhone,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  textInputAction: TextInputAction.done,
                  onFieldSubmitted: (_) => _submit(),
                  decoration: InputDecoration(
                    labelText: 'Password',
                    hintText: 'At least 6 characters',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      tooltip:
                          _obscurePassword ? 'Show password' : 'Hide password',
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                      onPressed: () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                    ),
                  ),
                  validator: _validatePassword,
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _submit,
                    icon: const Icon(Icons.person_add_outlined),
                    label: Text('Register as ${_selectedRole.label}'),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Profile details stay saved locally on your device. Passwords are never stored in plain text.',
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
