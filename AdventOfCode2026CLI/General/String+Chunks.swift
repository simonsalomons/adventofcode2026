//
//  String+Chunks.swift
//  AdventOfCode2026CLI
//
//  Created by Simon Salomons on 05/12/2026.
//

extension String {
    func chunks(ofSize size: Int) -> [Substring] {
        var s = self
        var chunks: [Substring] = []
        while !s.isEmpty {
            let chunk = s.prefix(size)
            chunks.append(chunk)
            s.removeFirst(chunk.count)
        }
        return chunks
    }
}
