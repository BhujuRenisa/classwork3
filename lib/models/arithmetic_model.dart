class ArithmeticModel {
  final double first; 
  final double second; 

  ArithmeticModel(this.first, this.second); 

  double? calculate(String operator) {
    switch (operator){
      case '+':
      return first +second;

      case '-':
      return first - second; 

      case '*':
      return first * second; 

      case '/':
      if (second == 0){
        return null; 
      }
      return first / second; 

      default: 
      return null; 

    }
  }
}