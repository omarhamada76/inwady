import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BentoCard extends StatefulWidget {
  final Widget child;
  final Color? color;
  final Gradient? gradient;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final bool useTilt;

  const BentoCard({
    super.key,
    required this.child,
    this.color,
    this.gradient,
    this.width,
    this.height,
    this.padding,
    this.onTap,
    this.useTilt = true,
  });

  @override
  State<BentoCard> createState() => _BentoCardState();
}

class _BentoCardState extends State<BentoCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  Offset _tiltOffset = Offset.zero;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.96).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handlePanUpdate(DragUpdateDetails details, Size size) {
    if (!widget.useTilt) return;
    setState(() {
      _tiltOffset = Offset(
        (details.localPosition.dx / size.width) * 2 - 1,
        (details.localPosition.dy / size.height) * 2 - 1,
      );
    });
  }

  void _handlePanEnd(DragEndDetails details) {
    if (!widget.useTilt) return;
    setState(() {
      _tiltOffset = Offset.zero;
    });
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => widget.useTilt ? null : null,
      onExit: (_) => setState(() => _tiltOffset = Offset.zero),
      child: GestureDetector(
        onTapDown: (_) => _controller.forward(),
        onTapUp: (_) => _controller.reverse(),
        onTapCancel: () => _controller.reverse(),
        onTap: widget.onTap,
        onPanUpdate: (details) => _handlePanUpdate(details, context.size ?? Size.zero),
        onPanEnd: _handlePanEnd,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.001) // perspective
                ..rotateX(_tiltOffset.dy * 0.1)
                ..rotateY(-_tiltOffset.dx * 0.1)
                ..scaleByDouble(_scaleAnimation.value, _scaleAnimation.value, _scaleAnimation.value, 1.0),
              child: Container(
                width: widget.width,
                height: widget.height,
                padding: widget.padding ?? EdgeInsets.all(24.w),
                decoration: BoxDecoration(
                  color: widget.color ?? Colors.white,
                  gradient: widget.gradient,
                  borderRadius: BorderRadius.circular(32.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 40,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: widget.child,
              ),
            );
          },
        ),
      ),
    );
  }
}
