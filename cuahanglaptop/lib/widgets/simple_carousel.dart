import 'dart:async';
import 'package:flutter/material.dart';

/// A minimal, reusable PageView-based carousel with optional autoplay and
/// dot indicators. Use [itemBuilder] to render each page.
class SimpleCarousel extends StatefulWidget {
  final int itemCount;
  final IndexedWidgetBuilder itemBuilder;
  final double height;
  final bool autoPlay;
  final Duration interval;
  final bool showIndicator;

  const SimpleCarousel({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.height = 200,
    this.autoPlay = true,
    this.interval = const Duration(seconds: 4),
    this.showIndicator = true,
  });

  @override
  State<SimpleCarousel> createState() => _SimpleCarouselState();
}

class _SimpleCarouselState extends State<SimpleCarousel> {
  late final PageController _controller;
  Timer? _timer;
  int _current = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController(viewportFraction: 0.9, initialPage: 0);
    if (widget.autoPlay && widget.itemCount > 1) {
      _timer = Timer.periodic(widget.interval, (_) {
        if (!mounted) return;
        final next = (_current + 1) % widget.itemCount;
        _controller.animateToPage(next, duration: const Duration(milliseconds: 600), curve: Curves.easeInOut);
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: Column(
        children: [
          Expanded(
            child: PageView.builder(
              controller: _controller,
              itemCount: widget.itemCount,
              onPageChanged: (idx) => setState(() => _current = idx),
              itemBuilder: widget.itemBuilder,
            ),
          ),
          if (widget.showIndicator)
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(widget.itemCount, (i) {
                  final active = i == _current;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: active ? 10 : 8,
                    height: active ? 10 : 8,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: active ? Theme.of(context).primaryColor : Colors.grey.shade300,
                    ),
                  );
                }),
              ),
            ),
        ],
      ),
    );
  }
}
