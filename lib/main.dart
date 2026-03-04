import 'dart:async';
import 'package:flutter/material.dart';

// 【提示】在 Windows 调试时，我们不引入 simple_pip_mode。
// 等你拿到 Mac 时，再取消下面这两行的注释：
// import 'dart:io';
// import 'package:simple_pip_mode/simple_pip_mode.dart';

void main() => runApp(
  const MaterialApp(debugShowCheckedModeBanner: false, home: FloatingClock()),
);

class FloatingClock extends StatefulWidget {
  const FloatingClock({super.key});
  @override
  State<FloatingClock> createState() => _FloatingClockState();
}

class _FloatingClockState extends State<FloatingClock> {
  String _timeString = "";

  @override
  void initState() {
    super.initState();
    Timer.periodic(
      const Duration(milliseconds: 10),
      (Timer t) => _updateTime(),
    );
  }

  void _updateTime() {
    if (!mounted) return;
    final now = DateTime.now();
    setState(() {
      _timeString =
          "${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}:${now.second.toString().padLeft(2, '0')}.${(now.millisecond ~/ 100)}";
    });
  }

  @override
  Widget build(BuildContext context) {
    // 【Windows 调试版逻辑】
    // 因为 Windows 不支持 PipWidget，我们直接显示 UI。
    return _buildClockUI(isPip: false);

    /* 【将来在 Mac 上使用的代码逻辑】：
    if (Platform.isIOS) {
      return PipWidget(
        pipChild: _buildClockUI(isPip: true),
        child: _buildClockUI(isPip: false),
      );
    } else {
      return _buildClockUI(isPip: false);
    }
    */
  }

  Widget _buildClockUI({required bool isPip}) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.greenAccent.withValues(alpha: 0.5),
              width: 2,
            ),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Text(
            _timeString,
            style: TextStyle(
              color: Colors.greenAccent,
              fontSize: isPip ? 40 : 80,
              fontWeight: FontWeight.bold,
              fontFamily: 'monospace',
            ),
          ),
        ),
      ),
    );
  }
}
