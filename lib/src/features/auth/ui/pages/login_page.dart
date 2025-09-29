import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_attendance/src/features/auth/viewmodels/providers.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    if (!_formKey.currentState!.validate()) return;
    final notifier = ref.read(authViewModelProvider.notifier);
    final success = await notifier.signIn(
      _emailCtrl.text.trim(),
      _passCtrl.text.trim(),
    );
    if (!mounted) return;
    if (success) Navigator.pushReplacementNamed(context, '/dashboard');
  }

  Future<void> _googleSignIn() async {
    final notifier = ref.read(authViewModelProvider.notifier);
    final success = await notifier.signInWithGoogle();
    if (!mounted) return;
    if (success) Navigator.pushReplacementNamed(context, '/dashboard');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const FlutterLogo(size: 100),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _emailCtrl,
                  decoration: const InputDecoration(labelText: 'Email'),
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) =>
                      ref.read(authViewModelProvider.notifier).validateEmail(v),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _passCtrl,
                  decoration: const InputDecoration(labelText: 'Password'),
                  obscureText: true,
                  validator: (v) => ref
                      .read(authViewModelProvider.notifier)
                      .validatePassword(v),
                ),
                const SizedBox(height: 24),
                Consumer(
                  builder: (context, wref, child) {
                    final state = wref.watch(authViewModelProvider);
                    return Column(
                      children: [
                        if (state.error != null) ...[
                          Text(
                            state.error!,
                            style: const TextStyle(color: Colors.red),
                          ),
                          const SizedBox(height: 8),
                        ],
                        ElevatedButton(
                          onPressed: state.loading ? null : _signIn,
                          child: state.loading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              : const SizedBox(
                                  width: double.infinity,
                                  child: Center(child: Text('Sign in')),
                                ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 12),
                Consumer(
                  builder: (context, wref, child) {
                    final state = wref.watch(authViewModelProvider);
                    return OutlinedButton(
                      onPressed: state.loading ? null : _googleSignIn,
                      child: const SizedBox(
                        width: double.infinity,
                        child: Center(child: Text('Sign in with Google')),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/signup'),
                  child: const Text("Don't have an account? Sign up"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
