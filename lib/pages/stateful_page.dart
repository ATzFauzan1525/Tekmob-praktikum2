import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Halaman Stateful - Menampilkan interaksi dengan state
class StatefulPage extends StatefulWidget {
  const StatefulPage({super.key});

  @override
  State<StatefulPage> createState() => _StatefulPageState();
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
  static const green   = Color(0xFF5BB57A);
  static const red     = Color(0xFFE07070);
  static const blue    = Color(0xFF5B9BD5);
  static const orange  = Color(0xFFD4956A);
}

class _StatefulPageState extends State<StatefulPage> {
  int _counter = 0;
  bool _isToggled = false;
  final List<String> _history = [];

  void _incrementCounter() {
    HapticFeedback.lightImpact();
    setState(() {
      _counter++;
      _addToHistory('Ditambah +1');
    });
  }

  void _decrementCounter() {
    if (_counter <= 0) return;
    HapticFeedback.lightImpact();
    setState(() {
      _counter--;
      _addToHistory('Dikurangi -1');
    });
  }

  void _toggleSwitch() {
    HapticFeedback.selectionClick();
    setState(() {
      _isToggled = !_isToggled;
      _addToHistory(_isToggled ? 'Switch ON' : 'Switch OFF');
    });
  }

  void _resetCounter() {
    HapticFeedback.mediumImpact();
    setState(() {
      _counter = 0;
      _isToggled = false;
      _history.clear();
      _addToHistory('Direset ke 0');
    });
  }

  void _addToHistory(String action) {
    if (_history.length >= 5) _history.removeAt(0);
    final now = DateTime.now();
    final h = now.hour.toString().padLeft(2, '0');
    final m = now.minute.toString().padLeft(2, '0');
    final s = now.second.toString().padLeft(2, '0');
    _history.add('$h:$m:$s  $action');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _C.bg,
      body: SafeArea(
        child: Column(
          children: [
            // ── Custom AppBar ──────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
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
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'STATEFUL WIDGET',
                          style: TextStyle(
                            fontSize: 9,
                            letterSpacing: 2.5,
                            fontWeight: FontWeight.w700,
                            color: _C.green.withValues(alpha: 0.8),
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'State & Interaksi',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: _C.text,
                            letterSpacing: -0.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Reset button
                  GestureDetector(
                    onTap: _resetCounter,
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: _C.orange.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(11),
                        border: Border.all(
                          color: _C.orange.withValues(alpha: 0.2),
                          width: 0.5,
                        ),
                      ),
                      child: Icon(
                        Icons.refresh_rounded,
                        color: _C.orange,
                        size: 18,
                      ),
                    ),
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

            // ── Scrollable content ─────────────────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // ── COUNTER CARD ───────────────────────────────────────
                    _SectionLabel(label: 'COUNTER', tag: 'int'),
                    const SizedBox(height: 12),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: _C.card,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _C.green.withValues(alpha: 0.15),
                          width: 0.5,
                        ),
                      ),
                      child: Column(
                        children: [
                          // Counter value
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '$_counter',
                                style: TextStyle(
                                  fontFamily: 'Georgia',
                                  fontSize: 80,
                                  fontWeight: FontWeight.w900,
                                  color: _counter == 0
                                      ? _C.text.withValues(alpha: 0.2)
                                      : _C.green,
                                  height: 1.0,
                                  letterSpacing: -3,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 14, left: 8),
                                child: Text(
                                  'klik',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: _C.text.withValues(alpha: 0.3),
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 6),

                          // Progress bar
                          ClipRRect(
                            borderRadius: BorderRadius.circular(100),
                            child: LinearProgressIndicator(
                              value: (_counter % 10) / 10,
                              backgroundColor: _C.text.withValues(alpha: 0.06),
                              valueColor: AlwaysStoppedAnimation<Color>(
                                _C.green.withValues(alpha: 0.7),
                              ),
                              minHeight: 3,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            '${_counter % 10}/10 menuju milestone berikutnya',
                            style: TextStyle(
                              fontSize: 10,
                              color: _C.text.withValues(alpha: 0.28),
                              letterSpacing: 0.2,
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Buttons
                          Row(
                            children: [
                              Expanded(
                                child: _ActionButton(
                                  label: 'Kurang',
                                  icon: Icons.remove_rounded,
                                  color: _C.red,
                                  onTap: _decrementCounter,
                                  disabled: _counter <= 0,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: _ActionButton(
                                  label: 'Tambah',
                                  icon: Icons.add_rounded,
                                  color: _C.green,
                                  onTap: _incrementCounter,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // ── TOGGLE CARD ────────────────────────────────────────
                    _SectionLabel(label: 'SWITCH', tag: 'bool'),
                    const SizedBox(height: 12),

                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 18),
                      decoration: BoxDecoration(
                        color: _C.card,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: (_isToggled ? _C.green : _C.text)
                              .withValues(alpha: 0.12),
                          width: 0.5,
                        ),
                      ),
                      child: Row(
                        children: [
                          // Status indicator
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            width: 44,
                            height: 44,
                            decoration: BoxDecoration(
                              color: (_isToggled ? _C.green : _C.red)
                                  .withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: Icon(
                              _isToggled
                                  ? Icons.toggle_on_rounded
                                  : Icons.toggle_off_rounded,
                              color: _isToggled ? _C.green : _C.red,
                              size: 24,
                            ),
                          ),

                          const SizedBox(width: 16),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Status Switch',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: _C.text,
                                    letterSpacing: -0.2,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 200),
                                  child: Text(
                                    _isToggled ? 'Aktif — sedang menyala' : 'Nonaktif — sedang mati',
                                    key: ValueKey(_isToggled),
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: (_isToggled ? _C.green : _C.red)
                                          .withValues(alpha: 0.8),
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Custom switch
                          GestureDetector(
                            onTap: _toggleSwitch,
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 220),
                              width: 48,
                              height: 26,
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                color: _isToggled
                                    ? _C.green.withValues(alpha: 0.85)
                                    : _C.text.withValues(alpha: 0.08),
                                borderRadius: BorderRadius.circular(100),
                                border: Border.all(
                                  color: _isToggled
                                      ? _C.green.withValues(alpha: 0.4)
                                      : _C.text.withValues(alpha: 0.1),
                                  width: 0.5,
                                ),
                              ),
                              child: AnimatedAlign(
                                duration: const Duration(milliseconds: 220),
                                curve: Curves.easeInOut,
                                alignment: _isToggled
                                    ? Alignment.centerRight
                                    : Alignment.centerLeft,
                                child: Container(
                                  width: 20,
                                  height: 20,
                                  decoration: BoxDecoration(
                                    color: _isToggled ? _C.bg : _C.text.withValues(alpha: 0.4),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // ── HISTORY CARD ───────────────────────────────────────
                    _SectionLabel(label: 'RIWAYAT', tag: 'List<String>'),
                    const SizedBox(height: 12),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: _C.card,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: _C.text.withValues(alpha: 0.06),
                          width: 0.5,
                        ),
                      ),
                      child: _history.isEmpty
                          ? Row(
                              children: [
                                Icon(
                                  Icons.history_rounded,
                                  size: 16,
                                  color: _C.text.withValues(alpha: 0.2),
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  'Belum ada aktivitas',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: _C.text.withValues(alpha: 0.25),
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ],
                            )
                          : Column(
                              children: List.generate(_history.length, (i) {
                                final isLast = i == _history.length - 1;
                                return Padding(
                                  padding: EdgeInsets.only(bottom: isLast ? 0 : 10),
                                  child: Row(
                                    children: [
                                      // Line indicator
                                      Column(
                                        children: [
                                          Container(
                                            width: 6,
                                            height: 6,
                                            decoration: BoxDecoration(
                                              color: isLast
                                                  ? _C.gold
                                                  : _C.text.withValues(alpha: 0.15),
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          _history[i],
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: isLast
                                                ? _C.text.withValues(alpha: 0.85)
                                                : _C.text.withValues(alpha: 0.35),
                                            fontWeight: isLast
                                                ? FontWeight.w500
                                                : FontWeight.w300,
                                            fontFamily: 'monospace',
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }),
                            ),
                    ),

                    const SizedBox(height: 8),

                    // Keterangan setState
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Text(
                        'Setiap aksi memanggil setState() untuk memperbarui UI',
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
// Widget: Section Label
// ─────────────────────────────────────────────────────────────────────────────
class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label, required this.tag});
  final String label;
  final String tag;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 9,
            letterSpacing: 2.8,
            fontWeight: FontWeight.w700,
            color: _C.text.withValues(alpha: 0.3),
          ),
        ),
        const SizedBox(width: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
          decoration: BoxDecoration(
            color: _C.blue.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            tag,
            style: TextStyle(
              fontSize: 9,
              fontFamily: 'monospace',
              color: _C.blue.withValues(alpha: 0.8),
              letterSpacing: 0.3,
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Widget: Action Button
// ─────────────────────────────────────────────────────────────────────────────
class _ActionButton extends StatefulWidget {
  const _ActionButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
    this.disabled = false,
  });

  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  final bool disabled;

  @override
  State<_ActionButton> createState() => _ActionButtonState();
}

class _ActionButtonState extends State<_ActionButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final effectiveColor = widget.disabled
        ? _C.text.withValues(alpha: 0.15)
        : widget.color;

    return GestureDetector(
      onTapDown: widget.disabled ? null : (_) => setState(() => _pressed = true),
      onTapUp: widget.disabled
          ? null
          : (_) {
              setState(() => _pressed = false);
              widget.onTap();
            },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.95 : 1.0,
        duration: const Duration(milliseconds: 100),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: widget.disabled
                ? _C.text.withValues(alpha: 0.04)
                : effectiveColor.withValues(alpha: _pressed ? 0.18 : 0.1),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: effectiveColor.withValues(alpha: 0.25),
              width: 0.5,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(widget.icon, color: effectiveColor, size: 18),
              const SizedBox(width: 8),
              Text(
                widget.label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: effectiveColor,
                  letterSpacing: -0.1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}