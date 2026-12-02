import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ArkisConstructionApp());
}

class ArkisConstructionApp extends StatelessWidget {
  const ArkisConstructionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ARKiS Construction',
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
      home: const ArkisShellPage(),
    );
  }
}

class ArkisShellPage extends StatefulWidget {
  const ArkisShellPage({super.key});

  @override
  State<ArkisShellPage> createState() => _ArkisShellPageState();
}

class _ArkisShellPageState extends State<ArkisShellPage> {
  static const String _defaultBaseUrl = 'http://10.5.51.65:8080';

  final List<({String label, String path, IconData icon})> _tabs = const [
    (label: 'Dashboard', path: '/', icon: Icons.dashboard_outlined),
    (label: 'Projects', path: '/projects', icon: Icons.folder_outlined),
    (label: 'Site DPR', path: '/daily-diary', icon: Icons.assignment_outlined),
    (label: 'Snags', path: '/punchlist', icon: Icons.checklist_outlined),
    (label: 'Approvals', path: '/tasks', icon: Icons.verified_outlined),
  ];

  late final WebViewController _controller;
  String _baseUrl = _defaultBaseUrl;
  int _selectedIndex = 0;
  bool _loading = true;
  String? _loadError;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.white)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => setState(() {
            _loading = true;
            _loadError = null;
          }),
          onPageFinished: (_) => setState(() => _loading = false),
          onWebResourceError: (err) {
            if (err.isForMainFrame ?? false) {
              setState(() {
                _loading = false;
                _loadError = err.description;
              });
            }
          },
        ),
      )
      ..loadRequest(Uri.parse('$_baseUrl${_tabs[0].path}'));
  }

  void _navigateToTab(int index) {
    setState(() {
      _selectedIndex = index;
      _loading = true;
      _loadError = null;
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
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (await _controller.canGoBack()) {
          await _controller.goBack();
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              WebViewWidget(controller: _controller),
              if (_loading)
                const Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: LinearProgressIndicator(
                    minHeight: 2.5,
                    color: Color(0xFFE03400),
                    backgroundColor: Color(0xFFFFEFEA),
                  ),
                ),
              if (_loadError != null)
                Positioned.fill(
                  child: Container(
                    color: Colors.white,
                    padding: const EdgeInsets.all(24),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.cloud_off, size: 48, color: Color(0xFFE03400)),
                          const SizedBox(height: 12),
                          const Text(
                            'Unable to reach ARKiS Server',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '$_baseUrl\n$_loadError',
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Color(0xFF6B7280), fontSize: 13),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              OutlinedButton(
                                onPressed: _editServerUrl,
                                child: const Text('Change Server URL'),
                              ),
                              const SizedBox(width: 12),
                              FilledButton(
                                onPressed: () => _navigateToTab(_selectedIndex),
                                child: const Text('Retry'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        bottomNavigationBar: GestureDetector(
          onLongPress: _editServerUrl,
          child: NavigationBar(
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
        ),
      ),
    );
  }
}
