import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Halaman Stateless - Menampilkan profile aplikasi secara statis
class StatelessPage extends StatelessWidget {
  const StatelessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _C.bg,
      body: SafeArea(
        child: Column(
          children: [
            // ── Custom AppBar ────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      HapticFeedback.lightImpact();
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: _C.surface,
                        borderRadius: BorderRadius.circular(11),
                        border: Border.all(
                          color: _C.text.withValues(alpha: 0.08),
                          width: 0.5,
                        ),
                      ),
                      child: Icon(
                        Icons.chevron_left_rounded,
                        color: _C.text.withValues(alpha: 0.7),
                        size: 22,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'STATELESS WIDGET',
                        style: TextStyle(
                          fontSize: 9,
                          letterSpacing: 2.5,
                          fontWeight: FontWeight.w700,
                          color: _C.blue.withValues(alpha: 0.8),
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'Profile Aplikasi',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: _C.text,
                          letterSpacing: -0.3,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 4),

            Divider(
              color: _C.text.withValues(alpha: 0.06),
              thickness: 0.5,
              indent: 20,
              endIndent: 20,
            ),

            // ── Scrollable body ──────────────────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // ── PROFILE HERO ─────────────────────────────────────
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        color: _C.card,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _C.blue.withValues(alpha: 0.12),
                          width: 0.5,
                        ),
                      ),
                      child: Column(
                        children: [
                          // Avatar
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: _C.blue.withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: _C.blue.withValues(alpha: 0.2),
                                width: 0.5,
                              ),
                            ),
                            child: Icon(
                              Icons.person_outline_rounded,
                              size: 36,
                              color: _C.blue.withValues(alpha: 0.8),
                            ),
                          ),

                          const SizedBox(height: 18),

                          // Name
                          const Text(
                            'Aplikasi Praktikum',
                            style: TextStyle(
                              fontFamily: 'Georgia',
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: _C.text,
                              letterSpacing: -0.5,
                            ),
                          ),

                          const SizedBox(height: 6),

                          Text(
                            'Flutter · Dart · Mobile Development',
                            style: TextStyle(
                              fontSize: 12,
                              color: _C.text.withValues(alpha: 0.4),
                              letterSpacing: 0.3,
                              fontWeight: FontWeight.w300,
                            ),
                          ),

                          const SizedBox(height: 20),

                          // Divider
                          Divider(
                            color: _C.text.withValues(alpha: 0.06),
                            thickness: 0.5,
                          ),

                          const SizedBox(height: 20),

                          // Tech stack row
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: const [
                              _TechItem(
                                icon: Icons.flutter_dash,
                                label: 'Flutter',
                                color: _C.blue,
                              ),
                              _TechItem(
                                icon: Icons.code_rounded,
                                label: 'Dart',
                                color: _C.gold,
                              ),
                              _TechItem(
                                icon: Icons.phone_android_rounded,
                                label: 'Mobile',
                                color: _C.green,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // ── SECTION: Widget yang digunakan ───────────────────
                    _SectionLabel(label: 'WIDGET YANG DIGUNAKAN'),
                    const SizedBox(height: 12),

                    Container(
                      decoration: BoxDecoration(
                        color: _C.card,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _C.text.withValues(alpha: 0.06),
                          width: 0.5,
                        ),
                      ),
                      child: Column(
                        children: const [
                          _WidgetRow(
                            name: 'StatelessWidget',
                            desc: 'Widget tanpa state',
                            icon: Icons.crop_square_rounded,
                            color: _C.blue,
                            isLast: false,
                          ),
                          _WidgetRow(
                            name: 'Scaffold',
                            desc: 'Struktur halaman dasar',
                            icon: Icons.dashboard_outlined,
                            color: _C.gold,
                            isLast: false,
                          ),
                          _WidgetRow(
                            name: 'Container',
                            desc: 'Kotak dengan dekorasi',
                            icon: Icons.square_outlined,
                            color: _C.green,
                            isLast: false,
                          ),
                          _WidgetRow(
                            name: 'Row & Column',
                            desc: 'Layout horizontal & vertikal',
                            icon: Icons.grid_view_rounded,
                            color: _C.orange,
                            isLast: false,
                          ),
                          _WidgetRow(
                            name: 'Icon & Text',
                            desc: 'Elemen tampilan teks dan ikon',
                            icon: Icons.text_fields_rounded,
                            color: _C.blue,
                            isLast: true,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // ── SECTION: Karakteristik ───────────────────────────
                    _SectionLabel(label: 'KARAKTERISTIK'),
                    const SizedBox(height: 12),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: _C.card,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _C.gold.withValues(alpha: 0.12),
                          width: 0.5,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _InfoPoint(
                            text: 'Tidak memiliki state internal',
                          ),
                          _InfoPoint(
                            text: 'Tampilan bersifat statis',
                          ),
                          _InfoPoint(
                            text: 'Lebih ringan dari StatefulWidget',
                          ),
                          _InfoPoint(
                            text: 'Cocok untuk UI yang tidak berubah',
                            isLast: true,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 8),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Text(
                        'Widget ini di-rebuild hanya ketika parent-nya berubah',
                        style: TextStyle(
                          fontSize: 10,
                          color: _C.text.withValues(alpha: 0.25),
                          letterSpacing: 0.1,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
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
  static const orange  = Color(0xFFD4956A);
}

// ─────────────────────────────────────────────────────────────────────────────
// Widget: Section Label
// ─────────────────────────────────────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        fontSize: 9,
        letterSpacing: 2.8,
        fontWeight: FontWeight.w700,
        color: _C.text.withValues(alpha: 0.3),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Widget: Tech Item (icon + label)
// ─────────────────────────────────────────────────────────────────────────────
class _TechItem extends StatelessWidget {
  const _TechItem({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: color.withValues(alpha: 0.18),
              width: 0.5,
            ),
          ),
          child: Icon(icon, color: color, size: 22),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: _C.text.withValues(alpha: 0.7),
            letterSpacing: 0.1,
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Widget: Widget Row (list item)
// ─────────────────────────────────────────────────────────────────────────────
class _WidgetRow extends StatelessWidget {
  const _WidgetRow({
    required this.name,
    required this.desc,
    required this.icon,
    required this.color,
    required this.isLast,
  });

  final String name;
  final String desc;
  final IconData icon;
  final Color color;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 17),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: _C.text,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      desc,
                      style: TextStyle(
                        fontSize: 11,
                        color: _C.text.withValues(alpha: 0.4),
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (!isLast)
          Divider(
            color: _C.text.withValues(alpha: 0.05),
            thickness: 0.5,
            indent: 18,
            endIndent: 18,
            height: 0,
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Widget: Info Point (bullet item)
// ─────────────────────────────────────────────────────────────────────────────
class _InfoPoint extends StatelessWidget {
  const _InfoPoint({required this.text, this.isLast = false});
  final String text;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Container(
              width: 5,
              height: 5,
              decoration: BoxDecoration(
                color: _C.gold.withValues(alpha: 0.6),
                shape: BoxShape.circle,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13,
                color: _C.text.withValues(alpha: 0.75),
                height: 1.4,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
        ],
      ),
    );
  }
}