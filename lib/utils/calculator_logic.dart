import 'dart:math';

class CalculatorOutput {
  final String result;
  final String error;
  CalculatorOutput(this.result, this.error);
}

class CalculatorLogic {
  int programmerRadix = 10;

  String handleInput(String exp, String v) {
    return _withImplicit(exp, v);
  }

  String _withImplicit(String exp, String v) {
    if (exp.isNotEmpty) {
      String last = exp[exp.length - 1];

      bool lastNum = RegExp(r'[0-9.]').hasMatch(last);
      bool lastClose = last == ')';
      bool lastConst = last == 'π' || last == 'e';

      bool nextOpen = v == '(';
      bool nextConst = v == 'π' || v == 'e';

      bool nextFunc = v.startsWith('sin(') ||
          v.startsWith('cos(') ||
          v.startsWith('tan(') ||
          v.startsWith('ln(') ||
          v.startsWith('log(') ||
          v.startsWith('sqrt(');

      if ((lastClose || lastConst) && (nextOpen || nextConst || nextFunc)) {
        exp += '*';
      }

      if (lastNum && (nextOpen || nextConst || nextFunc)) {
        exp += '*';
      }
    }

    return exp + v;
  }

  CalculatorOutput calculateExpression(
    String exp,
    bool isDeg, {
    int precision = 4,
  }) {
    try {
      if (exp.trim().isEmpty) return CalculatorOutput('', '');

      String s = _preprocess(exp);
      List<String> tokens = _tokenize(s);
      List<String> rpn = _toRPN(tokens);
      double result = _evalRPN(rpn, isDeg);
      String formatted = result.toStringAsFixed(precision);

      return CalculatorOutput(_strip(formatted), '');
    } catch (_) {
      return CalculatorOutput('', 'Error');
    }
  }

  String _preprocess(String s) {
    s = s.replaceAll('×', '*').replaceAll('÷', '/');
    s = s.replaceAll('π', pi.toString());
    s = s.replaceAll('e', e.toString());
    return s;
  }

  List<String> _tokenize(String s) {
    List<String> out = [];
    String buf = '';

    for (int i = 0; i < s.length; i++) {
      String c = s[i];

      if ('+-*/()^!'.contains(c)) {
        if (buf.isNotEmpty) {
          out.add(buf);
          buf = '';
        }
        out.add(c);
      } else {
        buf += c;
      }
    }

    if (buf.isNotEmpty) out.add(buf);
    return out;
  }

  bool _isFunc(String t) {
    return t == 'sin' ||
        t == 'cos' ||
        t == 'tan' ||
        t == 'ln' ||
        t == 'log' ||
        t == 'sqrt';
  }

  int _prec(String op) {
    if (op == '!') return 4;
    if (op == '^') return 3;
    if (op == '*' || op == '/') return 2;
    if (op == '+' || op == '-') return 1;
    return 0;
  }

  List<String> _toRPN(List<String> tokens) {
    List<String> out = [];
    List<String> st = [];

    for (String t in tokens) {
      if (RegExp(r'^[0-9.]+$').hasMatch(t)) {
        out.add(t);
      } else if (_isFunc(t)) {
        st.add(t);
      } else if ('+-*/^!'.contains(t)) {
        while (st.isNotEmpty && _prec(st.last) >= _prec(t)) {
          out.add(st.removeLast());
        }
        st.add(t);
      } else if (t == '(') {
        st.add(t);
      } else if (t == ')') {
        while (st.isNotEmpty && st.last != '(') {
          out.add(st.removeLast());
        }
        if (st.isNotEmpty) st.removeLast();
        if (st.isNotEmpty && _isFunc(st.last)) {
          out.add(st.removeLast());
        }
      }
    }

    while (st.isNotEmpty) out.add(st.removeLast());
    return out;
  }

  double _evalRPN(List<String> rpn, bool isDeg) {
    List<double> st = [];

    for (String t in rpn) {
      if (RegExp(r'^[0-9.]+$').hasMatch(t)) {
        st.add(double.parse(t));
      } else if (t == '+') {
        double b = st.removeLast(), a = st.removeLast();
        st.add(a + b);
      } else if (t == '-') {
        double b = st.removeLast(), a = st.removeLast();
        st.add(a - b);
      } else if (t == '*') {
        double b = st.removeLast(), a = st.removeLast();
        st.add(a * b);
      } else if (t == '/') {
        double b = st.removeLast(), a = st.removeLast();
        if (b == 0) throw Exception("Divide by zero");
        st.add(a / b);
      } else if (t == '^') {
        double b = st.removeLast(), a = st.removeLast();
        st.add(pow(a, b).toDouble());
      } else if (t == '!') {
        double a = st.removeLast();
        if (a < 0) throw Exception("Invalid factorial");
        st.add(_fact(a.toInt()).toDouble());
      } else if (_isFunc(t)) {
        double a = st.removeLast();

        if (t == 'sin') st.add(isDeg ? sin(a * pi / 180) : sin(a));
        if (t == 'cos') st.add(isDeg ? cos(a * pi / 180) : cos(a));
        if (t == 'tan') {
          double radians = isDeg ? (a * pi / 180) : a;
          if ((radians % (pi / 2)).abs() < 0.0000001 && (radians / (pi / 2)).round().isOdd) {
            throw Exception("Undefined tan()");
          }
          st.add(tan(radians));
        }
        if (t == 'ln') st.add(log(a));
        if (t == 'log') st.add(log(a) / ln10);

        if (t == 'sqrt') {
          if (a < 0) throw Exception("Invalid sqrt");
          st.add(sqrt(a));
        }
      }
    }

    return st.last;
  }

  int _fact(int n) {
    if (n < 0) return 1;
    int r = 1;
    for (int i = 1; i <= n; i++) r *= i;
    return r;
  }

  String _strip(String s) {
    if (!s.contains('.')) return s;
    while (s.contains('.') && s.endsWith('0')) {
      s = s.substring(0, s.length - 1);
    }
    if (s.endsWith('.')) s = s.substring(0, s.length - 1);
    return s;
  }

  void setRadix(String base) {
    if (base == 'BIN') programmerRadix = 2;
    if (base == 'OCT') programmerRadix = 8;
    if (base == 'DEC') programmerRadix = 10;
    if (base == 'HEX') programmerRadix = 16;
  }

  String convertBase(String exp, String newBase, String oldBase) {
    int oldRadix = 10;

    if (oldBase == 'BIN') oldRadix = 2;
    if (oldBase == 'OCT') oldRadix = 8;
    if (oldBase == 'DEC') oldRadix = 10;
    if (oldBase == 'HEX') oldRadix = 16;

    int dec = int.parse(exp, radix: oldRadix);

    if (newBase == 'BIN') return dec.toRadixString(2).toUpperCase();
    if (newBase == 'OCT') return dec.toRadixString(8).toUpperCase();
    if (newBase == 'HEX') return dec.toRadixString(16).toUpperCase();

    return dec.toString();
  }

  CalculatorOutput calculateProgrammer(String exp, String base) {
    try {
      setRadix(base);
      int dec = int.parse(exp, radix: programmerRadix);

      if (base == 'BIN') return CalculatorOutput(dec.toRadixString(2), '');
      if (base == 'OCT') return CalculatorOutput(dec.toRadixString(8), '');
      if (base == 'HEX') return CalculatorOutput(dec.toRadixString(16).toUpperCase(), '');

      return CalculatorOutput(dec.toString(), '');
    } catch (_) {
      return CalculatorOutput('', 'Error');
    }
  }
}
