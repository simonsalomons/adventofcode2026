//
//  Day7.swift
//  AdventOfCode2024CLI
//
//  Created by Simon Salomons on 06/12/2024.
//

func day7() {
    var input = content(file: "input7")

//    input = """
//        A is at 10606,13707
//        B is +17,-161 from A
//        C is -91,+60 from D
//        E is at 10379,13888
//        G is +0,-0 from H
//        SHOVEL is between F and C
//        F is at 9960,13817
//        D is between E and B
//        """

    let lines = input.lines()

    enum Instruction {
        case at(Pos)
        case distance(Pos, from: String)
        case between(String, and: String)

        func knownsAbout(id: String) -> Bool {
            switch self {
            case .at:
                return false
            case let .distance(_, from):
                return from == id
            case let .between(a, b):
                return a == id || b == id
            }
        }
    }

    var instructions: [String: Instruction] = [:]

    for line in lines {
        if line.contains("is at") {
            let c = line.split(separator: " is at ")
            let id = String(c[0])
            let posC = c[1].split(separator: ",")
            let pos = Pos(x: Int(posC[0])!, y: Int(posC[1])!)
            instructions[id] = .at(pos)
        } else if line.contains("is between") {
            let c = line.split(separator: " is between ")
            let id = String(c[0])
            let idsC = c[1].split(separator: " and ")
            instructions[id] = .between(String(idsC[0]), and: String(idsC[1]))
        } else {
            let c = line.split(separator: " is ")
            let id = String(c[0])
            let vecC = c[1].split(separator: " from ")
            let posC = vecC[0].split(separator: ",").map({ $0.trimmingCharacters(in: .init(charactersIn: "+")) })
            let pos = Pos(x: Int(posC[0])!, y: Int(posC[1])!)
            let dest = String(vecC[1])
            instructions[id] = .distance(pos, from: dest)
        }
    }

//    for (key, value) in instructions {
//        print("\(key): \(value)")
//    }
//    print()

    func getPosBetween(a: Pos, and b: Pos) -> Pos {
        let vec = (b - a)
        return a + Pos(x: vec.x / 2, y: vec.y / 2)
    }

    func getPosition(for id: String, reversing: Bool = false) -> Pos {
        print("Finding", id)
        if !reversing, let instruction = instructions[id] {
            switch instruction {
            case let .at(pos):
                return pos
            case let .distance(vec, from):
                let fromPos = getPosition(for: from)
                return fromPos + vec
            case let .between(a, b):
                let aPos = getPosition(for: a)
                let bPos = getPosition(for: b)
                return getPosBetween(a: aPos, and: bPos)
            }
        } else if let (reverseId, reverseInstruction) = instructions.first(where: { $0.value.knownsAbout(id: id) && $0.key != id }) {
            switch reverseInstruction {
            case .at:
                fatalError("Not possible")
            case let .distance(vec, _):
                let pos = getPosition(for: reverseId, reversing: true)
                return pos + vec
            case let .between(a, b):
                if a == id {
                    let aPos = getPosition(for: reverseId, reversing: true)
                    let bPos = getPosition(for: b, reversing: true)
                    return getPosBetween(a: aPos, and: bPos)
                } else {
                    let aPos = getPosition(for: a, reversing: true)
                    let bPos = getPosition(for: reverseId, reversing: true)
                    return getPosBetween(a: aPos, and: bPos)
                }
            }
        } else {
            fatalError("Don't know where this ID is")
        }
    }

//    let answer1 = getPosition(for: "SHOVEL") // 14381,17240
//    print(answer1)

    let answer2 = getPosition(for: "X") // 14381,17240
    print(answer2)
}
