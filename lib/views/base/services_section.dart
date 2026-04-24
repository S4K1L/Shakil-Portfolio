// lib/views/base/services_section.dart
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

class ServicesSection extends StatelessWidget {
  final List<Map<String, dynamic>> services;
  const ServicesSection({super.key, required this.services});

  IconData _iconFor(String name) {
    switch (name) {
      case "phone_android":
        return Icons.phone_android_rounded;
      case "api":
        return Icons.api_rounded;
      case "smart_toy":
        return Icons.smart_toy_rounded;
      case "architecture":
        return Icons.architecture_rounded;
      case "palette":
        return Icons.palette_rounded;
      case "rocket_launch":
        return Icons.rocket_launch_rounded;
      default:
        return Icons.bolt_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    int crossAxisCount = 1;
    if (width > 1300) {
      crossAxisCount = 3;
    } else if (width > 760) {
      crossAxisCount = 2;
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: services.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 18,
        mainAxisSpacing: 18,
        mainAxisExtent: 235,
      ),
      itemBuilder: (_, i) => FadeInUp(
        delay: Duration(milliseconds: 80 * i),
        child: _ServiceCard(
          icon: _iconFor(services[i]["icon"] as String? ?? ""),
          title: services[i]["title"] as String,
          desc: services[i]["desc"] as String,
          highlights:
              List<String>.from(services[i]["highlights"] as List? ?? []),
        ),
      ),
    );
  }
}

class _ServiceCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String desc;
  final List<String> highlights;
  const _ServiceCard({
    required this.icon,
    required this.title,
    required this.desc,
    required this.highlights,
  });

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final accent = Colors.greenAccent.shade400;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        transform: Matrix4.identity()
          ..translateByDouble(0, _hover ? -6.0 : 0.0, 0, 1),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              _hover
                  ? accent.withValues(alpha: 0.12)
                  : Colors.white.withValues(alpha: 0.03),
              Colors.white.withValues(alpha: 0.01),
            ],
          ),
          border: Border.all(
            color: _hover
                ? accent.withValues(alpha: 0.9)
                : accent.withValues(alpha: 0.35),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: accent.withValues(alpha: _hover ? 0.3 : 0.1),
              blurRadius: _hover ? 28 : 12,
              spreadRadius: _hover ? 2 : 0.5,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: accent.withValues(alpha: 0.4)),
                  ),
                  child: Icon(widget.icon, color: accent, size: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.title,
                    style: TextStyle(
                      color: accent,
                      fontWeight: FontWeight.w800,
                      fontSize: 17,
                      letterSpacing: 0.4,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              widget.desc,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 13,
                height: 1.55,
              ),
            ),
            const Spacer(),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: widget.highlights
                  .map((h) => Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: accent.withValues(alpha: 0.4),
                            width: 0.8,
                          ),
                        ),
                        child: Text(
                          h,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
