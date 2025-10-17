// lib/screens/login_screen.dart
import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'register_screen.dart';
import 'forgot_password_screen.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthService _authService = AuthService();
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    final error = await _authService.signIn(
      email: _emailController.text,
      password: _passwordController.text,
    );
    setState(() => _isLoading = false);

    if (error != null) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error), backgroundColor: Colors.red),
      );
    } else {
      if (!mounted) return;
      // If sign-in succeeded the AuthWrapper (in main.dart) will navigate automatically,
      // but we can also replace to HomeScreen for immediate transition
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
        child: Center(
        child: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
    child: Form(
    key: _formKey,
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
    const Icon(Icons.lock_outline, size: 80, color: Colors.deepPurple),
    const SizedBox(height: 16),
    const Text('Welcome Back!',
    textAlign: TextAlign.center,
    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.deepPurple)),
    const SizedBox(height: 8),
    const Text('Sign in to continue', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
    const SizedBox(height: 48),

    // Email
    TextFormField(
    controller: _emailController,
    keyboardType: TextInputType.emailAddress,
    decoration: InputDecoration(
    labelText: 'Email',
    prefixIcon: const Icon(Icons.email_outlined),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    ),
    validator: (value) {
    if (value == null || value.isEmpty) return 'Please enter your email';
    if (!value.contains('@')) return 'Please enter a valid email';
    return null;
    },
    ),
    const SizedBox(height: 16),

    // Password
    TextFormField(
    controller: _passwordController,
    obscureText: _obscurePassword,
    decoration: InputDecoration(
    labelText: 'Password',
    prefixIcon: const Icon(Icons.lock_outlined),
    suffixIcon: IconButton(
    icon: Icon(_obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined),
    onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
    ),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
    ),
    validator: (value) {
    if (value == null || value.isEmpty) return 'Please enter your password';
    if (value.length < 6) return 'Password must be at least 6 characters';
    return null;
    },
    ),
    const SizedBox(height: 8),

    Align(
    alignment: Alignment.centerRight,
    child: TextButton(
    onPressed: () {
    Navigator.push(context, MaterialPageRoute(builder: (_) => const ForgotPasswordScreen()));
    },
    child: const Text('Forgot Password?'),
    ),
    ),
    const SizedBox(height: 24),

    ElevatedButton(
    onPressed: _isLoading ? null : _handleLogin,
    style: ElevatedButton.styleFrom(
    backgroundColor: Colors.deepPurple,
    padding: const EdgeInsets.symmetric(vertical: 16),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
    child: _isLoading
    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation<Color>(Colors.white)))
        : co
