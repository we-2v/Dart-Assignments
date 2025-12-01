import 'dart:io';

void main() {
  print("Enter weather condition (sunny, rainy, cloudy, windy, foggy): ");
  String input = stdin.readLineSync() ?? "";

  String weather = input.trim().toLowerCase();

  switch (weather) {
    case "sunny":
      print("The weather is Sunny");
      break;

    case "rainy":
      print("The weather is Rainy");
      break;

    case "cloudy":
      print("The weather is Cloudy");
      break;

    case "windy":
      print("The weather is Windy");
      break;

    case "foggy":
      print("The weather is Foggy");
      break;

    default:
      print("Unknown weather condition");
  }
}
