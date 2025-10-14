import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

///Validation formulaire
class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _name = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();

///Afficher/masquer password
  bool _obscure1 = true;
  bool _obscure2 = true;
  bool _loading = false;

  ///Checkbox rgpd
  bool _acceptedPrivacy = false;
  bool _privacyTouched = false;

  ///Pour libérer la mémoire
  @override
  void dispose() {
    _email.dispose();
    _name.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  ///Flux du bouton 'Create an account' - _submit()
  Future<void> _submit() async {
    
    ///Validation du formulaire
    final valid = _formKey.currentState!.validate();
    final privacyOk = _acceptedPrivacy;
    setState(() => _privacyTouched = true);

    if (!valid || !privacyOk) return;

    setState(() => _loading = true);
    try {
      await AuthService.instance.signUp(
        email: _email.text.trim(),
        password: _password.text,
        fullName: _name.text.trim(),
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Account created!')),
      );
      Navigator.pop(context); /// Retour homepage
    } on FirebaseAuthException catch (e) {
      final msg = AuthService.instance.parseError(e);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Erro ao criar conta')),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Signup"),
        automaticallyImplyLeading: true,
      ),
      backgroundColor: Colors.amber,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          "Create an account",
                          textAlign: TextAlign.center,
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 16),

                        /// Nom
                        TextFormField(
                          controller: _name,
                          textCapitalization: TextCapitalization.words,
                          decoration: const InputDecoration(
                            labelText: 'Full name *',
                            border: OutlineInputBorder(),
                          ),
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) {
                              return 'Insert your full name *';
                            }
                            if (v.trim().length < 2) {
                              return 'Name too short';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),

                        ///Email
                        TextFormField(
                          controller: _email,
                          keyboardType: TextInputType.emailAddress,
                          decoration: const InputDecoration(
                            labelText: 'E-mail',
                            border: OutlineInputBorder(),
                          ),
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) {
                              return 'Insert your email';
                            }
                            if (!v.contains('@')) return 'Email invalid';
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),

                        /// Password
                        TextFormField(
                          controller: _password,
                          obscureText: _obscure1,
                          decoration: InputDecoration(
                            labelText: 'Password *',
                            border: const OutlineInputBorder(),
                            suffixIcon: IconButton(
                              tooltip: _obscure1
                                  ? 'Insert password'
                                  : 'Hide password',
                              onPressed: () =>
                                  setState(() => _obscure1 = !_obscure1),
                              icon: Icon(
                                  _obscure1 ? Icons.visibility : Icons.visibility_off),
                            ),
                          ),
                          validator: (v) {
                            if (v == null || v.isEmpty) {
                              return 'Please enter a password';
                            }
                            if (v.length < 6) {
                              return 'Minimum 6 characters';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),

                        /// Confirmation
                        TextFormField(
                          controller: _confirm,
                          obscureText: _obscure2,
                          decoration: InputDecoration(
                            labelText: 'Confirm password *',
                            border: const OutlineInputBorder(),
                            suffixIcon: IconButton(
                              tooltip: _obscure2
                                  ? 'Please enter password'
                                  : 'Hide password',
                              onPressed: () =>
                                  setState(() => _obscure2 = !_obscure2),
                              icon: Icon(
                                  _obscure2 ? Icons.visibility : Icons.visibility_off),
                            ),
                          ),
                          validator: (v) {
                            if (v == null || v.isEmpty) {
                              return 'Confirm password';
                            }
                            if (v != _password.text) {
                              return 'Password not correct';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),

                        ///RGPD
                        CheckboxListTile(
                          value: _acceptedPrivacy,
                          onChanged: (v) => setState(() {
                            _acceptedPrivacy = v ?? false;
                            _privacyTouched = true;
                          }),
                          controlAffinity: ListTileControlAffinity.leading,
                          title: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'I accept the Privacy Policy',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF212121),
                                    fontFamily: 'Roboto',
                                  ),
                                ),
                              ),
                              const
                              SizedBox(width: 6),
                              Text('*', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                            ],
                          ),
                          subtitle: (!_acceptedPrivacy && _privacyTouched)
                              ? const Text('Required to create an account', style: TextStyle(color: Colors.red))
                              : null,
                        ),

                        /// Button créer compte
                        FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.amber,
                            foregroundColor: Colors.black,
                            textStyle:
                            const TextStyle(fontWeight: FontWeight.w700),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          onPressed: _loading ? null : _submit,
                          child: _loading
                              ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white),
                          )
                              : const Text("Create an account"),
                        ),
                        const SizedBox(height: 8),

                        /// Retour login
                        OutlinedButton(
                          onPressed: _loading
                              ? null
                              : () => Navigator.pop(context),
                          child: const Text("I already have an account — Login", style: TextStyle(color: Colors.black),
                        ),
                        )],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}


