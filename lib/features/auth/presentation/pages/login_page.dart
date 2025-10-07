import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/kids_theme.dart';
import '../../../../core/widgets/kids_card.dart';
import '../../../../core/widgets/kids_confetti.dart';
import '../bloc/login_bloc.dart';
import '../bloc/auth_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with TickerProviderStateMixin {
  late AnimationController _heroController;
  late AnimationController _formController;
  late Animation<double> _heroAnimation;
  late Animation<double> _formAnimation;
  
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    
    _heroController = AnimationController(
      duration: KidsTheme.emphaticAnimation,
      vsync: this,
    );
    
    _formController = AnimationController(
      duration: KidsTheme.regularAnimation,
      vsync: this,
    );
    
    _heroAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _heroController,
      curve: KidsTheme.fastOutSlowIn,
    ));
    
    _formAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _formController,
      curve: KidsTheme.easeInOutCubic,
    ));
    
    // Start animations
    _heroController.forward();
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        _formController.forward();
      }
    });
  }

  @override
  void dispose() {
    _heroController.dispose();
    _formController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: KidsTheme.indigoToSky,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(KidsTheme.space24),
            child: Column(
              children: [
                const SizedBox(height: KidsTheme.space32),
                _buildHeroSection(),
                const SizedBox(height: KidsTheme.space32),
                _buildLoginForm(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeroSection() {
    return AnimatedBuilder(
      animation: _heroAnimation,
      builder: (context, child) {
        return Transform.scale(
          scale: _heroAnimation.value,
          child: Opacity(
            opacity: _heroAnimation.value,
            child: Column(
              children: [
                // Friendly character placeholder
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(60),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.3),
                      width: 2,
                    ),
                  ),
                  child: const Icon(
                    Icons.school_rounded,
                    size: 60,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: KidsTheme.space16),
                Text(
                  'Welcome Back!',
                  style: KidsTextStyles.displayMedium.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: KidsTheme.space8),
                Text(
                  'Let\'s continue your learning journey',
                  style: KidsTextStyles.bodyLarge.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLoginForm() {
    return AnimatedBuilder(
      animation: _formAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, 50 * (1 - _formAnimation.value)),
          child: Opacity(
            opacity: _formAnimation.value,
            child: KidsCard(
              backgroundColor: Colors.white,
              padding: const EdgeInsets.all(KidsTheme.space24),
              child: BlocConsumer<LoginBloc, LoginState>(
                listener: (context, state) {
                  if (state.status == LoginStatus.failure && state.errorMessage != null) {
                    _showErrorSnackBar(context, state.errorMessage!);
                    _shakeForm();
                  }
                  if (state.status == LoginStatus.success && state.user != null) {
                    _showSuccessConfetti();
                    HapticFeedback.lightImpact();
                    // Notify AuthBloc about successful login
                    context.read<AuthBloc>().add(AuthLoginSuccess(state.user!));
                    // Navigation will be handled by the router based on auth state
                  }
                },
                builder: (context, state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        'Sign In',
                        style: KidsTextStyles.headlineLarge.copyWith(
                          color: KidsTheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: KidsTheme.space24),
                      _buildPhoneField(state),
                      const SizedBox(height: KidsTheme.space16),
                      _buildPasswordField(state),
                      const SizedBox(height: KidsTheme.space24),
                      _buildLoginButton(state),
                    ],
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPhoneField(LoginState state) {
    return TextFormField(
      controller: _phoneController,
      keyboardType: TextInputType.phone,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        labelText: 'Phone',
        hintText: 'Enter your phone',
        prefixIcon: const Icon(Icons.phone_rounded),
        filled: true,
        fillColor: KidsTheme.background,
      ),
      onChanged: (value) => context.read<LoginBloc>().add(PhoneChanged(value)),
    );
  }

  Widget _buildPasswordField(LoginState state) {
    return TextFormField(
      controller: _passwordController,
      obscureText: _obscurePassword,
      textInputAction: TextInputAction.done,
      decoration: InputDecoration(
        labelText: 'Password',
        hintText: 'Enter your password',
        prefixIcon: const Icon(Icons.lock_rounded),
        suffixIcon: IconButton(
          icon: Icon(
            _obscurePassword ? Icons.visibility_rounded : Icons.visibility_off_rounded,
          ),
          onPressed: () {
            setState(() {
              _obscurePassword = !_obscurePassword;
            });
          },
        ),
        filled: true,
        fillColor: KidsTheme.background,
      ),
      onChanged: (value) => context.read<LoginBloc>().add(PasswordChanged(value)),
      onFieldSubmitted: (_) => _submitLogin(),
    );
  }

  Widget _buildLoginButton(LoginState state) {
    final isLoading = state.status == LoginStatus.validating;
    final canSubmit = state.status != LoginStatus.validating && 
                     state.phone.isNotEmpty && 
                     state.password.isNotEmpty;

    return KidsConfettiBurst(
      trigger: state.status == LoginStatus.success,
      child: AnimatedContainer(
        duration: KidsTheme.microAnimation,
        curve: KidsTheme.easeInOutCubic,
        child: ElevatedButton(
          onPressed: canSubmit ? _submitLogin : null,
          style: ElevatedButton.styleFrom(
            backgroundColor: canSubmit ? KidsTheme.primary : KidsTheme.primary.withValues(alpha: 0.3),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: KidsTheme.space16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(KidsTheme.radius24),
            ),
          ),
          child: isLoading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : Text(
                  'Sign In',
                  style: KidsTextStyles.labelLarge.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
        ),
      ),
    );
  }


  void _submitLogin() {
    if (_phoneController.text.isNotEmpty && _passwordController.text.isNotEmpty) {
      context.read<LoginBloc>().add(const LoginSubmitted());
    }
  }

  void _showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: KidsTheme.danger,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(KidsTheme.radius16),
        ),
      ),
    );
  }

  void _shakeForm() {
    // Simple shake animation
    _formController.forward(from: 0.8).then((_) {
      _formController.reverse().then((_) {
        _formController.forward();
      });
    });
  }

  void _showSuccessConfetti() {
    // Confetti will be triggered by the KidsConfettiBurst widget
    HapticFeedback.lightImpact();
  }
}



