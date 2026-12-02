//
//  day2.swift
//  
//
//  Created by Simon Salomons on 04/12/2024.
//

import Foundation

private let colors = Array("roygbv")

func day2() {

    let input = content(file: "input2").trimmingCharacters(in: .whitespacesAndNewlines)

    var answer1 = 0
    var index = 0
    var counts = Array(repeating: 0, count: colors.count)

    for c in input {
        let (distance, nextIndex) = getDistanceAndNextIndex(from: index, to: c)
        answer1 += distance
        index = nextIndex
        counts[nextIndex] += 1
    }
    print(answer1) // 3529

    var answer2 = 0
    index = 0

    // rvbgyo is always the ideal order to maximize the distance
    for c in "rvbgyo" {
        let (addedDistance, nextIndex) = getDistanceAndNextIndex(from: index, to: c)

        let count = counts[nextIndex]
        guard count > 0 else { continue }

        answer2 += addedDistance
        answer2 += (count - 1) * 6
        index = nextIndex
    }
    print(answer2) // 5815

}

private func getDistanceAndNextIndex(from index: Int, to character: Character) -> (distance: Int, nextIndex: Int) {
    let nextIndex = colors.firstIndex(of: character)!
    if nextIndex > index {
        return (distance: nextIndex - index, nextIndex: nextIndex)
    } else {
        return (distance: 6 - (index - nextIndex), nextIndex: nextIndex)
    }
}
