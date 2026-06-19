import 'package:flutter/material.dart';

class LockScreen extends StatefulWidget {
  const LockScreen({super.key});
  @override
  State<LockScreen> createState() => _LockScreenState();
}

class _LockScreenState extends State<LockScreen> {
  String _pin = '';
  final _correct = '1234';

  void _press(String key) {
    if (_pin.length < 4) {
      setState(() => _pin += key);
      if (_pin.length == 4) {
        if (_pin == _correct) {
          Navigator.pop(context);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('PIN salah!'), backgroundColor: Colors.red));
          setState(() => _pin = '');
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final keys = ['1', '2', '3', '4', '5', '6', '7', '8', '9', '', '0', 'del'];
    return Scaffold(
      body: SafeArea(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Spacer(),
          Icon(Icons.lock_outline, size: 64, color: Theme.of(context).colorScheme.primary),
          const SizedBox(height: 24),
          const Text('Layar Terkunci', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Masukkan PIN untuk membuka'),
          const SizedBox(height: 24),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(4, (i) => Container(margin: const EdgeInsets.symmetric(horizontal: 8), width: 16, height: 16, decoration: BoxDecoration(shape: BoxShape.circle, color: i < _pin.length ? Theme.of(context).colorScheme.primary : Colors.grey[300])))),
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, childAspectRatio: 1.5, crossAxisSpacing: 8, mainAxisSpacing: 8),
              itemCount: keys.length,
              itemBuilder: (context, i) {
                final k = keys[i];
                if (k.isEmpty) return const SizedBox.shrink();
                if (k == 'del') return IconButton(onPressed: () { if (_pin.isNotEmpty) setState(() => _pin = _pin.substring(0, _pin.length - 1)); }, icon: const Icon(Icons.backspace_outlined, size: 28));
                return Material(color: Theme.of(context).colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(12), child: InkWell(borderRadius: BorderRadius.circular(12), onTap: () => _press(k), child: Center(child: Text(k, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)))));
              },
            ),
          ),
          const Spacer(),
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          const SizedBox(height: 20),
        ]),
      ),
    );
  }
}
