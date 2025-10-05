
import 'package:flutter/material.dart';

class UserInputDemo extends StatefulWidget {
  const UserInputDemo({super.key});

  @override
  State<UserInputDemo> createState() => _UserInputDemoState();
}

class _UserInputDemoState extends State<UserInputDemo> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  String _livePreview = '';

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Travail à faire - S4')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // TextField demo with onChanged/onSubmitted
            const Text('TextField (onChanged / onSubmitted):', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            TextField(
              decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'Tapez quelque chose...'),
              onChanged: (v) => setState(() => _livePreview = v),
              onSubmitted: (v) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('onSubmitted: $v')));
              },
            ),
            const SizedBox(height: 8),
            Text('Live preview: ${_livePreview.isEmpty ? '(vide)' : _livePreview}'),

            const SizedBox(height: 24),
            const Divider(),

            // TextFormField + Form demo
            const SizedBox(height: 8),
            const Text('Form + TextFormField (validation / save / reset):', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _nameCtrl,
                    decoration: const InputDecoration(labelText: 'Nom', border: OutlineInputBorder()),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Nom requis' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
                    validator: (v) {
                      if (v == null || v.trim().isEmpty) return 'Email requis';
                      if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+\$').hasMatch(v)) return 'Email invalide';
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Formulaire valide — enregistré (démo)')),
                              );
                            }
                          },
                          child: const Text('Enregistrer'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            _formKey.currentState!.reset();
                            _nameCtrl.clear();
                            _emailCtrl.clear();
                            setState(() {});
                          },
                          child: const Text('Réinitialiser'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
