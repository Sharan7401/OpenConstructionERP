import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'api_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ArkisClientApp());
}

const Color kArkisOrange = Color(0xFFE03400);
const Color kArkisBlack = Color(0xFF1A1A1A);
const Color kArkisBg = Color(0xFFF8F9FA);

/// Default server URL (editable inside the app via the top-right Server button).
const String kDefaultServerUrl = 'http://10.5.51.65:8080';

String formatInr(dynamic value) {
  if (value == null) return '₹0';
  final num? n = value is num ? value : num.tryParse(value.toString());
  if (n == null) return '₹0';
  final negative = n < 0;
  final absVal = n.abs().round();
  final s = absVal.toString();
  if (s.length <= 3) return '${negative ? '-' : ''}₹$s';
  final last3 = s.substring(s.length - 3);
  final rest = s.substring(0, s.length - 3);
  final buf = StringBuffer();
  for (int i = 0; i < rest.length; i++) {
    if (i > 0 && (rest.length - i) % 2 == 0) buf.write(',');
    buf.write(rest[i]);
  }
  return '${negative ? '-' : ''}₹$buf,$last3';
}

class ArkisClientApp extends StatelessWidget {
  const ArkisClientApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ARKiS Client',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: kArkisBg,
        colorScheme: const ColorScheme.light(
          primary: kArkisOrange,
          onPrimary: Colors.white,
          secondary: kArkisBlack,
          onSecondary: Colors.white,
          surface: Colors.white,
          onSurface: kArkisBlack,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: kArkisBlack,
          elevation: 0,
          scrolledUnderElevation: 1,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: const BorderSide(color: Color(0xFFE5E7EB)),
          ),
        ),
      ),
      home: const ClientRootGate(),
    );
  }
}

class ClientRootGate extends StatefulWidget {
  const ClientRootGate({super.key});

  @override
  State<ClientRootGate> createState() => _ClientRootGateState();
}

class _LocalPrefs {
  static File get _file => File('${Directory.systemTemp.path}/arkis_client_prefs.json');

  static Future<Map<String, String>> _readAll() async {
    try {
      if (await _file.exists()) {
        final decoded = jsonDecode(await _file.readAsString());
        if (decoded is Map) {
          return decoded.map((k, v) => MapEntry(k.toString(), v.toString()));
        }
      }
    } catch (_) {}
    return {};
  }

  static Future<String?> getString(String key) async {
    final map = await _readAll();
    return map[key];
  }

  static Future<void> setString(String key, String value) async {
    try {
      final map = await _readAll();
      map[key] = value;
      await _file.writeAsString(jsonEncode(map));
    } catch (_) {}
  }

  static Future<void> remove(String key) async {
    try {
      final map = await _readAll();
      map.remove(key);
      await _file.writeAsString(jsonEncode(map));
    } catch (_) {}
  }
}

class _ClientRootGateState extends State<ClientRootGate> {
  final ArkisClientApi _api = ArkisClientApi(baseUrl: kDefaultServerUrl);
  bool _booting = true;
  Map<String, dynamic>? _user;

  @override
  void initState() {
    super.initState();
    _restoreSession();
  }

  Future<void> _restoreSession() async {
    final savedUrl = await _LocalPrefs.getString('arkis_server_url');
    final savedToken = await _LocalPrefs.getString('arkis_access_token');
    if (savedUrl != null && savedUrl.isNotEmpty) {
      _api.baseUrl = savedUrl;
    }
    if (savedToken != null && savedToken.isNotEmpty) {
      _api.accessToken = savedToken;
      try {
        final me = await _api.getMe();
        if (mounted) {
          setState(() {
            _user = me;
            _booting = false;
          });
          return;
        }
      } catch (_) {
        await _LocalPrefs.remove('arkis_access_token');
        _api.accessToken = null;
      }
    }
    if (mounted) setState(() => _booting = false);
  }

  Future<void> _onLoggedIn(String token, Map<String, dynamic> user) async {
    await _LocalPrefs.setString('arkis_server_url', _api.baseUrl);
    await _LocalPrefs.setString('arkis_access_token', token);
    if (mounted) setState(() => _user = user);
  }

  Future<void> _logout() async {
    await _LocalPrefs.remove('arkis_access_token');
    _api.accessToken = null;
    if (mounted) setState(() => _user = null);
  }

  Future<void> _configureServerUrl() async {
    final controller = TextEditingController(text: _api.baseUrl);
    final updated = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('ARKiS Server URL'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Server URL',
            hintText: 'https://your-arkis-server.com',
            border: OutlineInputBorder(),
          ),
          keyboardType: TextInputType.url,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (updated != null && updated.isNotEmpty) {
      final clean = updated.replaceAll(RegExp(r'/+$'), '');
      await _LocalPrefs.setString('arkis_server_url', clean);
      setState(() => _api.baseUrl = clean);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_booting) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: kArkisOrange)),
      );
    }
    if (_user == null) {
      return ClientLoginScreen(
        api: _api,
        onLoggedIn: _onLoggedIn,
        onConfigureServer: _configureServerUrl,
      );
    }
    return ClientPortalShell(
      api: _api,
      user: _user!,
      onLogout: _logout,
      onConfigureServer: _configureServerUrl,
    );
  }
}

class ClientLoginScreen extends StatefulWidget {
  final ArkisClientApi api;
  final Future<void> Function(String token, Map<String, dynamic> user) onLoggedIn;
  final VoidCallback onConfigureServer;

  const ClientLoginScreen({
    super.key,
    required this.api,
    required this.onLoggedIn,
    required this.onConfigureServer,
  });

  @override
  State<ClientLoginScreen> createState() => _ClientLoginScreenState();
}

class _ClientLoginScreenState extends State<ClientLoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _submitting = false;
  bool _obscure = true;
  String? _error;

  Future<void> _submit() async {
    if (_emailCtrl.text.trim().isEmpty || _passCtrl.text.isEmpty) {
      setState(() => _error = 'Please enter your email and password.');
      return;
    }
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      final token = await widget.api.login(_emailCtrl.text, _passCtrl.text);
      final me = await widget.api.getMe();
      await widget.onLoggedIn(token, me);
    } catch (e) {
      if (mounted) {
        setState(() => _error = e.toString());
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        actions: [
          IconButton(
            tooltip: 'Server URL',
            icon: const Icon(Icons.dns_outlined),
            onPressed: widget.onConfigureServer,
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          color: kArkisOrange,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'ARKiS Client',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: kArkisBlack,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Track your project progress, daily site activity, design approvals, and milestone payments.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 13.5, color: Color(0xFF6B7280)),
                  ),
                  const SizedBox(height: 28),
                  if (_error != null) ...[
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEF2F2),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFFECACA)),
                      ),
                      child: Text(
                        _error!,
                        style: const TextStyle(color: Color(0xFFB91C1C), fontSize: 13),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                  TextField(
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email Address',
                      hintText: 'client@arkis.in',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: _passCtrl,
                    obscureText: _obscure,
                    onSubmitted: (_) => _submit(),
                    decoration: InputDecoration(
                      labelText: 'Password',
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility),
                        onPressed: () => setState(() => _obscure = !_obscure),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    onPressed: _submitting ? null : _submit,
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: _submitting
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                          )
                        : const Text(
                            'Sign In',
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                          ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Server: ${widget.api.baseUrl}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 11.5, color: Color(0xFF9CA3AF)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ClientPortalShell extends StatefulWidget {
  final ArkisClientApi api;
  final Map<String, dynamic> user;
  final VoidCallback onLogout;
  final VoidCallback onConfigureServer;

  const ClientPortalShell({
    super.key,
    required this.api,
    required this.user,
    required this.onLogout,
    required this.onConfigureServer,
  });

  @override
  State<ClientPortalShell> createState() => _ClientPortalShellState();
}

class _ClientPortalShellState extends State<ClientPortalShell> {
  int _tabIndex = 0;
  bool _loading = true;
  List<Map<String, dynamic>> _projects = const [];
  Map<String, dynamic>? _selectedProject;

  Map<String, dynamic> _dashboard = const {};
  List<Map<String, dynamic>> _diaries = const [];
  List<Map<String, dynamic>> _diaryEntries = const [];
  List<Map<String, dynamic>> _schedules = const [];
  List<Map<String, dynamic>> _boqs = const [];
  List<Map<String, dynamic>> _contracts = const [];
  List<Map<String, dynamic>> _claims = const [];
  List<Map<String, dynamic>> _invoices = const [];

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  Future<void> _loadAll() async {
    setState(() => _loading = true);
    final projects = await widget.api.getProjects();
    Map<String, dynamic>? selected = _selectedProject;
    if (projects.isNotEmpty) {
      final stillExists = selected != null &&
          projects.any((p) => p['id'] == selected!['id']);
      if (!stillExists) selected = projects.first;
    } else {
      selected = null;
    }

    if (selected == null) {
      if (mounted) {
        setState(() {
          _projects = projects;
          _selectedProject = null;
          _loading = false;
        });
      }
      return;
    }

    final pid = selected['id'].toString();
    final results = await Future.wait([
      widget.api.getProjectDashboard(pid),
      widget.api.getDailyDiaries(pid),
      widget.api.getDiaryEntries(pid),
      widget.api.getSchedules(pid),
      widget.api.getBoqs(pid),
      widget.api.getContracts(pid),
      widget.api.getProgressClaims(pid),
      widget.api.getInvoices(pid),
    ]);

    if (!mounted) return;
    setState(() {
      _projects = projects;
      _selectedProject = selected;
      _dashboard = results[0] as Map<String, dynamic>;
      _diaries = results[1] as List<Map<String, dynamic>>;
      _diaryEntries = results[2] as List<Map<String, dynamic>>;
      _schedules = results[3] as List<Map<String, dynamic>>;
      _boqs = results[4] as List<Map<String, dynamic>>;
      _contracts = results[5] as List<Map<String, dynamic>>;
      _claims = results[6] as List<Map<String, dynamic>>;
      _invoices = results[7] as List<Map<String, dynamic>>;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final userName = (widget.user['full_name'] ?? widget.user['email'] ?? 'Client').toString();

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: Row(
          children: [
            Container(
              width: 9,
              height: 9,
              decoration: const BoxDecoration(
                color: kArkisOrange,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'ARKiS Client',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            icon: const Icon(Icons.refresh),
            onPressed: _loadAll,
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.account_circle_outlined),
            onSelected: (v) {
              if (v == 'server') widget.onConfigureServer();
              if (v == 'logout') widget.onLogout();
            },
            itemBuilder: (_) => [
              PopupMenuItem(enabled: false, child: Text(userName)),
              const PopupMenuDivider(),
              const PopupMenuItem(value: 'server', child: Text('Change Server URL')),
              const PopupMenuItem(value: 'logout', child: Text('Sign Out')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          if (_projects.isNotEmpty)
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              child: DropdownButtonFormField<String>(
                initialValue: _selectedProject?['id']?.toString(),
                decoration: const InputDecoration(
                  labelText: 'Active Project',
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
                items: _projects
                    .map(
                      (p) => DropdownMenuItem<String>(
                        value: p['id'].toString(),
                        child: Text(
                          (p['name'] ?? 'Untitled Project').toString(),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (val) {
                  if (val == null) return;
                  final match = _projects.firstWhere((p) => p['id'].toString() == val);
                  setState(() => _selectedProject = match);
                  _loadAll();
                },
              ),
            ),
          Expanded(
            child: _loading
                ? const Center(child: CircularProgressIndicator(color: kArkisOrange))
                : _selectedProject == null
                    ? _EmptyProjectState(onRefresh: _loadAll)
                    : IndexedStack(
                        index: _tabIndex,
                        children: [
                          _OverviewTab(
                            project: _selectedProject!,
                            dashboard: _dashboard,
                            diaries: _diaries,
                            boqs: _boqs,
                            contracts: _contracts,
                            invoices: _invoices,
                          ),
                          _DailyActivityTab(
                            diaries: _diaries,
                            entries: _diaryEntries,
                          ),
                          _PlanningApprovalsTab(
                            schedules: _schedules,
                            boqs: _boqs,
                            contracts: _contracts,
                          ),
                          _PaymentsTab(
                            claims: _claims,
                            invoices: _invoices,
                          ),
                        ],
                      ),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (i) => setState(() => _tabIndex = i),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFFFEDE8),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: kArkisOrange),
            label: 'Overview',
          ),
          NavigationDestination(
            icon: Icon(Icons.engineering_outlined),
            selectedIcon: Icon(Icons.engineering, color: kArkisOrange),
            label: 'Site Activity',
          ),
          NavigationDestination(
            icon: Icon(Icons.fact_check_outlined),
            selectedIcon: Icon(Icons.fact_check, color: kArkisOrange),
            label: 'Approvals',
          ),
          NavigationDestination(
            icon: Icon(Icons.currency_rupee_outlined),
            selectedIcon: Icon(Icons.currency_rupee, color: kArkisOrange),
            label: 'Payments',
          ),
        ],
      ),
    );
  }
}

class _EmptyProjectState extends StatelessWidget {
  final VoidCallback onRefresh;
  const _EmptyProjectState({required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.apartment_outlined, size: 52, color: kArkisOrange),
            const SizedBox(height: 12),
            const Text(
              'No Projects Assigned Yet',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            const Text(
              'Once your construction project is onboarded in ARKiS, you will see live progress, daily site logs, approvals, and INR payment milestones here.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Color(0xFF6B7280)),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onRefresh,
              icon: const Icon(Icons.refresh),
              label: const Text('Refresh'),
            ),
          ],
        ),
      ),
    );
  }
}

class _OverviewTab extends StatelessWidget {
  final Map<String, dynamic> project;
  final Map<String, dynamic> dashboard;
  final List<Map<String, dynamic>> diaries;
  final List<Map<String, dynamic>> boqs;
  final List<Map<String, dynamic>> contracts;
  final List<Map<String, dynamic>> invoices;

  const _OverviewTab({
    required this.project,
    required this.dashboard,
    required this.diaries,
    required this.boqs,
    required this.contracts,
    required this.invoices,
  });

  @override
  Widget build(BuildContext context) {
    final name = (project['name'] ?? 'Construction Project').toString();
    final status = (project['status'] ?? 'active').toString().toUpperCase();
    final region = (project['region'] ?? 'India').toString();
    final contractValue = contracts.fold<num>(
      0,
      (sum, c) => sum + (num.tryParse('${c['contract_value'] ?? c['total_value'] ?? 0}') ?? 0),
    );
    final invoicedTotal = invoices.fold<num>(
      0,
      (sum, inv) => sum + (num.tryParse('${inv['total_amount'] ?? inv['amount_total'] ?? 0}') ?? 0),
    );

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFEDE8),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        status,
                        style: const TextStyle(
                          color: kArkisOrange,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      region,
                      style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  name,
                  style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700),
                ),
                if (project['description'] != null &&
                    project['description'].toString().isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    project['description'].toString(),
                    style: const TextStyle(color: Color(0xFF4B5563), fontSize: 13),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                label: 'Contract Value',
                value: formatInr(contractValue),
                icon: Icons.handshake_outlined,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                label: 'Billed (GST Incl.)',
                value: formatInr(invoicedTotal),
                icon: Icons.receipt_long_outlined,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                label: 'Daily Site Logs',
                value: '${diaries.length}',
                icon: Icons.today_outlined,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                label: 'BOQs & Estimates',
                value: '${boqs.length}',
                icon: Icons.list_alt_outlined,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: kArkisOrange, size: 22),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
            ),
          ],
        ),
      ),
    );
  }
}

class _DailyActivityTab extends StatelessWidget {
  final List<Map<String, dynamic>> diaries;
  final List<Map<String, dynamic>> entries;

  const _DailyActivityTab({required this.diaries, required this.entries});

  @override
  Widget build(BuildContext context) {
    if (diaries.isEmpty && entries.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'No daily site activity logged yet. Site engineers update Daily Progress Reports (DPR) from the ARKiS dashboard.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF6B7280)),
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        for (final d in diaries)
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(14),
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFFFEDE8),
                child: Icon(Icons.today, color: kArkisOrange),
              ),
              title: Text(
                'Site Log · ${d['diary_date'] ?? d['date'] ?? 'Recent'}',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  'Status: ${(d['status'] ?? 'open').toString().toUpperCase()}'
                  '${d['workforce_count'] != null ? '  ·  Workers: ${d['workforce_count']}' : ''}'
                  '${d['notes'] != null && d['notes'].toString().isNotEmpty ? '\n${d['notes']}' : ''}',
                ),
              ),
            ),
          ),
        for (final e in entries)
          Card(
            margin: const EdgeInsets.only(bottom: 10),
            child: ListTile(
              title: Text((e['title'] ?? e['category'] ?? 'Site Activity').toString()),
              subtitle: Text((e['description'] ?? e['notes'] ?? '').toString()),
            ),
          ),
      ],
    );
  }
}

class _PlanningApprovalsTab extends StatelessWidget {
  final List<Map<String, dynamic>> schedules;
  final List<Map<String, dynamic>> boqs;
  final List<Map<String, dynamic>> contracts;

  const _PlanningApprovalsTab({
    required this.schedules,
    required this.boqs,
    required this.contracts,
  });

  @override
  Widget build(BuildContext context) {
    if (schedules.isEmpty && boqs.isEmpty && contracts.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'No project schedules, BOQs, or agreements uploaded yet.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF6B7280)),
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (boqs.isNotEmpty) ...[
          const Text('BOQ & Quotations', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
          const SizedBox(height: 8),
          for (final b in boqs)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const Icon(Icons.list_alt, color: kArkisOrange),
                title: Text((b['name'] ?? 'BOQ').toString()),
                subtitle: Text('Status: ${(b['status'] ?? 'draft').toString().toUpperCase()}'),
                trailing: Text(
                  formatInr(b['total_amount'] ?? b['total'] ?? 0),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          const SizedBox(height: 12),
        ],
        if (contracts.isNotEmpty) ...[
          const Text('Agreements & Contracts', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
          const SizedBox(height: 8),
          for (final c in contracts)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const Icon(Icons.description_outlined, color: kArkisOrange),
                title: Text((c['title'] ?? c['name'] ?? 'Agreement').toString()),
                subtitle: Text('Status: ${(c['status'] ?? 'active').toString().toUpperCase()}'),
                trailing: Text(
                  formatInr(c['contract_value'] ?? c['total_value'] ?? 0),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          const SizedBox(height: 12),
        ],
        if (schedules.isNotEmpty) ...[
          const Text('Project Schedules', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
          const SizedBox(height: 8),
          for (final s in schedules)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const Icon(Icons.calendar_month, color: kArkisOrange),
                title: Text((s['name'] ?? 'Master Schedule').toString()),
                subtitle: Text('Status: ${(s['status'] ?? 'active').toString().toUpperCase()}'),
              ),
            ),
        ],
      ],
    );
  }
}

class _PaymentsTab extends StatelessWidget {
  final List<Map<String, dynamic>> claims;
  final List<Map<String, dynamic>> invoices;

  const _PaymentsTab({required this.claims, required this.invoices});

  @override
  Widget build(BuildContext context) {
    if (claims.isEmpty && invoices.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'No milestone payment claims or GST invoices issued yet.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Color(0xFF6B7280)),
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        if (claims.isNotEmpty) ...[
          const Text('Milestone Payment Claims', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
          const SizedBox(height: 8),
          for (final c in claims)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const Icon(Icons.flag_outlined, color: kArkisOrange),
                title: Text((c['title'] ?? c['claim_number'] ?? 'Milestone Claim').toString()),
                subtitle: Text('Status: ${(c['status'] ?? 'pending').toString().toUpperCase()}'),
                trailing: Text(
                  formatInr(c['net_payable'] ?? c['gross_amount'] ?? 0),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
          const SizedBox(height: 12),
        ],
        if (invoices.isNotEmpty) ...[
          const Text('GST Tax Invoices (INR)', style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
          const SizedBox(height: 8),
          for (final inv in invoices)
            Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const Icon(Icons.receipt_long, color: kArkisOrange),
                title: Text((inv['invoice_number'] ?? 'Tax Invoice').toString()),
                subtitle: Text('Status: ${(inv['status'] ?? 'draft').toString().toUpperCase()}'),
                trailing: Text(
                  formatInr(inv['total_amount'] ?? inv['amount_total'] ?? 0),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            ),
        ],
      ],
    );
  }
}
