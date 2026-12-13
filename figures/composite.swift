// Draw popup windows' pictures over their owner window's picture, where each popup stands,
// and keep part of the result.
//
//   swift figures/composite.swift <window.png> <out.png> [crop x y w h] [<popup.png> <x> <y>]...
//
// A menu, a submenu, a list of suggestions or a context menu is a window of its own, so a
// picture of the owner window alone does not show it. Each popup's x and y are its position
// relative to the window, in the pictures' pixels: the popup's screen position minus the
// window's, as `drive.sh windows` lists them. Popups are drawn in the order given, so give a
// submenu after its menu. With no popup the script only crops. The crop is applied last, in
// the window's coordinates; give 0 0 0 0 to keep the whole window.
import CoreGraphics
import Foundation
import ImageIO
import UniformTypeIdentifiers

func fail(_ message: String, _ code: Int32) -> Never {
    FileHandle.standardError.write((message + "\n").data(using: .utf8)!)
    exit(code)
}

func load(_ path: String) -> CGImage {
    let url = URL(fileURLWithPath: path) as CFURL
    guard let source = CGImageSourceCreateWithURL(url, nil),
          let image = CGImageSourceCreateImageAtIndex(source, 0, nil) else {
        fail("Cannot read \(path)", 1)
    }
    return image
}

/// The popup without the margin its window keeps for a drop shadow, which the headless
/// platform draws opaque white: the smallest rectangle holding every pixel darker than
/// near-white, and that rectangle's origin.
func trimmed(_ image: CGImage) -> (CGImage, Int, Int) {
    let w = image.width, h = image.height
    var pixels = [UInt8](repeating: 0, count: w * h * 4)
    let space = CGColorSpace(name: CGColorSpace.sRGB)!
    let ctx = CGContext(data: &pixels, width: w, height: h, bitsPerComponent: 8, bytesPerRow: w * 4,
                        space: space, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
    ctx.draw(image, in: CGRect(x: 0, y: 0, width: w, height: h))
    var minX = w, minY = h, maxX = -1, maxY = -1
    for row in 0..<h {
        for col in 0..<w {
            let i = (row * w + col) * 4
            let luma = (Int(pixels[i]) * 299 + Int(pixels[i + 1]) * 587 + Int(pixels[i + 2]) * 114) / 1000
            if pixels[i + 3] > 0 && luma < 236 {
                minX = min(minX, col); maxX = max(maxX, col)
                minY = min(minY, row); maxY = max(maxY, row)
            }
        }
    }
    if maxX < 0 { return (image, 0, 0) }
    // The bitmap's rows run top to bottom, as the image's do.
    let crop = CGRect(x: minX, y: minY, width: maxX - minX + 1, height: maxY - minY + 1)
    return (image.cropping(to: crop)!, minX, minY)
}

var args = Array(CommandLine.arguments.dropFirst())
guard args.count >= 2 else {
    fail("usage: composite.swift <window.png> <out.png> [crop x y w h] [<popup.png> <x> <y>]...", 2)
}
let base = load(args.removeFirst())
let outPath = args.removeFirst()
var crop: CGRect? = nil
if args.first == "crop" {
    guard args.count >= 5 else { fail("crop needs x y w h", 2) }
    let r = args[1...4].map { Int($0)! }
    if r[2] > 0 && r[3] > 0 {
        crop = CGRect(x: r[0], y: r[1], width: r[2], height: r[3])
    }
    args.removeFirst(5)
}
guard args.count % 3 == 0 else { fail("each popup needs <popup.png> <x> <y>", 2) }

let width = base.width, height = base.height
let space = CGColorSpace(name: CGColorSpace.sRGB)!
guard let context = CGContext(data: nil, width: width, height: height, bitsPerComponent: 8,
                              bytesPerRow: 0, space: space,
                              bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue) else { exit(1) }
// CoreGraphics counts y from the bottom.
context.draw(base, in: CGRect(x: 0, y: 0, width: width, height: height))
for i in stride(from: 0, to: args.count, by: 3) {
    let (popup, dx, dy) = trimmed(load(args[i]))
    let x = Int(args[i + 1])! + dx, y = Int(args[i + 2])! + dy
    context.draw(popup, in: CGRect(x: x, y: height - y - popup.height, width: popup.width, height: popup.height))
}
var result = context.makeImage()!
if let crop {
    result = result.cropping(to: crop)!
}
let out = URL(fileURLWithPath: outPath) as CFURL
let destination = CGImageDestinationCreateWithURL(out, UTType.png.identifier as CFString, 1, nil)!
CGImageDestinationAddImage(destination, result, nil)
CGImageDestinationFinalize(destination)
print("wrote \(outPath) \(result.width)x\(result.height)")
