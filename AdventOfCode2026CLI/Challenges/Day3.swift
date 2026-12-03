//
//  day3.swift
//  
//
//  Created by Simon Salomons on 04/12/2024.
//

import Foundation

func day3() {
    let input = content(file: "input3")
    let grid = input.grid()

    print(part1(from: grid)) // 340
    print(part2(from: grid)) // 1353
}

private func part1(from grid: [[Character]]) -> Int {
    var count = 0
    grid.loop { pos, element in
        guard element == "#" else { return }

        for x in (pos.x + 1)..<grid.count {
            guard grid.at(Pos(x: x, y: pos.y)) == "#" else { continue }

            let length = x - pos.x

            guard grid.at(Pos(x: x, y: pos.y + length)) == "#",
                  grid.at(Pos(x: pos.x, y: pos.y + length)) == "#" else {
                continue
            }

            count += 1
        }
    }
    return count
}

private func part2(from grid: [[Character]]) -> Int {
    var count = 0
    grid.loop { pos, element in
        guard element == "#" else { return }

        for x in (pos.x + 1)..<grid.count {
            for y in (pos.y)..<grid[x].count {
                guard grid.at(Pos(x: x, y: y)) == "#" else { continue }

                let xDiff = x - pos.x
                let yDiff = y - pos.y

                guard grid.at(Pos(x: x - yDiff, y: pos.y + xDiff + yDiff)) == "#",
                      grid.at(Pos(x: pos.x - yDiff, y: pos.y + xDiff)) == "#" else {
                    continue
                }

                count += 1
            }
        }
    }
    return count
}
