import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ArkisClientApp());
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
        scaffoldBackgroundColor: Colors.white,
        colorScheme: const ColorScheme.light(
          primary: Color(0xFFE03400),
          onPrimary: Colors.white,
          secondary: Color(0xFF1A1A1A),
          onSecondary: Colors.white,
          surface: Colors.white,
          onSurface: Color(0xFF1A1A1A),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF1A1A1A),
          elevation: 0,
          scrolledUnderElevation: 1,
        ),
      ),
      home: const ClientShellPage(),
    );
  }
}

class ClientShellPage extends StatefulWidget {
  const ClientShellPage({super.key});

  @override
  State<ClientShellPage> createState() => _ClientShellPageState();
}

class _ClientShellPageState extends State<ClientShellPage> {
  static const String _defaultBaseUrl =
      'https://laboratories-vanilla-epa-miller.trycloudflare.com';

  final List<({String label, String path, IconData icon})> _tabs = const [
    (label: 'Overview', path: '/portal/home', icon: Icons.home_outlined),
    (label: 'Daily Activity', path: '/daily-diary', icon: Icons.today_outlined),
    (label: 'Planning', path: '/schedule', icon: Icons.calendar_month_outlined),
    (label: 'Approvals', path: '/boq', icon: Icons.fact_check_outlined),
    (label: 'Invoices', path: '/finance', icon: Icons.receipt_long_outlined),
  ];

  late final WebViewController _controller;
  String _baseUrl = _defaultBaseUrl;
  int _selectedIndex = 0;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => setState(() => _loading = true),
          onPageFinished: (_) => setState(() => _loading = false),
        ),
      )
      ..loadRequest(Uri.parse('$_baseUrl${_tabs[0].path}'));
  }

  void _navigateToTab(int index) {
    setState(() {
      _selectedIndex = index;
      _loading = true;
    });
    _controller.loadRequest(Uri.parse('$_baseUrl${_tabs[index].path}'));
  }

  Future<void> _editServerUrl() async {
    final textController = TextEditingController(text: _baseUrl);
    final updated = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('ARKiS Server URL'),
        content: TextField(
          controller: textController,
          decoration: const InputDecoration(
            hintText: 'https://your-server.example.com',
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
            onPressed: () => Navigator.pop(ctx, textController.text.trim()),
            child: const Text('Connect'),
          ),
        ],
      ),
    );
    if (updated != null && updated.isNotEmpty) {
      setState(() => _baseUrl = updated.replaceAll(RegExp(r'/+$'), ''));
      _navigateToTab(_selectedIndex);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: Color(0xFFE03400),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'ARKiS Client',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Reload',
            onPressed: () => _controller.reload(),
          ),
          IconButton(
            icon: const Icon(Icons.dns_outlined),
            tooltip: 'Server URL',
            onPressed: _editServerUrl,
          ),
        ],
        bottom: _loading
            ? const PreferredSize(
                preferredSize: Size.fromHeight(2),
                child: LinearProgressIndicator(
                  minHeight: 2,
                  color: Color(0xFFE03400),
                  backgroundColor: Color(0xFFFFEFEA),
                ),
              )
            : null,
      ),
      body: WebViewWidget(controller: _controller),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFFFEDE8),
        selectedIndex: _selectedIndex,
        onDestinationSelected: _navigateToTab,
        destinations: _tabs
            .map(
              (t) => NavigationDestination(
                icon: Icon(t.icon, color: const Color(0xFF4B5563)),
                selectedIcon: Icon(t.icon, color: const Color(0xFFE03400)),
                label: t.label,
              ),
            )
            .toList(),
      ),
    );
  }
}
