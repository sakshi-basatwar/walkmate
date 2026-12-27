import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:walkmate/color/app_color.dart';
import 'package:walkmate/screens/user_details.dart';

class OtpPage extends StatefulWidget {
  final String phoneNumber;
  const OtpPage({super.key, required this.phoneNumber});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> with SingleTickerProviderStateMixin {
  final List<TextEditingController> _ctls =
      List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _nodes = List.generate(4, (_) => FocusNode());

  int _timer = 30;
  Timer? _countdown;

  late AnimationController _animCtrl;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600));
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut));
    _animCtrl.forward();
    _startCountdown();
  }

  void _startCountdown() {
    _countdown?.cancel();
    setState(() => _timer = 30);
    _countdown = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      setState(() {
        if (_timer > 0) {
          _timer--;
        } else {
          t.cancel();
        }
      });
    });
  }

  void _verifyOtp() {
    final otp = _ctls.map((c) => c.text).join();
    if (otp.length < 4) {
      _snack('Please enter all 4 digits');
      return;
    }
    if (otp == '1234') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const UserDetailsPage()),
      );
    } else {
      _snack('Invalid OTP — please try again');
      for (final c in _ctls) c.clear();
      _nodes[0].requestFocus();
    }
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        content: Text(msg),
        backgroundColor: AppColor.navy,
        behavior: SnackBarBehavior.floating,
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
      ));
  }

  Widget _box(int i) {
    return SizedBox(
      width: 60,
      height: 68,
      child: TextField(
        controller: _ctls[i],
        focusNode: _nodes[i],
        autofocus: i == 0,
        maxLength: 1,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        style: const TextStyle(
            fontSize: 26, fontWeight: FontWeight.w800, color: AppColor.navy),
        decoration: InputDecoration(
          counterText: '',
          fillColor: AppColor.card,
          filled: true,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE0E6E3), width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide:
                const BorderSide(color: AppColor.primary, width: 2),
          ),
        ),
        onChanged: (v) {
          if (v.isNotEmpty && i < 3) {
            _nodes[i + 1].requestFocus();
          } else if (v.isEmpty && i > 0) {
            _nodes[i - 1].requestFocus();
          }
          if (i == 3 && v.isNotEmpty) _verifyOtp();
        },
      ),
    );
  }

  @override
  void dispose() {
    for (final c in _ctls) c.dispose();
    for (final n in _nodes) n.dispose();
    _countdown?.cancel();
    _animCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: AppColor.card,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                          color: Color(0x0F000000),
                          blurRadius: 8,
                          offset: Offset(0, 2))
                    ],
                  ),
                  child: const Icon(Icons.arrow_back_ios_new,
                      color: AppColor.navy, size: 18),
                ),
              ),
              const SizedBox(height: 32),
              SlideTransition(
                position: _slideAnim,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: AppColor.primaryLight,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.lock_outline_rounded,
                          color: AppColor.primary, size: 28),
                    ),
                    const SizedBox(height: 20),
                    const Text('Verify your number',
                        style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                            color: AppColor.navy)),
                    const SizedBox(height: 8),
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(
                            fontSize: 14, color: AppColor.muted),
                        children: [
                          const TextSpan(text: 'We sent a 4-digit code to '),
                          TextSpan(
                            text: '+91 ${widget.phoneNumber}',
                            style: const TextStyle(
                                color: AppColor.navy,
                                fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                    // OTP boxes
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(4, (i) => _box(i)),
                    ),
                    const SizedBox(height: 20),
                    // Timer / resend
                    Center(
                      child: _timer > 0
                          ? RichText(
                              text: TextSpan(
                                style: const TextStyle(
                                    fontSize: 14, color: AppColor.muted),
                                children: [
                                  const TextSpan(text: 'Resend code in '),
                                  TextSpan(
                                    text:
                                        '00:${_timer.toString().padLeft(2, '0')}',
                                    style: const TextStyle(
                                        color: AppColor.navy,
                                        fontWeight: FontWeight.w700),
                                  ),
                                ],
                              ),
                            )
                          : GestureDetector(
                              onTap: _startCountdown,
                              child: const Text(
                                'Resend OTP',
                                style: TextStyle(
                                    color: AppColor.primary,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14),
                              ),
                            ),
                    ),
                    const SizedBox(height: 40),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _verifyOtp,
                        child: const Text('Verify'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
