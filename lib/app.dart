import 'dart:math' as math;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/utils/medicine_time.dart';
import 'core/theme/app_theme.dart';
import 'core/services/notification_service.dart';
import 'domain/entities/medicine.dart';
import 'presentation/providers/app_providers.dart';

class MediReminderApp extends StatelessWidget {
  const MediReminderApp({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = context.watch<AppProvider>().isDarkMode;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MediReminder',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: const _StartupFlow(),
      builder: (context, child) => LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth <= 600 || child == null) {
            return child ?? const SizedBox.shrink();
          }
          final phoneWidth = math.min(390.0, constraints.maxWidth - 64);
          final phoneHeight = math.min(844.0, constraints.maxHeight - 48);
          return ColoredBox(
            color: const Color(0xFFE7EAF0),
            child: Center(
              child: Container(
                width: phoneWidth,
                height: phoneHeight,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF17191F),
                  borderRadius: BorderRadius.circular(42),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.25),
                      blurRadius: 28,
                      offset: const Offset(0, 14),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(34),
                  child: child,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _StartupFlow extends StatefulWidget {
  const _StartupFlow();

  @override
  State<_StartupFlow> createState() => _StartupFlowState();
}

class _StartupFlowState extends State<_StartupFlow> {
  int stage = 0;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    if (provider.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (provider.firebaseSetupError != null) {
      return _FirebaseSetupScreen(message: provider.firebaseSetupError!);
    }

    if (provider.isSignedIn) return const MainShell();

    return switch (stage) {
      0 => _SplashScreen(onNext: () => setState(() => stage = 1)),
      1 => _OnboardingScreen(onNext: () => setState(() => stage = 2)),
      2 => _AuthScreen(onNext: () => setState(() => stage = 3)),
      _ => _AuthScreen(onNext: () => setState(() => stage = 2)),
    };
  }
}

class _FirebaseSetupScreen extends StatelessWidget {
  const _FirebaseSetupScreen({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MediReminder setup')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off_outlined, size: 48),
              const SizedBox(height: 16),
              const Text(
                'Connect Firebase to use the real Chrome app',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              Text(
                message,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Add a Firebase Web app and place its web configuration in '
                'assets/firebase/firebase_web_config.json. Then restart Chrome.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SplashScreen extends StatelessWidget {
  const _SplashScreen({required this.onNext});
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.navy,
      body: Center(
        child: FutureBuilder(
          future: Future<void>.delayed(const Duration(milliseconds: 800)),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done) {
              WidgetsBinding.instance.addPostFrameCallback((_) => onNext());
            }
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: AppTheme.lime,
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: const Icon(
                    Icons.medication_rounded,
                    size: 52,
                    color: AppTheme.navy,
                  ),
                ),
                const SizedBox(height: 18),
                const Text(
                  'MediReminder',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Never miss a dose again',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _OnboardingScreen extends StatelessWidget {
  const _OnboardingScreen({required this.onNext});
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final illustrationSize = MediaQuery.sizeOf(context).height < 700
        ? 180.0
        : 220.0;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'MediReminder',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                ),
              ),
              const Spacer(),
              Container(
                width: illustrationSize,
                height: illustrationSize,
                decoration: const BoxDecoration(
                  color: Color(0xFFEAF0FF),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.notifications_active_rounded,
                  size: 100,
                  color: AppTheme.navy,
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'Smart medicine reminders',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(
                'Set your medicine schedule once and get notified on time, every day.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppTheme.muted),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: onNext,
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Get started'),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AuthScreen extends StatefulWidget {
  const _AuthScreen({required this.onNext});
  final VoidCallback onNext;

  @override
  State<_AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<_AuthScreen> {
  bool createAccount = false;
  bool forgotPassword = false;
  bool isSubmitting = false;
  final name = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();

  Future<void> _submit() async {
    final provider = context.read<AppProvider>();
    final enteredEmail = email.text.trim();
    if (enteredEmail.isEmpty || !enteredEmail.contains('@')) {
      _showMessage('Enter a valid email address.');
      return;
    }

    setState(() => isSubmitting = true);
    String? error;
    try {
      if (forgotPassword) {
        error = await provider.sendPasswordReset(enteredEmail);
        if (error == null && mounted) {
          setState(() => forgotPassword = false);
          _showMessage('Password reset link sent to $enteredEmail.');
        }
      } else if (createAccount) {
        if (name.text.trim().isEmpty) {
          error = 'Enter your name.';
        } else if (password.text.length < 6) {
          error = 'Password must be at least 6 characters.';
        } else if (password.text != confirmPassword.text) {
          error = 'Passwords do not match.';
        } else {
          error = await provider.createAccount(
            name: name.text,
            email: enteredEmail,
            password: password.text,
          );
        }
      } else {
        if (password.text.isEmpty) {
          error = 'Enter your password.';
        } else {
          error = await provider.signIn(
            email: enteredEmail,
            password: password.text,
          );
        }
      }
      if (error != null && mounted) _showMessage(error);
    } catch (error) {
      if (mounted) _showMessage('Could not complete the request: $error');
    } finally {
      if (mounted) setState(() => isSubmitting = false);
    }
  }

  Future<void> _googleSubmit() async {
    setState(() => isSubmitting = true);
    try {
      final error = await context.read<AppProvider>().signInWithGoogle();
      if (error != null && mounted) _showMessage(error);
    } catch (error) {
      if (mounted) _showMessage('Google sign-in failed: $error');
    } finally {
      if (mounted) setState(() => isSubmitting = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.read<AppProvider>();
    return Scaffold(
      appBar: AppBar(
        leading: forgotPassword
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => setState(() => forgotPassword = false),
              )
            : null,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'MediReminder',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 32),
              Text(
                forgotPassword
                    ? 'Forgot password?'
                    : createAccount
                    ? 'Create account'
                    : 'Welcome back',
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                forgotPassword
                    ? 'Enter your email to receive a password reset link.'
                    : 'Sign in to manage your medicines and reminders.',
                style: const TextStyle(color: AppTheme.muted),
              ),
              if (createAccount) ...[
                const SizedBox(height: 24),
                TextField(
                  controller: name,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(labelText: 'Full name'),
                ),
              ],
              const SizedBox(height: 20),
              TextField(
                controller: email,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email_outlined),
                ),
              ),
              if (!forgotPassword) ...[
                const SizedBox(height: 14),
                TextField(
                  controller: password,
                  obscureText: true,
                  autofillHints: const [AutofillHints.password],
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    prefixIcon: Icon(Icons.lock_outline),
                  ),
                ),
                if (createAccount) ...[
                  const SizedBox(height: 14),
                  TextField(
                    controller: confirmPassword,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Confirm password',
                      prefixIcon: Icon(Icons.lock_outline),
                    ),
                  ),
                ],
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => setState(() => forgotPassword = true),
                    child: const Text('Forgot password?'),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: isSubmitting ? null : _submit,
                child: isSubmitting
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(
                        forgotPassword
                            ? 'Send reset link'
                            : createAccount
                            ? 'Create account'
                            : 'Sign in',
                      ),
              ),
              if (!forgotPassword && provider.firebaseAvailable) ...[
                const SizedBox(height: 16),
                const Row(
                  children: [
                    Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text('or'),
                    ),
                    Expanded(child: Divider()),
                  ],
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: isSubmitting ? null : _googleSubmit,
                  icon: const Text(
                    'G',
                    style: TextStyle(
                      color: Color(0xFFDB4437),
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  label: const Text('Continue with Google'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(48),
                  ),
                ),
              ],
              if (!forgotPassword) ...[
                const SizedBox(height: 18),
                Center(
                  child: TextButton(
                    onPressed: () =>
                        setState(() => createAccount = !createAccount),
                    child: Text(
                      createAccount
                          ? 'Already have an account? Sign in'
                          : "Don't have an account? Create account",
                    ),
                  ),
                ),
              ],
              if (!provider.firebaseAvailable) ...[
                const SizedBox(height: 16),
                const Text(
                  'Demo mode: Firebase configuration is not added yet.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppTheme.muted, fontSize: 12),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      const DashboardScreen(),
      const MedicinesScreen(),
      const HistoryScreen(),
      const ProfileScreen(),
    ];
    return Scaffold(
      body: IndexedStack(index: index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (value) => setState(() => index = value),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.medication_outlined),
            selectedIcon: Icon(Icons.medication),
            label: 'Medicines',
          ),
          NavigationDestination(icon: Icon(Icons.history), label: 'History'),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final now = DateTime.now();
    final upcoming = _upcomingDoses(provider.medicines, now);
    final nextDose = upcoming.isEmpty ? null : upcoming.first;
    final dailyDoseCount = provider.medicines.fold<int>(
      0,
      (total, medicine) => total + medicine.times.length,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('MediReminder'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: _ProfileAvatar(
              name: provider.name,
              photoUrl: provider.photoUrl,
              radius: 20,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Good morning, ${provider.name.split(' ').first}.',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          Text(
            'Here is your medicine plan for today.',
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _HomeStatCard(
                  label: 'Medicines',
                  value: '${provider.medicines.length}',
                  icon: Icons.medication_outlined,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _HomeStatCard(
                  label: 'Daily reminders',
                  value: '$dailyDoseCount',
                  icon: Icons.alarm_outlined,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppTheme.navy,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Next dose',
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppTheme.lime,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: nextDose == null
                      ? const Text(
                          'No upcoming dose',
                          style: TextStyle(
                            color: AppTheme.navy,
                            fontWeight: FontWeight.w700,
                          ),
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              nextDose.medicine.name,
                              style: const TextStyle(
                                color: AppTheme.navy,
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${nextDose.medicine.dosage} · '
                              '${_doseDateLabel(nextDose.scheduledAt, now)} '
                              '${MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay.fromDateTime(nextDose.scheduledAt))}',
                              style: const TextStyle(color: AppTheme.navy),
                            ),
                          ],
                        ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            upcoming.isEmpty ? 'Your schedule' : 'Upcoming reminders',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          if (upcoming.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    const Icon(
                      Icons.medication_outlined,
                      size: 36,
                      color: AppTheme.blue,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      provider.medicines.isEmpty
                          ? 'No medicines added yet'
                          : 'No upcoming reminders',
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Add a medicine and set its reminder time to see it here.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    TextButton.icon(
                      onPressed: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const AddMedicineScreen(),
                        ),
                      ),
                      icon: const Icon(Icons.add),
                      label: const Text('Add medicine'),
                    ),
                  ],
                ),
              ),
            )
          else
            ...upcoming.map(
              (dose) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: Color(0xFFE6EDFF),
                    child: Icon(Icons.alarm, color: AppTheme.blue),
                  ),
                  title: Text(
                    dose.medicine.name,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text(
                    '${dose.medicine.dosage} · '
                    '${MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay.fromDateTime(dose.scheduledAt))}',
                  ),
                  trailing: Text(_doseDateLabel(dose.scheduledAt, now)),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

typedef _UpcomingDose = ({Medicine medicine, DateTime scheduledAt});

List<_UpcomingDose> _upcomingDoses(List<Medicine> medicines, DateTime now) {
  final doses = <_UpcomingDose>[];
  for (var dayOffset = 0; dayOffset < 2; dayOffset++) {
    final date = DateTime(now.year, now.month, now.day + dayOffset);
    for (final medicine in medicines) {
      for (final time in medicine.times) {
        final scheduledAt = MedicineTime.onDate(time, date);
        if (scheduledAt != null && scheduledAt.isAfter(now)) {
          doses.add((medicine: medicine, scheduledAt: scheduledAt));
        }
      }
    }
  }
  doses.sort((left, right) => left.scheduledAt.compareTo(right.scheduledAt));
  return doses.take(4).toList();
}

String _doseDateLabel(DateTime dose, DateTime now) {
  if (dose.year == now.year && dose.month == now.month && dose.day == now.day) {
    return 'Today';
  }
  return 'Tomorrow';
}

class _HomeStatCard extends StatelessWidget {
  const _HomeStatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Icon(icon, color: AppTheme.blue),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(value, style: Theme.of(context).textTheme.titleLarge),
                  Text(
                    label,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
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

class MedicinesScreen extends StatelessWidget {
  const MedicinesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('My medicines')),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppTheme.lime,
        foregroundColor: AppTheme.navy,
        onPressed: () => Navigator.of(context)
            .push(MaterialPageRoute(builder: (_) => const AddMedicineScreen())),
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Search medicine...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 12),
          ...provider.medicines.map(
            (medicine) => _MedicineTile(
              medicine: medicine,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => MedicineDetailsScreen(medicine: medicine),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MedicineTile extends StatelessWidget {
  const _MedicineTile({required this.medicine, this.onTap});
  final Medicine medicine;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFFEFE8FF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.medication, color: Color(0xFF7048E8)),
        ),
        title: Text(
          medicine.name,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        subtitle: Text('${medicine.dosage} · ${medicine.frequency}'),
        trailing: Text(
          '${medicine.stock} left',
          style: const TextStyle(color: AppTheme.muted, fontSize: 12),
        ),
      ),
    );
  }
}

class AddMedicineScreen extends StatefulWidget {
  const AddMedicineScreen({super.key, this.medicine});
  final Medicine? medicine;

  @override
  State<AddMedicineScreen> createState() => _AddMedicineScreenState();
}

class _AddMedicineScreenState extends State<AddMedicineScreen> {
  bool saving = false;
  late final TextEditingController name;
  late final TextEditingController dosage;
  late final TextEditingController stock;
  late final TextEditingController notes;
  String type = 'Tablet';
  String frequency = 'Once daily';
  final times = <String>['08:00 AM'];

  @override
  void initState() {
    super.initState();
    name = TextEditingController(text: widget.medicine?.name);
    dosage = TextEditingController(text: widget.medicine?.dosage);
    stock = TextEditingController(text: widget.medicine?.stock.toString());
    notes = TextEditingController(text: widget.medicine?.notes);
    if (widget.medicine != null) {
      type = widget.medicine!.type;
      frequency = widget.medicine!.frequency;
      times
        ..clear()
        ..addAll(widget.medicine!.times);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.medicine != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEdit ? 'Edit medicine' : 'Add medicine')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: name,
            decoration: const InputDecoration(labelText: 'Medicine name'),
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            initialValue: type,
            decoration: const InputDecoration(labelText: 'Type'),
            items: ['Tablet', 'Capsule', 'Syrup', 'Injection']
                .map(
                  (value) => DropdownMenuItem(value: value, child: Text(value)),
                )
                .toList(),
            onChanged: (value) => setState(() => type = value!),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: dosage,
                  decoration: const InputDecoration(labelText: 'Dosage'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: stock,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Stock'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            initialValue: frequency,
            decoration: const InputDecoration(labelText: 'Frequency'),
            items:
                [
                      'Once daily',
                      'Twice daily',
                      'Three times daily',
                      'Morning',
                      'Night',
                    ]
                    .map(
                      (value) =>
                          DropdownMenuItem(value: value, child: Text(value)),
                    )
                    .toList(),
            onChanged: (value) => setState(() => frequency = value!),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Reminder times',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
              TextButton.icon(
                onPressed: () async {
                  final localizations = MaterialLocalizations.of(context);
                  final picked = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (!mounted) return;
                  if (picked == null) return;
                  final formatted = localizations.formatTimeOfDay(
                    picked,
                    alwaysUse24HourFormat: false,
                  );
                  if (!times.contains(formatted)) {
                    setState(() => times.add(formatted));
                  }
                },
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Add time'),
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            children: times
                .map(
                  (time) => InputChip(
                    label: Text(time),
                    onDeleted: times.length == 1
                        ? null
                        : () => setState(() => times.remove(time)),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: notes,
            decoration: const InputDecoration(labelText: 'Notes (optional)'),
            maxLines: 2,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: saving
                ? null
                : () async {
                    if (name.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Enter a medicine name.')),
                      );
                      return;
                    }
                    setState(() => saving = true);
                    final medicine = Medicine(
                      id:
                          widget.medicine?.id ??
                          DateTime.now().millisecondsSinceEpoch.toString(),
                      name: name.text.trim(),
                      dosage: dosage.text.trim().isEmpty
                          ? 'As prescribed'
                          : dosage.text.trim(),
                      type: type,
                      frequency: frequency,
                      stock: int.tryParse(stock.text) ?? 0,
                      times: times,
                      notes: notes.text.trim(),
                    );
                    final provider = context.read<AppProvider>();
                    final messenger = ScaffoldMessenger.of(context);
                    try {
                      final warning = isEdit
                          ? await provider.updateMedicine(medicine)
                          : await provider.addMedicine(medicine);
                      if (context.mounted) {
                        Navigator.of(context).pop();
                        if (warning != null) {
                          messenger.showSnackBar(
                            SnackBar(content: Text(warning)),
                          );
                        }
                      }
                    } catch (error) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Could not save medicine: '
                              '${error.toString().replaceFirst('Bad state: ', '')}',
                            ),
                          ),
                        );
                      }
                    } finally {
                      if (context.mounted) setState(() => saving = false);
                    }
                  },
            child: saving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(isEdit ? 'Update medicine' : 'Save medicine'),
          ),
        ],
      ),
    );
  }
}

class MedicineDetailsScreen extends StatelessWidget {
  const MedicineDetailsScreen({required this.medicine, super.key});
  final Medicine medicine;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Medicine details')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 32,
                    backgroundColor: Color(0xFFEFE8FF),
                    child: Icon(
                      Icons.medication,
                      size: 34,
                      color: Color(0xFF7048E8),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    medicine.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '${medicine.dosage} · ${medicine.type}',
                    style: const TextStyle(color: AppTheme.muted),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _DetailTile(label: 'Frequency', value: medicine.frequency),
          _DetailTile(
            label: 'Reminder times',
            value: medicine.times.join(', '),
          ),
          _DetailTile(label: 'Stock', value: '${medicine.stock} remaining'),
          _DetailTile(
            label: 'Notes',
            value: medicine.notes.isEmpty ? 'None' : medicine.notes,
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => AddMedicineScreen(medicine: medicine),
              ),
            ),
            icon: const Icon(Icons.edit),
            label: const Text('Edit medicine'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFD63939),
              minimumSize: const Size.fromHeight(48),
            ),
            onPressed: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Delete medicine?'),
                  content: Text(
                    '${medicine.name} and all its reminders will be removed.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, false),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, true),
                      child: const Text('Delete'),
                    ),
                  ],
                ),
              );
              if (confirmed == true && context.mounted) {
                await context.read<AppProvider>().deleteMedicine(medicine.id);
                if (context.mounted) Navigator.of(context).pop();
              }
            },
            icon: const Icon(Icons.delete_outline),
            label: const Text('Delete medicine'),
          ),
        ],
      ),
    );
  }
}

class _DetailTile extends StatelessWidget {
  const _DetailTile({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(
          label,
          style: const TextStyle(color: AppTheme.muted, fontSize: 12),
        ),
        trailing: Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.w400),
        ),
      ),
    );
  }
}

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final records = [...provider.doseHistory]
      ..sort((left, right) => right.scheduledAt.compareTo(left.scheduledAt));
    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: records.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.history,
                      size: 48,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'No dose history yet',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'When you take a dose, tap Taken on its alarm and it '
                      'will be saved here.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final record in records)
                  Card(
                    child: ListTile(
                      leading: const Icon(
                        Icons.check_circle,
                        color: Color(0xFF1F9D55),
                      ),
                      title: Text(
                        record.medicineName,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      subtitle: Text(
                        '${record.dosage} · '
                        '${MaterialLocalizations.of(context).formatMediumDate(record.scheduledAt)} · '
                        '${MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay.fromDateTime(record.scheduledAt))}',
                      ),
                      trailing: Text(record.status),
                    ),
                  ),
              ],
            ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: _ProfileAvatar(
              name: provider.name,
              photoUrl: provider.photoUrl,
              radius: 42,
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(
              provider.name,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
          Center(
            child: Text(
              provider.email,
              style: const TextStyle(color: AppTheme.muted),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: SwitchListTile(
              secondary: const Icon(Icons.dark_mode_outlined),
              title: const Text('Dark mode'),
              subtitle: Text(
                provider.isDarkMode ? 'Dark appearance' : 'Light appearance',
              ),
              value: provider.isDarkMode,
              onChanged: (enabled) async {
                try {
                  await provider.setDarkMode(enabled);
                } catch (error) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Could not save theme: $error')),
                    );
                  }
                }
              },
            ),
          ),
          if (!kIsWeb)
            Card(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ListTile(
                      leading: Icon(Icons.music_note_outlined),
                      title: Text('Alarm sound'),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: DropdownButtonFormField<String>(
                        initialValue: provider.alarmSoundSettings.toneId,
                        decoration: const InputDecoration(labelText: 'Tone'),
                        items: const [
                          DropdownMenuItem(
                            value: 'beep',
                            child: Text('Loud beep'),
                          ),
                          DropdownMenuItem(
                            value: 'classic',
                            child: Text('Classic alarm'),
                          ),
                          DropdownMenuItem(
                            value: 'gentle',
                            child: Text('Gentle chime'),
                          ),
                        ],
                        onChanged: (toneId) async {
                          if (toneId == null) return;
                          await provider.setAlarmSoundSettings(
                            provider.alarmSoundSettings.copyWith(
                              toneId: toneId,
                            ),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          const Text('Volume'),
                          Expanded(
                            child: Slider(
                              value: provider.alarmSoundSettings.volume,
                              min: 0.5,
                              max: 1,
                              divisions: 10,
                              label:
                                  '${(provider.alarmSoundSettings.volume * 100).round()}%',
                              onChanged: (volume) {
                                provider.setAlarmSoundSettings(
                                  provider.alarmSoundSettings.copyWith(
                                    volume: volume,
                                  ),
                                );
                              },
                            ),
                          ),
                          Text(
                            '${(provider.alarmSoundSettings.volume * 100).round()}%',
                          ),
                        ],
                      ),
                    ),
                    SwitchListTile(
                      title: const Text('Fade-in'),
                      subtitle: const Text('Increase volume over 3 seconds'),
                      value: provider.alarmSoundSettings.fadeIn,
                      onChanged: (enabled) => provider.setAlarmSoundSettings(
                        provider.alarmSoundSettings.copyWith(fadeIn: enabled),
                      ),
                    ),
                    SwitchListTile(
                      title: const Text('Vibration'),
                      value: provider.alarmSoundSettings.vibration,
                      onChanged: (enabled) => provider.setAlarmSoundSettings(
                        provider.alarmSoundSettings.copyWith(
                          vibration: enabled,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          try {
                            await NotificationService.instance.testAlarm();
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Alarm test scheduled for 1 second.',
                                  ),
                                ),
                              );
                            }
                          } catch (error) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Could not play alarm test: $error',
                                  ),
                                ),
                              );
                            }
                          }
                        },
                        icon: const Icon(Icons.play_arrow),
                        label: const Text('Test alarm'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (!kIsWeb && !provider.alarmPermissionsGranted)
            Card(
              child: ListTile(
                leading: const Icon(Icons.alarm),
                title: const Text('Alarm permission needed'),
                subtitle: const Text(
                  'Allow notifications and exact alarms for dose reminders.',
                ),
                trailing: TextButton(
                  onPressed: () async {
                    try {
                      final enabled = await provider.enableAlarms();
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            enabled
                                ? 'Medicine alarms are enabled.'
                                : 'Alarm permissions were not granted.',
                          ),
                        ),
                      );
                    } catch (error) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Could not enable alarms: $error'),
                          ),
                        );
                      }
                    }
                  },
                  child: const Text('Enable'),
                ),
              ),
            ),
          if (provider.alarmSetupError != null)
            Card(
              child: ListTile(
                leading: const Icon(Icons.error_outline, color: Colors.red),
                title: const Text('Alarm setup issue'),
                subtitle: Text(provider.alarmSetupError!),
              ),
            ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFD63939),
              minimumSize: const Size.fromHeight(48),
            ),
            onPressed: () => provider.signOut(),
            icon: const Icon(Icons.logout),
            label: const Text('Sign out'),
          ),
        ],
      ),
    );
  }
}

class _ProfileAvatar extends StatefulWidget {
  const _ProfileAvatar({
    required this.name,
    required this.photoUrl,
    required this.radius,
  });

  final String name;
  final String? photoUrl;
  final double radius;

  @override
  State<_ProfileAvatar> createState() => _ProfileAvatarState();
}

class _ProfileAvatarState extends State<_ProfileAvatar> {
  bool _imageFailed = false;

  @override
  void didUpdateWidget(covariant _ProfileAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.photoUrl != widget.photoUrl) _imageFailed = false;
  }

  @override
  Widget build(BuildContext context) {
    final photoUrl = widget.photoUrl;
    final showPhoto = photoUrl != null && photoUrl.isNotEmpty && !_imageFailed;
    final initials = widget.name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .take(2)
        .map((part) => part.substring(0, 1))
        .join()
        .toUpperCase();

    return CircleAvatar(
      radius: widget.radius,
      backgroundColor: AppTheme.navy,
      backgroundImage: showPhoto ? NetworkImage(photoUrl) : null,
      onBackgroundImageError: showPhoto
          ? (error, stackTrace) {
              if (mounted) setState(() => _imageFailed = true);
            }
          : null,
      child: showPhoto
          ? null
          : Text(
              initials.isEmpty ? 'M' : initials,
              style: TextStyle(
                color: Colors.white,
                fontSize: widget.radius * 0.65,
                fontWeight: FontWeight.w700,
              ),
            ),
    );
  }
}
