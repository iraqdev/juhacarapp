import 'package:flutter/material.dart';

class WalletOptions extends StatefulWidget {
  @override
  _WalletOptionsState createState() => _WalletOptionsState();
}

class _WalletOptionsState extends State<WalletOptions> {
  bool _showWalletOptions = false;
  void _resetVisibility() {
    setState(() {
      _showWalletOptions = false;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!_showWalletOptions)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0,horizontal: 16),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _showWalletOptions = true;
                });
              },
              child: AnimatedContainer(
                duration: Duration(milliseconds: 300),
                width: double.infinity,
                height: 65,
                decoration: ShapeDecoration(
                  // color: Color(0xFF1A535C),
                  color: Colors.black87,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Center(
                  child: Text(
                    'Add Money To Wallet',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontFamily: 'Cairo',
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ),
        if (_showWalletOptions) ...[
          WalletOption(
            text: 'زين كاش',
            imagePath: 'assets/icons/zaincash.png',
            onOptionSelected: _resetVisibility,
          ),
          WalletOption(
            text: 'فيزا',
            imagePath: 'assets/icons/visa.png',
            onOptionSelected: _resetVisibility,
          ),
          WalletOption(
            text: 'ماستر كارد',
            imagePath: 'assets/icons/master.png',
            onOptionSelected: _resetVisibility,
          ),
        ],
      ],
    );
  }
}

class WalletOption extends StatelessWidget {
  final String text;
  final String imagePath;
  final VoidCallback onOptionSelected;

  WalletOption({
    required this.text,
    required this.imagePath,
    required this.onOptionSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: GestureDetector(
        onTap: onOptionSelected,
        child: Container(
          width: 396,
          height: 44,
          padding: const EdgeInsets.only(left: 249),
          clipBehavior: Clip.antiAlias,
          decoration: ShapeDecoration(
            color: Color(0xFFF7F7F7),
            shape: RoundedRectangleBorder(
              side: BorderSide(width: 1, color: Color(0xFFE6E6E6)),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                text,
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Color(0xFF282828),
                  fontSize: 16,
                  fontFamily: 'Cairo',
                  fontWeight: FontWeight.w700,
                  height: 0.07,
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 56,
                height: 44,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(imagePath),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
