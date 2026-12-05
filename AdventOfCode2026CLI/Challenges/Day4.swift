//
//  day4.swift
//  
//
//  Created by Simon Salomons on 04/12/2024.
//

import Foundation

func day4() {
    let input = content(file: "input4")

    let lines = input.lines().map({ String($0) })

    var answer1 = 0
    for line in lines {
        answer1 += minValidBarcodeLength(for: line)
    }
    print(answer1) // 8076

    let superBarcode = lines.joined()

    let answer2 = minValidBarcodeLength(for: superBarcode)
    print(answer2) // 1520
}

private func minValidBarcodeLength(for line: String) -> Int {
    var characters = Set(line)
    characters.remove("?")

    guard characters.count > 0 else { return 1 }

    lLoop: for l in 1...line.count {
        let chunks = line.chunks(ofSize: l)
        for i in 0..<l {
            var chars = Set(chunks.compactMap({ s -> Character? in
                guard i < s.count else { return nil }
                return Array(s)[i]
            }))
            chars.remove("?")
            if chars.count >= 2 {
                continue lLoop
            }
        }
        return l
    }

    fatalError("No pattern found. Impossible")
}
