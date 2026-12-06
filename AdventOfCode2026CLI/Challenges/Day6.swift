//
//  day6.swift
//  AdventOfCode2024CLI
//
//  Created by Simon Salomons on 06/12/2024.
//

import Foundation

func day6() {
    let input = content(file: "input6")

    let lines = input.lines()

    var connections: [Int: Set<Int>] = [:]

    func addConnection(between a: Int, and b: Int) {
        addConnection(from: a, to: b)
        addConnection(from: b, to: a)
    }
    func addConnection(from a: Int, to b: Int) {
        var c = connections[a] ?? []
        c.insert(b)
        connections[a] = c
    }

    for line in lines {
        let c = line.split(separator: "-")
        let id = Int(c[0])!
        for destination in c[1].split(separator: ",") {
            addConnection(between: id, and: Int(destination)!)
        }
    }

    let size = Int(sqrt(Double(connections.count)))
    var grid = Array(repeating: Array(repeating: -1, count: size), count: size)

    var toProcess: [Pos] = []
    var placed: Set<Int> = []

    let firstCornerId = connections.first(where: { $0.value.count == 2 })!.key

    let pos = Pos(x: 0, y: 0)
    grid.set(firstCornerId, at: pos)
    placed.insert(firstCornerId)
    toProcess.append(pos)

    var pos1 = Pos(x: 0, y: 0)
    var pos2 = Pos(x: 0, y: 0)
    var pos2026 = Pos(x: 0, y: 0)

    while !toProcess.isEmpty {
        var newToProcess: [Pos] = []
        var isFirst = true
        while !toProcess.isEmpty {

            let pos = toProcess.first!
            let id = grid.at(pos)!

            switch id {
            case 1: pos1 = pos
            case 2: pos2 = pos
            case 2026: pos2026 = pos
            default: break
            }

            var nextId: Int?
            if toProcess.count > 1  {
                let nextPos = toProcess[1]
                nextId = grid.at(nextPos)!
            }
            let rightPos = pos + Direction.down
            let downPos = pos + Direction.right

            var connectedIds = connections[id]!.filter({ !placed.contains($0) })

            if grid.contains(rightPos) && isFirst {
                let rightId: Int
                if let nextId {
                    rightId = connectedIds.first { id in
                        !connections[id]!.contains(nextId)
                    }!
                } else {
                    rightId = connectedIds.first!
                }

                connectedIds.remove(rightId)
                grid.set(rightId, at: rightPos)
                placed.insert(rightId)
                newToProcess.append(rightPos)
            }

            if grid.contains(downPos) {
                let downId = connectedIds.first!
                grid.set(downId, at: downPos)
                placed.insert(downId)
                newToProcess.append(downPos)
            }

            connections[firstCornerId] = nil
            toProcess.removeFirst()
            isFirst = false
        }
        toProcess = newToProcess
    }

    let center = Pos(x: (size - 1) / 2, y: (size - 1) / 2)
    print(grid.at(center)!) // 1594

    let offset = Pos(x: 47 - pos1.x, y: 30 - pos1.y)
    pos1 = pos1 + offset
    pos2 = pos2 + offset
    pos2026 = pos2026 + offset
    print(pos2) // Re-run until this prints 29,59 lol
    print(pos2026) // 31,47
}
