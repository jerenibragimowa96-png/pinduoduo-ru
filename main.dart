import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() => runApp(const PinduoduoRuApp());

class PinduoduoRuApp extends StatelessWidget {
  const PinduoduoRuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pinduoduo RU',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFE53935)),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final WebViewController controller;
  bool loading = false;
  bool opened = false;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onPageStarted: (_) => setState(() => loading = true),
        onPageFinished: (_) => setState(() => loading = false),
        onWebResourceError: (_) => setState(() => loading = false),
      ));
  }

  Future<void> openShop() async {
    setState(() => opened = true);
    await controller.loadRequest(Uri.parse('https://www.pinduoduo.com/'));
  }

  Future<bool> handleBack() async {
    if (opened && await controller.canGoBack()) {
      await controller.goBack();
      return false;
    }
    if (opened) {
      setState(() => opened = false);
      return false;
    }
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (!didPop) {
          final shouldExit = await handleBack();
          if (shouldExit && mounted) Navigator.of(context).maybePop();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Pinduoduo RU'),
          backgroundColor: const Color(0xFFE53935),
          foregroundColor: Colors.white,
          actions: [
            if (opened)
              IconButton(
                tooltip: 'Обновить',
                onPressed: () => controller.reload(),
                icon: const Icon(Icons.refresh),
              ),
          ],
        ),
        body: opened
            ? Column(
                children: [
                  if (loading) const LinearProgressIndicator(),
                  const Expanded(child: WebViewWidgetPlaceholder()),
                ],
              )
            : Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.shopping_bag, size: 72, color: Color(0xFFE53935)),
                      const SizedBox(height: 16),
                      const Text(
                        'Покупки в Pinduoduo',
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Независимый помощник для открытия сайта Pinduoduo. Не является официальным приложением Pinduoduo.',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),
                      FilledButton(
                        style: FilledButton.styleFrom(backgroundColor: const Color(0xFFE53935)),
                        onPressed: openShop,
                        child: const Text('Открыть Pinduoduo'),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Автоматический перевод пока не реализован.',
                        style: TextStyle(fontSize: 12, color: Colors.black54),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}

// Kept separate so the controller can be attached after the first page is opened.
class WebViewWidgetPlaceholder extends StatelessWidget {
  const WebViewWidgetPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.findAncestorStateOfType<_HomePageState>();
    if (state == null) return const SizedBox.shrink();
    return WebViewWidget(controller: state.controller);
  }
}
