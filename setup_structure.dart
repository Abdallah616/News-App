import 'dart:io';

/// Auto-generates a clean Flutter folder structure and starter boilerplate.
///
/// Usage (run from your Flutter project root):
///   dart run setup_structure.dart                # Create base structure (skips existing files)
///   dart run setup_structure.dart --force        # Overwrite existing files
///   dart run setup_structure.dart --module auth  # Add a single module under lib/modules/
void main(List<String> args) {
  final force = args.contains('--force');
  final moduleIndex = args.indexOf('--module');

  if (!File('pubspec.yaml').existsSync()) {
    stderr.writeln(
      'Error: pubspec.yaml not found. Run this script from the root of your Flutter project.',
    );
    exitCode = 1;
    return;
  }

  final pkg = _readPackageName();
  stdout.writeln('Detected package: $pkg');

  if (moduleIndex != -1) {
    if (moduleIndex + 1 >= args.length || args[moduleIndex + 1].startsWith('--')) {
      stderr.writeln('Error: Please provide a module name after --module.');
      stderr.writeln('Example: dart run setup_structure.dart --module profile');
      exitCode = 1;
      return;
    }

    final rawName = args[moduleIndex + 1].trim();
    final snakeName = _toSnakeCase(rawName);
    if (snakeName.isEmpty) {
      stderr.writeln('Error: Invalid module name "$rawName".');
      exitCode = 1;
      return;
    }

    final moduleFiles = _buildModuleFiles(snakeName);
    _writeFiles(moduleFiles, force: force);
    stdout.writeln('\nDone! Module "$snakeName" is ready under lib/modules/$snakeName/.');
    return;
  }

  final files = _buildBaseFiles(pkg);
  _writeFiles(files, force: force);

  stdout.writeln('\nDone! Wire routing and theme in lib/main.dart like this:');
  stdout.writeln('''
  MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: AppThemeManager.lightTheme,
    darkTheme: AppThemeManager.darkTheme,
    initialRoute: AppRoutingNames.initial,
    onGenerateRoute: AppRouter.onGenerateRoute,
  );''');
}

String _readPackageName() {
  final content = File('pubspec.yaml').readAsStringSync();
  final match = RegExp(
    r'^name:\s*([a-zA-Z0-9_]+)',
    multiLine: true,
  ).firstMatch(content);
  return match?.group(1) ?? 'my_app';
}

String _toSnakeCase(String input) {
  final normalized = input
      .replaceAll(RegExp(r'[\s\-]+'), '_')
      .replaceAllMapped(
        RegExp(r'([a-z0-9])([A-Z])'),
        (m) => '${m.group(1)}_${m.group(2)}',
      )
      .replaceAll(RegExp(r'[^a-zA-Z0-9_]'), '')
      .toLowerCase();
  return normalized.replaceAll(RegExp(r'^_+|_+$'), '');
}

String _toPascalCase(String snakeCase) {
  return snakeCase
      .split('_')
      .where((part) => part.isNotEmpty)
      .map((part) => part[0].toUpperCase() + part.substring(1))
      .join();
}

void _writeFiles(Map<String, String> files, {required bool force}) {
  var created = 0;
  var skipped = 0;

  for (final entry in files.entries) {
    final normalizedPath = entry.key.replaceAll('/', Platform.pathSeparator);
    final file = File(normalizedPath);

    if (file.existsSync() && !force) {
      stdout.writeln('  [skip]   ${entry.key} (already exists)');
      skipped++;
      continue;
    }

    file.parent.createSync(recursive: true);
    file.writeAsStringSync(entry.value);
    stdout.writeln('  [create] ${entry.key}');
    created++;
  }

  stdout.writeln('\nSummary: $created created, $skipped skipped.');
}

Map<String, String> _buildModuleFiles(String snakeName) {
  final className = '${_toPascalCase(snakeName)}View';
  final title = _toPascalCase(snakeName).replaceAllMapped(
    RegExp(r'([a-z0-9])([A-Z])'),
    (m) => '${m.group(1)} ${m.group(2)}',
  );

  return {
    'lib/modules/$snakeName/${snakeName}_view.dart': '''
import 'package:flutter/material.dart';

class $className extends StatelessWidget {
  const $className({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('$title')),
      body: const Center(
        child: Text('$className'),
      ),
    );
  }
}
''',
    'lib/modules/$snakeName/widgets/.gitkeep': '',
  };
}

Map<String, String> _buildBaseFiles(String pkg) {
  return {
    // ── core/config/theme ───────────────────────────────────────────────────
    'lib/core/config/theme/app_colors.dart': '''
import 'package:flutter/material.dart';

abstract class AppColors {
  static const Color primary = Color(0xFF5669FF);
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF1C1C1C);
  static const Color grey = Color(0xFF7B7B7B);

  static const Color backgroundLight = Color(0xFFF2FEFF);
  static const Color backgroundDark = Color(0xFF101127);

  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF2E7D32);
}
''',

    'lib/core/config/theme/app_theme_manager.dart': '''
import 'package:flutter/material.dart';
import 'package:$pkg/core/config/theme/app_colors.dart';

abstract class AppThemeManager {
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.backgroundLight,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.light,
    ),
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      elevation: 0,
      backgroundColor: Colors.transparent,
      foregroundColor: AppColors.black,
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.backgroundDark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.dark,
    ),
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      elevation: 0,
      backgroundColor: Colors.transparent,
      foregroundColor: AppColors.white,
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
  );
}
''',

    // ── core/config/routing ─────────────────────────────────────────────────
    'lib/core/config/routing/app_routing_name.dart': '''
abstract class AppRoutingNames {
  static const String initial = '/';
  static const String layout = '/layout';
}
''',

    'lib/core/config/routing/app_router.dart': '''
import 'package:flutter/material.dart';
import 'package:$pkg/core/config/routing/app_routing_name.dart';
import 'package:$pkg/modules/layout/pages/layout_view.dart';
import 'package:$pkg/modules/splash/splash_view.dart';

abstract class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutingNames.initial:
        return MaterialPageRoute<void>(
          builder: (_) => const SplashView(),
          settings: settings,
        );
      case AppRoutingNames.layout:
        return MaterialPageRoute<void>(
          builder: (_) => const LayoutView(),
          settings: settings,
        );
      default:
        return MaterialPageRoute<void>(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for \${settings.name}'),
            ),
          ),
          settings: settings,
        );
    }
  }
}
''',

    // ── core/extensions ─────────────────────────────────────────────────────
    'lib/core/extensions/padding_ext.dart': '''
import 'package:flutter/material.dart';

extension PaddingExtension on Widget {
  Widget setAllPadding(double value) {
    return Padding(
      padding: EdgeInsets.all(value),
      child: this,
    );
  }

  Widget setHorizontalPadding(double value) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: value),
      child: this,
    );
  }

  Widget setVerticalPadding(double value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: value),
      child: this,
    );
  }

  Widget setSymmetricPadding({double horizontal = 0, double vertical = 0}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical),
      child: this,
    );
  }

  Widget setOnlyPadding({
    double top = 0,
    double bottom = 0,
    double left = 0,
    double right = 0,
  }) {
    return Padding(
      padding: EdgeInsets.only(
        top: top,
        bottom: bottom,
        left: left,
        right: right,
      ),
      child: this,
    );
  }

  /// RTL-aware padding that automatically mirrors in Arabic/LTR locales.
  Widget setDirectionalPadding({
    double top = 0,
    double bottom = 0,
    double start = 0,
    double end = 0,
  }) {
    return Padding(
      padding: EdgeInsetsDirectional.only(
        top: top,
        bottom: bottom,
        start: start,
        end: end,
      ),
      child: this,
    );
  }
}
''',

    // ── core/services ───────────────────────────────────────────────────────
    'lib/core/services/app_services.dart': '''
abstract class AppServices {
  /// Call `await AppServices.init();` in `main()` after
  /// `WidgetsFlutterBinding.ensureInitialized();`.
  static Future<void> init() async {
    // Register app-wide services here (e.g., SharedPreferences, Firebase, etc.).
  }
}
''',

    // ── core/widgets ────────────────────────────────────────────────────────
    'lib/core/widgets/app_button_widget.dart': '''
import 'package:flutter/material.dart';
import 'package:$pkg/core/config/theme/app_colors.dart';

class AppButtonWidget extends StatelessWidget {
  final VoidCallback? onTap;
  final Widget? child;
  final String? text;
  final double? width;
  final double height;
  final Color? backgroundColor;
  final double borderRadius;
  final BoxBorder? border;

  const AppButtonWidget({
    super.key,
    required this.onTap,
    this.child,
    this.text,
    this.width = double.infinity,
    this.height = 48,
    this.backgroundColor,
    this.borderRadius = 16,
    this.border,
  }) : assert(
          child != null || text != null,
          'Provide either child or text to AppButtonWidget.',
        );

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(borderRadius);
    final fillColor = backgroundColor ?? AppColors.primary;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: fillColor,
        borderRadius: radius,
        border: border,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: radius,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Center(
            child: child ??
                Text(
                  text!,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
          ),
        ),
      ),
    );
  }
}
''',

    'lib/core/widgets/app_text_form_field.dart': '''
import 'package:flutter/material.dart';

class AppTextFormField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final bool readOnly;
  final int maxLines;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;

  const AppTextFormField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.readOnly = false,
    this.maxLines = 1,
    this.keyboardType,
    this.validator,
    this.onChanged,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      readOnly: readOnly,
      maxLines: obscureText ? 1 : maxLines,
      keyboardType: keyboardType,
      validator: validator,
      onChanged: onChanged,
      onTap: onTap,
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
      ),
    );
  }
}
''',

    // ── modules/splash ──────────────────────────────────────────────────────
    'lib/modules/splash/splash_view.dart': '''
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:$pkg/core/config/routing/app_routing_name.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, AppRoutingNames.layout);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: FlutterLogo(size: 96),
      ),
    );
  }
}
''',

    // ── modules/layout ──────────────────────────────────────────────────────
    'lib/modules/layout/pages/layout_view.dart': '''
import 'package:flutter/material.dart';

class LayoutView extends StatefulWidget {
  const LayoutView({super.key});

  @override
  State<LayoutView> createState() => _LayoutViewState();
}

class _LayoutViewState extends State<LayoutView> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    Center(child: Text('Home')),
    Center(child: Text('Profile')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
''',

    'lib/modules/layout/widgets/.gitkeep': '',
  };
}
