//
//  Day9.swift
//  AdventOfCode2024CLI
//
//  Created by Simon Salomons on 09/12/2024.
//

import Foundation

func day9() {
    var input = content(file: "input9")

    input = """
        ...#..
        ......
        F...F.
        L..7..
        ......
        ...#..
        """

    var grid = input.grid()

    func hasBottomConnection(_ character: Character) -> Bool {
        switch character {
        case "|", "F", "7":
            return true
        default:
            return false
        }
    }

    func hasTopConnection(_ character: Character) -> Bool {
        switch character {
        case "|", "J", "L":
            return true
        default:
            return false
        }
    }

    func hasLeftConnection(_ character: Character) -> Bool {
        switch character {
        case "-", "J", "7":
            return true
        default:
            return false
        }
    }

    func hasRightConnection(_ character: Character) -> Bool {
        switch character {
        case "-", "F", "L":
            return true
        default:
            return false
        }
    }

    func isTopImpossible(_ character: Character?) -> Bool {
        switch character {
        case nil, "#", "7", "F", "-":
            return true
        default:
            return false
        }
    }

    func isBottomImpossible(_ character: Character?) -> Bool {
        switch character {
        case nil, "#", "L", "J", "-":
            return true
        default:
            return false
        }
    }

    func isLeftImpossible(_ character: Character?) -> Bool {
        switch character {
        case nil, "#", "L", "F", "|":
            return true
        default:
            return false
        }
    }

    func isRightImpossible(_ character: Character?) -> Bool {
        switch character {
        case nil, "#", "7", "J", "|":
            return true
        default:
            return false
        }
    }

    func basePrintTime(for character: Character) -> Int {
        switch character {
        case "|": 2
        case "-": 3
        case "F": 5
        case "7": 7
        case "L": 11
        case "J": 13
        default: 0
        }
    }

    var madeNewConnection = false
    repeat {
        madeNewConnection = false
        grid.loop { pos, element in
            guard element == "." else { return }

            let top = grid.at(pos + Direction.up)
            let right = grid.at(pos + Direction.right)
            let bottom = grid.at(pos + Direction.down)
            let left = grid.at(pos + Direction.left)

            var newConnection: Character?

            if let top, hasBottomConnection(top),
               let bottom, hasTopConnection(bottom) {
                newConnection = "|"
            } else if let top, hasBottomConnection(top),
                      let left, hasRightConnection(left) {
                newConnection = "J"
            } else if let top, hasBottomConnection(top),
                      let right, hasLeftConnection(right) {
                newConnection = "L"
            } else if let bottom, hasTopConnection(bottom),
                      let left, hasRightConnection(left) {
                newConnection = "7"
            } else if let bottom, hasTopConnection(bottom),
                      let right, hasLeftConnection(right) {
                newConnection = "F"
            } else if let left, hasRightConnection(left),
                      let right, hasLeftConnection(right) {
                newConnection = "-"
            } else if isBottomImpossible(top), isRightImpossible(left) {
                newConnection = "F"
            } else if isBottomImpossible(top), isLeftImpossible(right) {
                newConnection = "7"
            } else if isTopImpossible(bottom), isRightImpossible(left) {
                newConnection = "L"
            } else if isTopImpossible(bottom), isLeftImpossible(right) {
                newConnection = "J"
            } else if isTopImpossible(bottom), isBottomImpossible(top) {
                newConnection = "-"
            } else if isLeftImpossible(right), isRightImpossible(left) {
                newConnection = "|"
            }

            if let newConnection {
                grid.set(newConnection, at: pos)
                madeNewConnection = true
            }
        }
    } while madeNewConnection == true

    grid.print()

    func getPrintTime() -> Int {
        var sum = 0
        grid.loop { pos, element in
            sum += basePrintTime(for: element) * (pos.y + (1 + pos.x * 1000))
        }
        return sum
    }

    let answer1 = getPrintTime()

    print()
    print(answer1) // 8055225925
}
