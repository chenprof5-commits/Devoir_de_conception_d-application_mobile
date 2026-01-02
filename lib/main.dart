import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.black,
        useMaterial3: true,
      ),
      home: const CalculatorHome(),
    );
  }
}

class CalculatorHome extends StatefulWidget {
  const CalculatorHome({super.key});

  @override
  State<CalculatorHome> createState() => _CalculatorHomeState();
}

class _CalculatorHomeState extends State<CalculatorHome> {
  String _displayText = '0';
  double _firstOperand = 0;
  double _secondOperand = 0;
  String _operator = '';
  bool _shouldRefreshDisplay = false;
  
  // Scientific Memory
  double _memory = 0;
  bool _isSecond = false;
  bool _isRad = true;

  void _buttonPressed(String buttonText) {
    setState(() {
      if (buttonText == 'AC') {
        _displayText = '0';
        _firstOperand = 0;
        _secondOperand = 0;
        _operator = '';
        _shouldRefreshDisplay = false;
      } else if (['+', '-', '×', '÷', 'xʸ'].contains(buttonText)) {
        try {
           _firstOperand = double.parse(_displayText.replaceAll(',', '.'));
           _operator = buttonText;
           _shouldRefreshDisplay = true;
        } catch (e) {
           _displayText = 'Error';
           _shouldRefreshDisplay = true;
        }
      } else if (buttonText == '.') {
        if (_shouldRefreshDisplay) {
           _displayText = '0.';
           _shouldRefreshDisplay = false;
        } else if (!_displayText.contains('.')) {
          _displayText += buttonText;
        }
      } else if (buttonText == '=') {
        try {
          _secondOperand = double.parse(_displayText.replaceAll(',', '.'));
          if (_operator.isNotEmpty) {
            switch (_operator) {
              case '+': _displayText = (_firstOperand + _secondOperand).toString(); break;
              case '-': _displayText = (_firstOperand - _secondOperand).toString(); break;
              case '×': _displayText = (_firstOperand * _secondOperand).toString(); break;
              case '÷': 
                if (_secondOperand != 0) _displayText = (_firstOperand / _secondOperand).toString(); 
                else _displayText = 'Error'; 
                break;
              case 'xʸ': _displayText = (math.pow(_firstOperand, _secondOperand)).toString(); break;
            }
          }
        } catch (e) {
           _displayText = 'Error';
        }
        _formatDisplay();
        _operator = '';
        _shouldRefreshDisplay = true;
      } else if (buttonText == '%') {
         try {
           double current = double.parse(_displayText.replaceAll(',', '.'));
           _displayText = (current / 100).toString();
           _formatDisplay();
         } catch (e) {
           _displayText = 'Error';
         }
      } else if (buttonText == '+/-') {
          if (_displayText != '0' && _displayText != 'Error') {
            if (_displayText.startsWith('-')) {
              _displayText = _displayText.substring(1);
            } else {
              _displayText = '-$_displayText';
            }
          }
      } 

      else if (buttonText == 'mc') {
         _memory = 0;
      } else if (buttonText == 'm+') {
         try { _memory += double.parse(_displayText.replaceAll(',', '.')); } catch (_) {}
      } else if (buttonText == 'm-') {
         try { _memory -= double.parse(_displayText.replaceAll(',', '.')); } catch (_) {}
      } else if (buttonText == 'mr') {
         _displayText = _memory.toString();
         _formatDisplay();
         _shouldRefreshDisplay = true;
      }

      else if (buttonText == 'Rand') {
         _displayText = math.Random().nextDouble().toString();
         _formatDisplay();
         _shouldRefreshDisplay = true;
      }
      else if (buttonText == 'π') {
        _displayText = math.pi.toString();
        _shouldRefreshDisplay = true;
      }
      else if (buttonText == 'e') {
        _displayText = math.e.toString();
        _shouldRefreshDisplay = true;
      }
      else if (buttonText == 'EE') {
         if (!_displayText.contains('e')) {
            _displayText += 'e';
         }
      }
      else if (buttonText == '2nd') {
         _isSecond = !_isSecond;
      }
      else if (buttonText == '(' || buttonText == ')') {
         // Not supported yet
      }
       else if (['sin', 'cos', 'tan', 'sinh', 'cosh', 'tanh', 'x²', 'x³', 'eˣ', '10ˣ', '1/x', '√', '∛', 'ln', 'log₁₀', 'x!'].contains(buttonText)) {
         try {
           String op = buttonText;
           if (_isSecond) {
              if (op == 'sin') op = 'sin⁻¹';
              else if (op == 'cos') op = 'cos⁻¹';
              else if (op == 'tan') op = 'tan⁻¹';
              else if (op == 'sinh') op = 'sinh⁻¹';
              else if (op == 'cosh') op = 'cosh⁻¹';
              else if (op == 'tanh') op = 'tanh⁻¹';

           }

           double value = double.parse(_displayText.replaceAll(',', '.'));
           double result = 0;
           
           double toRad(double val) => _isRad ? val : val * (math.pi / 180);
           double fromRad(double val) => _isRad ? val : val * (180 / math.pi);

           switch (op) {
              case 'sin': result = math.sin(toRad(value)); break;
              case 'cos': result = math.cos(toRad(value)); break;
              case 'tan': result = math.tan(toRad(value)); break;
              case 'sin⁻¹': result = fromRad(math.asin(value)); break;
              case 'cos⁻¹': result = fromRad(math.acos(value)); break;
              case 'tan⁻¹': result = fromRad(math.atan(value)); break;
              
              case 'sinh': result = (math.exp(value) - math.exp(-value)) / 2; break;
              case 'cosh': result = (math.exp(value) + math.exp(-value)) / 2; break;
              case 'tanh': 
                  double ex = math.exp(value);
                  double emx = math.exp(-value);
                  result = (ex - emx) / (ex + emx); 
                  break;

              case 'sinh⁻¹': result = math.log(value + math.sqrt(value * value + 1)); break;
              case 'cosh⁻¹': result = math.log(value + math.sqrt(value * value - 1)); break;
              case 'tanh⁻¹': result = 0.5 * math.log((1 + value) / (1 - value)); break;
              
              case 'x²': result = math.pow(value, 2).toDouble(); break;
              case 'x³': result = math.pow(value, 3).toDouble(); break;
              case 'eˣ': result = math.exp(value); break;
              case '10ˣ': result = math.pow(10, value).toDouble(); break;
              case '1/x': if (value != 0) result = 1 / value; else result = double.nan; break;
              case '√': if (value >= 0) result = math.sqrt(value); else result = double.nan; break;
              case '∛': result = math.pow(value, 1/3).toDouble(); break; 
              case 'ln': if (value > 0) result = math.log(value); else result = double.nan; break;
              case 'log₁₀': if (value > 0) result = math.log(value) / math.ln10; else result = double.nan; break;
              case 'x!': 
                 if (value >= 0 && value % 1 == 0 && value < 170) {
                   result = 1;
                   for (int i = 1; i <= value.toInt(); i++) result *= i;
                 } else {
                   result = double.nan; 
                 }
                 break;
           }
           _displayText = result.toString();
           _formatDisplay();
           _shouldRefreshDisplay = true;
         } catch (e) {
            _displayText = 'Error';
            _shouldRefreshDisplay = true;
         }
      }
      else if (buttonText == 'Rad') {
        _isRad = true;
      } else if (buttonText == 'Deg') {
        _isRad = false;
      }
       else { // Numbers
        if (_displayText == 'Error') {
           _displayText = buttonText;
           _shouldRefreshDisplay = false;
        } else if (_displayText == '0' || _shouldRefreshDisplay) {
          _displayText = buttonText;
          _shouldRefreshDisplay = false;
        } else {
          _displayText += buttonText;
        }
      }
    });
  }

   void _formatDisplay() {
      if (_displayText.endsWith('.0')) {
          _displayText = _displayText.substring(0, _displayText.length - 2);
      }
   }

  // Portrait mode button builder
  Widget _buildButton(String text, Color backgroundColor, Color textColor, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Container(
        margin: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          onPressed: () => _buttonPressed(text),
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor,
            foregroundColor: textColor,
            shape: text == '0'
                ? const StadiumBorder()
                : const CircleBorder(),
            padding: const EdgeInsets.all(16), 
          ),
          child: Text(
            text,
            style: const TextStyle(fontSize: 30),
          ),
        ),
      ),
    );
  }
  
  // Landscape mode button builder
  Widget _buildSciButton(String text, Color bg, Color fg, {int flex = 1}) {
      return Expanded(
          flex: flex,
          child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                  onPressed: () => _buttonPressed(text),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: bg,
                      foregroundColor: fg,
                      shape: const StadiumBorder(),
                      padding: EdgeInsets.zero,
                  ),
                  child: Text(
                      text, 
                      style: TextStyle(
                          fontSize: 16, 
                          fontWeight: FontWeight.w400
                      ),
                      textAlign: TextAlign.center,
                   )
              )
          )
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        bottom: false,
        child: OrientationBuilder(
          builder: (context, orientation) {
            if (orientation == Orientation.portrait) {
              return _buildPortraitLayout();
            } else {
              return _buildLandscapeLayout();
            }
          },
        ),
      ),
    );
  }

  Widget _buildPortraitLayout() {
    return Column(
          children: [
            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                child: SingleChildScrollView(
                   scrollDirection: Axis.horizontal,
                   reverse: true,
                   child: Text(
                    _displayText.replaceAll('.', ','), 
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 80,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ),
              ),
            ),

            Row(
              children: [
                _buildButton('AC', Colors.grey, Colors.black),
                _buildButton('+/-', Colors.grey, Colors.black),
                _buildButton('%', Colors.grey, Colors.black),
                _buildButton('÷', Colors.orange, Colors.white),
              ],
            ),
            Row(
              children: [
                _buildButton('7', Colors.grey[850]!, Colors.white),
                _buildButton('8', Colors.grey[850]!, Colors.white),
                _buildButton('9', Colors.grey[850]!, Colors.white),
                _buildButton('×', Colors.orange, Colors.white),
              ],
            ),
            Row(
              children: [
                _buildButton('4', Colors.grey[850]!, Colors.white),
                _buildButton('5', Colors.grey[850]!, Colors.white),
                _buildButton('6', Colors.grey[850]!, Colors.white),
                _buildButton('-', Colors.orange, Colors.white),
              ],
            ),
            Row(
              children: [
                _buildButton('1', Colors.grey[850]!, Colors.white),
                _buildButton('2', Colors.grey[850]!, Colors.white),
                _buildButton('3', Colors.grey[850]!, Colors.white),
                _buildButton('+', Colors.orange, Colors.white),
              ],
            ),
            Row(
              children: [
                _buildButton('0', Colors.grey[850]!, Colors.white, flex: 2),
                _buildButton('.', Colors.grey[850]!, Colors.white),
                _buildButton('=', Colors.orange, Colors.white),
              ],
            ),
            const SizedBox(height: 10),
          ],
        );
  }

  Widget _buildLandscapeLayout() {
      final sciBg = const Color.fromARGB(255, 33, 33, 33);
      final numBg = Colors.grey[850]!;
      final opBg = Colors.orange;
      final topBg = Colors.grey;

      return Column(
          children: [
              Expanded(
                child: Container(
                    alignment: Alignment.bottomRight,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 0),
                    child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        reverse: true,
                        child: Text(
                            _displayText.replaceAll('.', ','),
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 50, 
                                fontWeight: FontWeight.w300,
                            ),
                        ),
                    ),
                ),
            ),
            Expanded(flex: 5, child: Row(
                children: [

                    Expanded(flex: 6, child: Column(
                        children: [
                           Row(children: [
                               _buildSciButton('(', sciBg, Colors.white),
                               _buildSciButton(')', sciBg, Colors.white),
                               _buildSciButton('mc', sciBg, Colors.white),
                               _buildSciButton('m+', sciBg, Colors.white),
                               _buildSciButton('m-', sciBg, Colors.white),
                               _buildSciButton('mr', sciBg, Colors.white),
                           ]),
                           Row(children: [
                               _buildSciButton('2nd', sciBg, Colors.white),
                               _buildSciButton('x²', sciBg, Colors.white),
                               _buildSciButton('x³', sciBg, Colors.white),
                               _buildSciButton('xʸ', sciBg, Colors.white),
                               _buildSciButton('eˣ', sciBg, Colors.white),
                               _buildSciButton('10ˣ', sciBg, Colors.white),
                           ]),
                           Row(children: [
                               _buildSciButton('1/x', sciBg, Colors.white),
                               _buildSciButton('√', sciBg, Colors.white),
                               _buildSciButton('∛', sciBg, Colors.white),
                               _buildSciButton('ln', sciBg, Colors.white),
                               _buildSciButton('log₁₀', sciBg, Colors.white),
                               _buildSciButton('x!', sciBg, Colors.white),
                           ]),
                           Row(children: [
                               _buildSciButton('sin', sciBg, Colors.white),
                               _buildSciButton('cos', sciBg, Colors.white),
                               _buildSciButton('tan', sciBg, Colors.white),
                               _buildSciButton('e', sciBg, Colors.white),
                               _buildSciButton('EE', sciBg, Colors.white),
                               _buildSciButton('Rad', sciBg, Colors.white), // Moved here to fill
                           ]),
                           Row(children: [
                               _buildSciButton('sinh', sciBg, Colors.white),
                               _buildSciButton('cosh', sciBg, Colors.white),
                               _buildSciButton('tanh', sciBg, Colors.white),
                               _buildSciButton('π', sciBg, Colors.white),
                               _buildSciButton('Rand', sciBg, Colors.white),
                               _buildSciButton(_isRad ? 'Deg' : 'Rad', sciBg, Colors.white), // Toggle
                           ]),
                        ],
                    )),

                    Expanded(flex: 4, child: Column(
                        children: [
                            Row(children: [
                                _buildSciButton('AC', topBg, Colors.black),
                                _buildSciButton('+/-', topBg, Colors.black),
                                _buildSciButton('%', topBg, Colors.black),
                                _buildSciButton('÷', opBg, Colors.white),
                            ]),
                            Row(children: [
                                _buildSciButton('7', numBg, Colors.white),
                                _buildSciButton('8', numBg, Colors.white),
                                _buildSciButton('9', numBg, Colors.white),
                                _buildSciButton('×', opBg, Colors.white),
                            ]),
                            Row(children: [
                                _buildSciButton('4', numBg, Colors.white),
                                _buildSciButton('5', numBg, Colors.white),
                                _buildSciButton('6', numBg, Colors.white),
                                _buildSciButton('-', opBg, Colors.white),
                            ]),
                            Row(children: [
                                _buildSciButton('1', numBg, Colors.white),
                                _buildSciButton('2', numBg, Colors.white),
                                _buildSciButton('3', numBg, Colors.white),
                                _buildSciButton('+', opBg, Colors.white),
                            ]),
                             Row(children: [
                                _buildSciButton('0', numBg, Colors.white, flex: 2),
                                _buildSciButton('.', numBg, Colors.white),
                                _buildSciButton('=', opBg, Colors.white),
                            ]),
                        ],
                    )), 
                ]
            ))
          ]
      );
  }
}
