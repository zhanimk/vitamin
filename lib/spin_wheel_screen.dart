import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_fortune_wheel/flutter_fortune_wheel.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/models/product.dart';
import 'package:myapp/providers/order_history_provider.dart';
import 'package:provider/provider.dart';

class SpinWheelScreen extends StatefulWidget {
  final Map<String, dynamic> orderData;

  const SpinWheelScreen({super.key, required this.orderData});

  @override
  State<SpinWheelScreen> createState() => _SpinWheelScreenState();
}

class _SpinWheelScreenState extends State<SpinWheelScreen> with TickerProviderStateMixin {
  final StreamController<int> _selected = StreamController<int>();
  final List<String> _items = [
    '10% off',
    'Free Shipping',
    '500 ₸ off',
    'Try Again',
    '20% off',
    'A Special Gift',
    '15% off',
    'Nothing'
  ];
  String? _wonPrize;
  bool _isSpinning = false;
  bool _spinCompleted = false;
  bool _isCompletingOrder = false; // To show loading indicator

  late AnimationController _buttonAnimationController;
  late Animation<double> _buttonScaleAnimation;

  @override
  void initState() {
    super.initState();
    _buttonAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _buttonScaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(
        parent: _buttonAnimationController,
        curve: Curves.easeOut,
      ),
    );
  }

  @override
  void dispose() {
    _selected.close();
    _buttonAnimationController.dispose();
    super.dispose();
  }

  void _handleSpin() {
    if (_isSpinning) return;

    _buttonAnimationController.forward().then((_) => _buttonAnimationController.reverse());

    setState(() {
      _isSpinning = true;
    });

    final selected = Fortune.randomInt(0, _items.length);
    _selected.add(selected);
    final prize = _items[selected];

    if (prize != 'Nothing' && prize != 'Try Again') {
      _wonPrize = prize;
    }
  }

  void _onSpinEnd() {
    setState(() {
      _isSpinning = false;
      _spinCompleted = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_wonPrize != null ? 'Congratulations! You won: $_wonPrize' : 'Better luck next time!'),
        duration: const Duration(seconds: 3),
        backgroundColor: _wonPrize != null ? const Color(0xFF8A2BE2) : Colors.grey,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 10,
      ),
    );
  }

  Future<void> _completeOrder() async {
    if (_isCompletingOrder) return;

    setState(() {
      _isCompletingOrder = true;
    });

    final orderHistoryProvider = Provider.of<OrderHistoryProvider>(context, listen: false);
    
    try {
      await orderHistoryProvider.addOrder(
          products: widget.orderData['products'] as List<Product>,
          total: widget.orderData['total'] as double,
          discount: widget.orderData['discount'] as String?,
          prizeWon: _wonPrize, 
      );
      
      if (mounted) {
        context.go('/order-success', extra: widget.orderData['total']);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to save order: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isCompletingOrder = false;
        });
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E5F5),
      appBar: AppBar(
        title: Text('Spin for a Prize!', style: GoogleFonts.playfairDisplay(color: const Color(0xFF4A148C), fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'You earned a spin!',
              style: GoogleFonts.playfairDisplay(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF4A148C),
                shadows: [
                  const Shadow(blurRadius: 15.0, color: Color(0xFF8A2BE2), offset: Offset(0, 0)),
                  const Shadow(blurRadius: 25.0, color: Color(0xFF8A2BE2), offset: Offset(0, 0)),
                ],
              ),
            ),
            const SizedBox(height: 40),
            Container(
              height: 320,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: const Color(0xFF8A2BE2).withAlpha(200), blurRadius: 40, spreadRadius: 5),
                  BoxShadow(color: Colors.white.withAlpha(150), blurRadius: 60, spreadRadius: 10)
                ],
              ),
              child: FortuneWheel(
                selected: _selected.stream,
                animateFirst: false,
                items: [
                  for (var item in _items)
                    FortuneItem(
                        child: Text(item, style: GoogleFonts.lato(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white)),
                        style: const FortuneItemStyle(
                          color: Color(0xFF4A148C),
                          borderColor: Color(0xFFD1C4E9),
                          borderWidth: 4,
                        )),
                ],
                onAnimationEnd: _onSpinEnd,
                indicators: const <FortuneIndicator>[
                  FortuneIndicator(
                    alignment: Alignment.topCenter,
                    child: TriangleIndicator(color: Color(0xFFFFEB3B), width: 40, height: 40, elevation: 10),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 60),
            if (!_spinCompleted) _buildSpinButton(),
            if (_spinCompleted) _buildCompleteOrderButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildSpinButton() {
    return ScaleTransition(
      scale: _buttonScaleAnimation,
      child: GestureDetector(
        onTap: _handleSpin,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(38),
                blurRadius: 15,
                spreadRadius: 2,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: _isSpinning
              ? const CircularProgressIndicator(color: Color(0xFF4A148C))
              : Text(
                  'SPIN!',
                  style: GoogleFonts.lato(
                    color: const Color(0xFF4A148C),
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
        ),
      ),
    );
  }

  Widget _buildCompleteOrderButton() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: const Color(0xFF8A2BE2),
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        elevation: 15,
        shadowColor: const Color(0xFF8A2BE2).withAlpha(150),
      ),
      onPressed: _completeOrder,
      child: _isCompletingOrder
          ? const SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3),
            )
          : Text('Complete Order', style: GoogleFonts.lato(fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }
}
