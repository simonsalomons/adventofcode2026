//
//  day1.swift
//  
//
//  Created by Simon Salomons on 04/12/2024.
//

import Foundation

func day1() {

    let input = content(file: "input1")

    let ids = input.lines({ Int($0)! })

    let sortedIdsByCount = Dictionary(grouping: ids, by: \.self)
        .map({ (key: $0.key, value: $0.value.count) })
        .sorted(by: { $0.value > $1.value })

    let answer1 = sortedIdsByCount
        .prefix(3)
        .reduce(into: 1, { $0 *= $1.key })

    print(answer1)

    let answer2 = sortedIdsByCount
        .suffix(3)
        .reduce(into: 1, { $0 *= $1.key })

    print(answer2)
}
