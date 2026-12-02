//
//  day2.swift
//  
//
//  Created by Simon Salomons on 04/12/2024.
//

import Foundation

private let colors = "roygbv".map({ $0 })

func day2() {

    let input = content(file: "input2").trimmingCharacters(in: .whitespacesAndNewlines)

    let answer1 = getDistance(for: input)
    print(answer1) // 3529

    let grouped = Dictionary(grouping: input, by: \.self)
    let sortedInput = "rbvgyo".compactMap({ grouped[$0].map({ String($0) }) }).joined()

    let answer2 = getDistance(for: sortedInput)
    print(answer2) // 5815
}

private func getDistance(for input: String) -> Int {
    var distance = 0
    var index = 0
    for c in input {
        let nextIndex = colors.firstIndex(of: c)!
        if nextIndex > index {
            distance += nextIndex - index
        } else {
            distance += 6 - (index - nextIndex)
        }
        index = nextIndex
    }
    return distance
}
