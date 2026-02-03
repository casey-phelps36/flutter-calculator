import 'package:flutter/material.dart';
import 'package:expressions/expressions.dart';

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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _expression = '';
  String _result = '';
  String _error = '';

  void _onButtonPressed(String value) {
    setState(() {
      _error = '';

      if (value == 'C') {
        // Clear button
        _expression = '';
        _result = '';
      } else if (value == '=') {
        // Equals button - calculate result
        _calculateResult();
      } else {
        // Append to expression
        _expression += value;
      }
    });
  }

  void _calculateResult() {
    if (_expression.isEmpty) {
      return;
    }

    try {
      // Replace × with * and ÷ with / for evaluation
      String evalExpression = _expression
          .replaceAll('×', '*')
          .replaceAll('÷', '/');

      // Check for division/modulo by zero
      if (evalExpression.contains('/0') || evalExpression.contains('%0')) {
        _error = 'Error: Division by zero';
        _result = '';
        return;
      }

      // Parse and evaluate the expression
      Expression exp = Expression.parse(evalExpression);
      const evaluator = ExpressionEvaluator();
      var result = evaluator.eval(exp, {});

      // Format the result
      if (result is num) {
        // Remove unnecessary decimal points
        if (result == result.toInt()) {
          _result = result.toInt().toString();
        } else {
          _result = result.toString();
        }
        _expression = '$_expression = $_result';
      }
    } catch (e) {
      _error = 'Error: Invalid expression';
      _result = '';
    }
  }

  Widget _buildButton(String text, {Color? color, Color? textColor}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Colors.grey[300],
            foregroundColor: textColor ?? Colors.black,
            padding: const EdgeInsets.all(24.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.0),
            ),
          ),
          onPressed: () => _onButtonPressed(text),
          child: Text(
            text,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('GitHub Copilot Calculator'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Display area
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24.0),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Expression display (accumulator)
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    reverse: true,
                    child: Text(
                      _expression.isEmpty ? '0' : _expression,
                      style: TextStyle(
                        fontSize: 32,
                        color: Colors.grey[700],
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Error display
                  if (_error.isNotEmpty)
                    Text(
                      _error,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.red,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.right,
                    ),
                ],
              ),
            ),
          ),
          // Button grid
          Expanded(
            flex: 4,
            child: Container(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  // Row 1: C, %, ÷, ×
                  Expanded(
                    child: Row(
                      children: [
                        _buildButton(
                          'C',
                          color: Colors.red[400],
                          textColor: Colors.white,
                        ),
                        _buildButton(
                          '%',
                          color: Colors.orange[400],
                          textColor: Colors.white,
                        ),
                        _buildButton(
                          '÷',
                          color: Colors.orange[400],
                          textColor: Colors.white,
                        ),
                        _buildButton(
                          '×',
                          color: Colors.orange[400],
                          textColor: Colors.white,
                        ),
                      ],
                    ),
                  ),
                  // Row 2: 7, 8, 9, -
                  Expanded(
                    child: Row(
                      children: [
                        _buildButton('7'),
                        _buildButton('8'),
                        _buildButton('9'),
                        _buildButton(
                          '-',
                          color: Colors.orange[400],
                          textColor: Colors.white,
                        ),
                      ],
                    ),
                  ),
                  // Row 3: 4, 5, 6, +
                  Expanded(
                    child: Row(
                      children: [
                        _buildButton('4'),
                        _buildButton('5'),
                        _buildButton('6'),
                        _buildButton(
                          '+',
                          color: Colors.orange[400],
                          textColor: Colors.white,
                        ),
                      ],
                    ),
                  ),
                  // Row 4: 1, 2, 3, (
                  Expanded(
                    child: Row(
                      children: [
                        _buildButton('1'),
                        _buildButton('2'),
                        _buildButton('3'),
                        _buildButton(
                          '(',
                          color: Colors.blue[300],
                          textColor: Colors.white,
                        ),
                      ],
                    ),
                  ),
                  // Row 5: 0, ., ), =
                  Expanded(
                    child: Row(
                      children: [
                        _buildButton('0'),
                        _buildButton('.'),
                        _buildButton(
                          ')',
                          color: Colors.blue[300],
                          textColor: Colors.white,
                        ),
                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: const EdgeInsets.all(4.0),
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green[500],
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.all(24.0),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                              onPressed: () => _onButtonPressed('='),
                              child: const Text(
                                '=',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
