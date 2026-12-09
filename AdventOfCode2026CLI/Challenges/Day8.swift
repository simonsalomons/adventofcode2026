//
//  Day8.swift
//  AdventOfCode2024CLI
//
//  Created by Simon Salomons on 08/12/2024.
//

import Foundation

func day8() {
    var input = content(file: "input8")

    input = """
        Seed: abcde
        Password start: 60
        Password length: 8
        """

    let lines = input.lines()
    let seed = lines[0].split(separator: " ").last!
    var passwordStart = Int(lines[1].split(separator: " ").last!)!
    let passwordLength = Int(lines[2].split(separator: " ").last!)!

    passwordStart += 100000000000000

    var password = Array(seed)
//    print(seed)

    var i = 1
    while password.count < passwordStart + passwordLength {
        for x in (0..<i).reversed() {
            password.append(password[x])
        }
        i += 1
        print(i)
        password.removeFirst()
        print(password.map({ String($0) }).joined())
        print()
    }
    var answer1 = ""
    for i in passwordStart..<(passwordStart+passwordLength) {
        answer1 += String(password[i])
    }
    print(answer1) // dceacbed
}
