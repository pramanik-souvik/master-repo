//
//  Calculator.swift
//  Command-Line Calculator
//
//  Created by Souvik Pramanik on 2025-10-21.
//

import Foundation

// MARK: - Calculator Error Enum
enum CalculatorError: Error, CustomStringConvertible {
    case invalidInput
    case divisionByZero
    case unknown

    var description: String {
        switch self {
        case .invalidInput: return "Error: Invalid number entered."
        case .divisionByZero: return "Error: Division by zero is not allowed."
        case .unknown: return "Error: Unknown operation."
        }
    }
}

// MARK: - Calculator Struct
struct Calculator {

    // Core mathematical operations
    func add(_ a: Double, _ b: Double) -> Double { a + b }
    func subtract(_ a: Double, _ b: Double) -> Double { a - b }
    func multiply(_ a: Double, _ b: Double) -> Double { a * b }
    func divide(_ a: Double, _ b: Double) throws -> Double {
        if b == 0 { throw CalculatorError.divisionByZero }
        return a / b
    }

    // Advanced operations
    func power(_ base: Double, _ exponent: Double) -> Double {
        pow(base, exponent)
    }

    func squareRoot(_ num: Double) throws -> Double {
        if num < 0 { throw CalculatorError.invalidInput }
        return sqrt(num)
    }

    func percentage(of num: Double, percent: Double) -> Double {
        (num * percent) / 100
    }
}

// MARK: - Utility Functions
func readNumber(prompt: String) throws -> Double {
    print(prompt, terminator: " ")
    guard let input = readLine(), let num = Double(input) else {
        throw CalculatorError.invalidInput
    }
    return num
}

func showMenu() {
    print("""
    ==============================
           Swift CLI Calculator
    ==============================
    1. Addition
    2. Subtraction
    3. Multiplication
    4. Division
    5. Power
    6. Square Root
    7. Percentage
    8. Exit
    ==============================
    """)
}

// MARK: - Main Execution Loop
let calculator = Calculator()

while true {
    showMenu()
    print("Enter your choice (1–8): ", terminator: "")
    guard let choiceInput = readLine(), let choice = Int(choiceInput) else {
        print(CalculatorError.invalidInput.description)
        continue
    }

    do {
        switch choice {
        case 1:
            let a = try readNumber(prompt: "Enter first number:")
            let b = try readNumber(prompt: "Enter second number:")
            print("Result: \(calculator.add(a, b))")

        case 2:
            let a = try readNumber(prompt: "Enter first number:")
            let b = try readNumber(prompt: "Enter second number:")
            print("Result: \(calculator.subtract(a, b))")

        case 3:
            let a = try readNumber(prompt: "Enter first number:")
            let b = try readNumber(prompt: "Enter second number:")
            print("Result: \(calculator.multiply(a, b))")

        case 4:
            let a = try readNumber(prompt: "Enter first number:")
            let b = try readNumber(prompt: "Enter second number:")
            let result = try calculator.divide(a, b)
            print("Result: \(result)")

        case 5:
            let base = try readNumber(prompt: "Enter base number:")
            let exp = try readNumber(prompt: "Enter exponent:")
            print("Result: \(calculator.power(base, exp))")

        case 6:
            let num = try readNumber(prompt: "Enter number:")
            print("Result: \(try calculator.squareRoot(num))")

        case 7:
            let num = try readNumber(prompt: "Enter number:")
            let percent = try readNumber(prompt: "Enter percentage:")
            print("Result: \(calculator.percentage(of: num, percent: percent))")

        case 8:
            print("Exiting Calculator. Goodbye!")
            exit(0)

        default:
            print(CalculatorError.unknown.description)
        }
    } catch let error as CalculatorError {
        print(error.description)
    } catch {
        print("Unexpected error: \(error)")
    }

    print("\n--------------------------------\n")
}