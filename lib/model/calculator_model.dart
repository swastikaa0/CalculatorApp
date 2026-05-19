class CalculatorModel {
  String display = '';
 
  double? _firstNumber;
  String? _operator;
 
  void buttonClick(String value) {
    
    if (value == 'C') {
      display = '';
      _firstNumber = null;
      _operator = null;
    }
    
    else if (value == '<-') {
      if (display.isNotEmpty) {
        display = display.substring(0, display.length - 1);
      }
    }
    
    else if ('+-*/%'.contains(value)) {
      if (display.isNotEmpty && _operator == null) {
        _firstNumber = double.tryParse(display);
        _operator = value;
        display += value; // Show operator in display (e.g. 5+)
      }
    }
   
    else if (value == '=') {
      if (_firstNumber != null && _operator != null) {
        List<String> parts = display.split(_operator!);
 
        if (parts.length == 2 && parts[1].isNotEmpty) {
          double secondNumber = double.tryParse(parts[1]) ?? 0;
          double result = 0;
 
          if (_operator == '+') {
            result = _firstNumber! + secondNumber;
          } else if (_operator == '-') {
            result = _firstNumber! - secondNumber;
          } else if (_operator == '*') {
            result = _firstNumber! * secondNumber;
          } else if (_operator == '/') {
            result = _firstNumber! / secondNumber;
          } else if (_operator == '%') {
            result = _firstNumber! % secondNumber;
          }
 
          
          if (result == result.toInt()) {
            display = result.toInt().toString();
          } else {
            display = result.toString();
          }
 
          _firstNumber = null;
          _operator = null;
        }
      }
    }
    
    else {
      display += value;
    }
  }
}
 