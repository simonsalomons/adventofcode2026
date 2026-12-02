//
//  ContentFromFile.swift
//  AdventOfCode2024CLI
//
//  Created by Simon Salomons on 06/12/2024.
//

import Foundation

func content(file: String) -> String {
    guard let executableURL = Bundle.main.executableURL else {
        fatalError("Unable to locate the executable")
    }

    let bundleURL = executableURL
        .deletingLastPathComponent()
        .appendingPathComponent("Inputs.bundle")

    guard let inputsBundle = Bundle(url: bundleURL),
          let fileURL = inputsBundle.url(
              forResource: file,
              withExtension: "txt",
              subdirectory: "Resources"
          ) else {
        fatalError("Unable to find \(file).txt in Inputs.bundle")
    }

    do {
        return try String(contentsOf: fileURL, encoding: .utf8)
    } catch {
        fatalError("Unable to read \(fileURL.path): \(error)")
    }
}
