//
//  day5.swift
//  
//
//  Created by Simon Salomons on 05/12/2024.
//

import Foundation

enum MicroButton {
    case octal
    case append(Int)
    case change(from: String, to: String)
    case multiply(Int)
    case divide(Int)
    case backspace
}

func day5() {
    let input = content(file: "input5").trimmingCharacters(in: .whitespacesAndNewlines)

    let buttons = input.split(separator: " ").map { s -> MicroButton in
        var s = s
        s.removeFirst()
        s.removeLast()

        let raw = String(s)
        if raw == "oct" {
            return .octal
        } else if raw == "bksp" {
            return .backspace
        } else if raw.hasPrefix("*") {
            s.removeFirst()
            return .multiply(Int(String(s))!)
        } else if raw.hasPrefix("/") {
            s.removeFirst()
            return .divide(Int(String(s))!)
        } else if raw.contains("->") {
            let c = s.split(separator: "->")
            return .change(from: String(c[0]), to: String(c[1]))
        } else {
            return .append(Int(raw)!)
        }
    }

    var results: Set<Int> = []
    for b1 in buttons {
        for b2 in buttons {
            for b3 in buttons {
                var n = 0
                n = press(b1, on: n)
                n = press(b2, on: n)
                n = press(b3, on: n)
                results.insert(n)
            }
        }
    }
    let answer1 = results.reduce(into: 0, +=)
    print(answer1) // 14845

    var newResults: Set<Int> = []

    while !results.isEmpty {
        let i = results.first!
        results.remove(i)
        if !newResults.contains(i) && String(i).count <= 4 {
            newResults.insert(i)

            for b in buttons {
                let new = press(b, on: i)
                results.insert(new)
            }
        }
    }
    let answer2 = newResults.reduce(into: 0, +=)
    print(answer2) // 42224328
}

private func press(_ button: MicroButton, on value: Int) -> Int {
    switch button {
    case .octal:
        return Int(String(value, radix: 8))!
    case let .append(v):
        if value == 0 {
            return v
        } else {
            return Int(String(value) + String(v))!
        }
    case let .change(from, to):
        return Int(String(value).replacingOccurrences(of: from, with: to))!
    case let .multiply(v):
        return value * v
    case let .divide(v):
        return Int(floor(Double(value) / Double(v)))
    case .backspace:
        var s = String(value)
        s.removeLast()
        if s.isEmpty {
            return 0
        } else {
            return Int(s)!
        }
    }
}
