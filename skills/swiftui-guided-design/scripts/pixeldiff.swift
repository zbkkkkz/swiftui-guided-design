#!/usr/bin/env swift
// pixeldiff.swift: compare two screenshots pixel by pixel (macOS, no dependencies).
//
// Usage:
//   swift pixeldiff.swift baseline.png candidate.png [diff.png] [--tolerance N] [--ignore x,y,w,h ...]
//
// Exit codes: 0 identical (within tolerance), 1 different, 2 usage or load error.
// The optional diff image shows the candidate dimmed, with changed pixels in red.
// --tolerance N   per-channel difference (0-255) treated as equal. Default 0.
// --ignore RECT   pixel rectangle to skip, e.g. a running animation. Repeatable.

import CoreGraphics
import Foundation
import ImageIO
import UniformTypeIdentifiers

struct Rect { let x, y, w, h: Int
    func contains(_ px: Int, _ py: Int) -> Bool { px >= x && px < x + w && py >= y && py < y + h }
}

func fail(_ message: String) -> Never {
    FileHandle.standardError.write((message + "\n").data(using: .utf8)!)
    exit(2)
}

func loadRGBA(_ path: String) -> (pixels: [UInt8], width: Int, height: Int) {
    let url = URL(fileURLWithPath: path)
    guard let source = CGImageSourceCreateWithURL(url as CFURL, nil),
          let image = CGImageSourceCreateImageAtIndex(source, 0, nil) else { fail("Cannot read \(path)") }
    let width = image.width, height = image.height
    var pixels = [UInt8](repeating: 0, count: width * height * 4)
    let space = CGColorSpace(name: CGColorSpace.sRGB)!
    guard let context = CGContext(data: &pixels, width: width, height: height, bitsPerComponent: 8,
                                  bytesPerRow: width * 4, space: space,
                                  bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { fail("Cannot draw \(path)") }
    context.draw(image, in: CGRect(x: 0, y: 0, width: width, height: height))
    return (pixels, width, height)
}

var positional: [String] = []
var tolerance = 0
var ignored: [Rect] = []
var args = Array(CommandLine.arguments.dropFirst())
while !args.isEmpty {
    let arg = args.removeFirst()
    switch arg {
    case "--tolerance":
        guard let value = args.first.flatMap(Int.init) else { fail("--tolerance needs a number") }
        tolerance = value; args.removeFirst()
    case "--ignore":
        let parts = (args.first ?? "").split(separator: ",").compactMap { Int($0) }
        guard parts.count == 4 else { fail("--ignore needs x,y,w,h") }
        ignored.append(Rect(x: parts[0], y: parts[1], w: parts[2], h: parts[3])); args.removeFirst()
    default: positional.append(arg)
    }
}
guard positional.count >= 2 else {
    fail("usage: swift pixeldiff.swift baseline.png candidate.png [diff.png] [--tolerance N] [--ignore x,y,w,h]")
}

let a = loadRGBA(positional[0]), b = loadRGBA(positional[1])
guard a.width == b.width, a.height == b.height else {
    print("DIFFERENT size: \(a.width)x\(a.height) vs \(b.width)x\(b.height)"); exit(1)
}

var changed = 0
var minX = Int.max, minY = Int.max, maxX = -1, maxY = -1
var out = b.pixels
for y in 0..<a.height {
    for x in 0..<a.width {
        let i = (y * a.width + x) * 4
        if ignored.contains(where: { $0.contains(x, y) }) { continue }
        var differs = false
        for c in 0..<4 where abs(Int(a.pixels[i + c]) - Int(b.pixels[i + c])) > tolerance { differs = true; break }
        if differs {
            changed += 1
            minX = min(minX, x); minY = min(minY, y); maxX = max(maxX, x); maxY = max(maxY, y)
            out[i] = 255; out[i + 1] = 0; out[i + 2] = 0; out[i + 3] = 255
        } else {
            for c in 0..<3 { out[i + c] = UInt8(Int(out[i + c]) / 3 + 170) }
        }
    }
}

if positional.count >= 3 {
    let space = CGColorSpace(name: CGColorSpace.sRGB)!
    let context = CGContext(data: &out, width: a.width, height: a.height, bitsPerComponent: 8,
                            bytesPerRow: a.width * 4, space: space,
                            bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
    let url = URL(fileURLWithPath: positional[2])
    if let image = context.makeImage(),
       let dest = CGImageDestinationCreateWithURL(url as CFURL, UTType.png.identifier as CFString, 1, nil) {
        CGImageDestinationAddImage(dest, image, nil)
        CGImageDestinationFinalize(dest)
    }
}

let total = a.width * a.height
if changed == 0 {
    print("IDENTICAL \(a.width)x\(a.height) (tolerance \(tolerance), \(ignored.count) ignored region(s))")
    exit(0)
} else {
    let pct = String(format: "%.4f", Double(changed) / Double(total) * 100)
    print("DIFFERENT \(changed) px (\(pct)%) in box x=\(minX) y=\(minY) w=\(maxX - minX + 1) h=\(maxY - minY + 1)")
    exit(1)
}
