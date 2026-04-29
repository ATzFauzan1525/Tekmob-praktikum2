import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fauzanp2_app/pages/stateless_page.dart';
import 'package:fauzanp2_app/pages/stateful_page.dart';

void main() {
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Praktikum Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFC8A96E),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF0C0A08),
      ),
      home: const HomePage(),
      routes: {
        '/stateless': (context) => const StatelessPage(),
        '/stateful': (context) => const StatefulPage(),
      },
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Color constants
// ─────────────────────────────────────────────────────────────────────────────
class _C {
  static const bg      = Color(0xFF0C0A08);
  static const surface = Color(0xFF141210);
  static const card    = Color(0xFF111009);
  static const gold    = Color(0xFFC8A96E);
  static const text    = Color(0xFFF4EFE6);
  static const blue    = Color(0xFF5B9BD5);
  static const green   = Color(0xFF5BB57A);
}

// ─────────────────────────────────────────────────────────────────────────────
// HomePage
// ─────────────────────────────────────────────────────────────────────────────
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _C.bg,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── TOP: Hero ──────────────────────────────────────────
                      Padding(
                        padding: const EdgeInsets.fromLTRB(28, 28, 28, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Eyebrow
                            Row(
                              children: [
                                Container(
                                  width: 5,
                                  height: 5,
                                  decoration: const BoxDecoration(
                                    color: _C.gold,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'PRAKTIKUM FLUTTER',
                                  style: TextStyle(
                                    fontSize: 10,
                                    letterSpacing: 2.8,
                                    fontWeight: FontWeight.w600,
                                    color: _C.gold.withValues(alpha: 0.8),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 18),

                            // Hero title
                            RichText(
                              text: const TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'Selamat\n',
                                    style: TextStyle(
                                      fontFamily: 'Georgia',
                                      fontSize: 50,
                                      fontWeight: FontWeight.w900,
                                      color: _C.text,
                                      height: 1.0,
                                      letterSpacing: -1.5,
                                    ),
                                  ),
                                  TextSpan(
                                    text: 'Datang.',
                                    style: TextStyle(
                                      fontFamily: 'Georgia',
                                      fontSize: 50,
                                      fontWeight: FontWeight.w900,
                                      color: _C.gold,
                                      fontStyle: FontStyle.italic,
                                      height: 1.15,
                                      letterSpacing: -1.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(height: 12),

                            Text(
                              'Belajar konsep widget dasar dalam Flutter\n'
                              'melalui halaman stateless dan stateful.',
                              style: TextStyle(
                                fontSize: 13,
                                height: 1.6,
                                color: _C.text.withValues(alpha: 0.75),
                                fontWeight: FontWeight.w300,
                                letterSpacing: 0.1,
                              ),
                            ),

                            const SizedBox(height: 24),

                            Divider(
                              color: _C.gold.withValues(alpha: 0.25),
                              thickness: 0.5,
                            ),

                            const SizedBox(height: 20),

                            // Stat row
                            Row(
                              children: [
                                const _StatItem(value: '2', label: 'Halaman'),
                                _VertDivider(),
                                const _StatItem(value: 'Flutter', label: 'Framework'),
                                _VertDivider(),
                                const _StatItem(value: 'Dart', label: 'Bahasa'),
                              ],
                            ),

                            const SizedBox(height: 24),

                            // Chips
                            const Row(
                              children: [
                                _Chip(label: 'StatelessWidget', filled: true),
                                SizedBox(width: 8),
                                _Chip(label: 'StatefulWidget', filled: false),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 32),

                      // ── MIDDLE: Nav Cards ──────────────────────────────────
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 28),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'NAVIGASI HALAMAN',
                                    style: TextStyle(
                                      fontSize: 9,
                                      letterSpacing: 3,
                                      fontWeight: FontWeight.w700,
                                      color: _C.text.withValues(alpha: 0.6),
                                    ),
                                  ),
                                ),
                                Text(
                                  '2 halaman tersedia',
                                  style: TextStyle(
                                    fontSize: 9,
                                    letterSpacing: 0.5,
                                    color: _C.gold.withValues(alpha: 0.8),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 14),

                            _NavCard(
                              number: '01',
                              title: 'Stateless',
                              description: 'Widget tanpa state — tampilan statis yang tidak berubah',
                              icon: Icons.crop_square_rounded,
                              accentColor: _C.blue,
                              onTap: () => Navigator.pushNamed(context, '/stateless'),
                            ),

                            const SizedBox(height: 10),

                            _NavCard(
                              number: '02',
                              title: 'Stateful',
                              description: 'Widget dengan state — counter & toggle interaktif',
                              icon: Icons.rotate_right_rounded,
                              accentColor: _C.green,
                              onTap: () => Navigator.pushNamed(context, '/stateful'),
                            ),
                          ],
                        ),
                      ),

                      // ── SPACER ─────────────────────────────────────────────
                      const Spacer(),

                      // ── BOTTOM: Info + Footer ──────────────────────────────
                      Padding(
                        padding: const EdgeInsets.fromLTRB(28, 20, 28, 0),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 13),
                          decoration: BoxDecoration(
                            color: _C.gold.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: _C.gold.withValues(alpha: 0.14),
                              width: 0.5,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 22,
                                height: 22,
                                decoration: BoxDecoration(
                                  color: _C.gold.withValues(alpha: 0.12),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.info_outline_rounded,
                                  size: 12,
                                  color: _C.gold,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'Gunakan Navigator untuk berpindah antar halaman',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: _C.gold.withValues(alpha: 0.9),
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Widget: Stat Item
// ─────────────────────────────────────────────────────────────────────────────
class _StatItem extends StatelessWidget {
  const _StatItem({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: _C.text,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            color: _C.text.withValues(alpha: 0.65),
            letterSpacing: 0.2,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Widget: Vertical Divider
// ─────────────────────────────────────────────────────────────────────────────
class _VertDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 0.5,
      height: 26,
      color: _C.text.withValues(alpha: 0.55),
      margin: const EdgeInsets.symmetric(horizontal: 20),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Widget: Navigation Card
// ─────────────────────────────────────────────────────────────────────────────
class _NavCard extends StatefulWidget {
  const _NavCard({
    required this.number,
    required this.title,
    required this.description,
    required this.icon,
    required this.accentColor,
    required this.onTap,
  });

  final String number;
  final String title;
  final String description;
  final IconData icon;
  final Color accentColor;
  final VoidCallback onTap;

  @override
  State<_NavCard> createState() => _NavCardState();
}

class _NavCardState extends State<_NavCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.975 : 1.0,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          decoration: BoxDecoration(
            color: _pressed ? _C.surface : _C.card,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: _pressed
                  ? widget.accentColor.withValues(alpha: 0.25)
                  : _C.text.withValues(alpha: 0.12),
              width: 0.5,
            ),
          ),
          child: Row(
            children: [
              // Left accent bar
              Container(
                width: 3,
                height: 82,
                decoration: BoxDecoration(
                  color: widget.accentColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(18),
                    bottomLeft: Radius.circular(18),
                  ),
                ),
              ),

              const SizedBox(width: 14),

              // Number tag
              Text(
                widget.number,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: widget.accentColor.withValues(alpha: 0.45),
                  letterSpacing: 0.5,
                ),
              ),

              const SizedBox(width: 12),

              // Icon
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: widget.accentColor.withValues(alpha: 0.09),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(
                  widget.icon,
                  color: widget.accentColor,
                  size: 19,
                ),
              ),

              const SizedBox(width: 14),

              // Text
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: _C.text,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      widget.description,
                      style: TextStyle(
                        fontSize: 11,
                        height: 1.4,
                        color: _C.text.withValues(alpha: 0.7),
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Icon(
                  Icons.chevron_right_rounded,
                  color: _C.text.withValues(alpha: 0.4),
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Widget: Chip / Badge
// ─────────────────────────────────────────────────────────────────────────────
class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.filled});
  final String label;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
      decoration: BoxDecoration(
        color: filled ? _C.gold : Colors.transparent,
        borderRadius: BorderRadius.circular(100),
        border: filled
            ? null
            : Border.all(
                color: _C.text.withValues(alpha: 0.55),
                width: 0.5,
              ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.4,
          color: filled
              ? const Color(0xFF0C0A08)
              : _C.text.withValues(alpha: 0.75),
        ),
      ),
    );
  }
}