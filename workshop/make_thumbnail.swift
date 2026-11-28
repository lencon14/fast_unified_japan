// Draws an original 512x512 Steam Workshop thumbnail for "Fast Unified Japan & Sengoku Jidai".
// Concept: a map of the Japanese archipelago cut by one bright stroke. West of the stroke the
// land is still a patchwork of warring domains (Sengoku Jidai); east of it the realm is a single
// gold territory (unification). Everything is drawn by code; no external assets.
// Usage: swift make_thumbnail.swift out.png
import AppKit

let S: CGFloat = 512
guard CommandLine.arguments.count > 1 else { print("usage: swift make_thumbnail.swift out.png"); exit(1) }

// MARK: - Helpers

func rgb(_ r: Int, _ g: Int, _ b: Int, _ a: CGFloat = 1) -> NSColor {
    NSColor(deviceRed: CGFloat(r)/255, green: CGFloat(g)/255, blue: CGFloat(b)/255, alpha: a)
}
func font(_ name: String, _ size: CGFloat) -> NSFont {
    guard let f = NSFont(name: name, size: size) else { fatalError("missing font \(name)") }
    return f
}
// Deterministic pseudo-random generator so every run produces the same image.
struct LCG { var s: UInt64; mutating func next() -> CGFloat { s = s &* 6364136223846793005 &+ 1442695040888963407; return CGFloat((s >> 33) & 0xFFFFFF) / CGFloat(0xFFFFFF) } }
var rng = LCG(s: 20261128)

let ink = rgb(14, 17, 30), ink2 = rgb(24, 30, 50)
let gold = rgb(226, 186, 98), goldHi = rgb(250, 222, 150), goldLo = rgb(160, 112, 44)
let cream = rgb(248, 238, 214), vermilion = rgb(190, 52, 38)

// MARK: - Map geometry (lon, lat), projected to canvas points

let k: CGFloat = 29.5          // points per degree of latitude
let kx = k * cos(36 * .pi / 180)
let lon0: CGFloat = 135.9, lat0: CGFloat = 36.0
let mapCenter = NSPoint(x: 268, y: 328)
func P(_ lon: CGFloat, _ lat: CGFloat) -> NSPoint {
    NSPoint(x: mapCenter.x + (lon - lon0) * kx, y: mapCenter.y + (lat - lat0) * k)
}
func poly(_ pts: [(CGFloat, CGFloat)]) -> NSBezierPath {
    // Smooth closed curve through the coastline points (Catmull-Rom converted to Bezier).
    let p = pts.map { P($0.0, $0.1) }, n = p.count
    let path = NSBezierPath(); path.move(to: p[0])
    for i in 0..<n {
        let p0 = p[(i - 1 + n) % n], p1 = p[i], p2 = p[(i + 1) % n], p3 = p[(i + 2) % n]
        let t: CGFloat = 0.18
        path.curve(to: p2, controlPoint1: NSPoint(x: p1.x + (p2.x - p0.x) * t, y: p1.y + (p2.y - p0.y) * t),
                   controlPoint2: NSPoint(x: p2.x - (p3.x - p1.x) * t, y: p2.y - (p3.y - p1.y) * t))
    }
    path.close(); return path
}

let honshu = poly([
    (130.9, 33.95), (131.4, 34.42), (132.1, 34.9), (132.6, 35.4), (133.1, 35.58), (134.2, 35.55), (134.8, 35.66),
    (135.25, 35.78), (135.6, 35.5), (136.05, 35.66), (136.1, 36.2), (136.6, 36.62), (136.75, 37.0), (136.9, 37.35),
    (137.35, 37.52), (137.0, 37.12), (136.95, 36.8), (137.25, 36.76), (137.85, 37.05), (138.25, 37.2), (139.05, 37.95),
    (139.45, 38.3), (139.85, 38.9), (140.05, 39.7), (139.72, 39.95), (140.0, 40.2), (139.9, 40.65), (140.35, 41.25),
    (140.75, 40.85), (140.9, 41.05), (140.9, 41.5), (141.45, 41.42), (141.4, 40.9), (141.5, 40.5), (141.95, 39.65),
    (141.9, 39.25), (141.6, 38.9), (141.5, 38.3), (140.95, 38.25), (140.95, 37.8), (140.95, 37.0), (140.65, 36.6),
    (140.85, 35.75), (140.35, 35.15), (139.85, 34.9), (139.8, 35.3), (140.1, 35.6), (139.8, 35.68), (139.65, 35.45),
    (139.65, 35.15), (139.15, 35.27), (139.1, 34.95), (138.85, 34.6), (138.85, 35.1), (138.5, 35.0), (138.2, 34.6),
    (137.75, 34.66), (137.0, 34.6), (137.0, 34.8), (136.85, 35.05), (136.65, 34.95), (136.5, 34.7), (136.85, 34.5),
    (136.8, 34.28), (136.2, 34.05), (136.0, 33.7), (135.75, 33.45), (135.35, 33.75), (135.1, 34.2), (135.45, 34.6),
    (135.4, 34.7), (135.15, 34.65), (134.65, 34.75), (133.9, 34.55), (133.35, 34.45), (133.1, 34.35), (132.45, 34.35),
    (132.2, 34.15), (131.8, 34.0), (131.25, 33.95)])
let kyushu = poly([
    (130.95, 33.9), (130.4, 33.62), (129.95, 33.47), (129.6, 33.35), (129.7, 33.12), (129.75, 32.75), (129.8, 32.55),
    (130.2, 32.72), (130.35, 32.65), (130.55, 32.5), (130.4, 32.2), (130.2, 31.95), (130.25, 31.7), (130.2, 31.3),
    (130.55, 31.15), (130.62, 31.5), (130.75, 31.2), (130.68, 31.0), (130.95, 31.1), (131.1, 31.45), (131.45, 31.9),
    (131.65, 32.45), (131.7, 32.6), (131.95, 32.95), (131.6, 33.25), (131.75, 33.5), (131.6, 33.65), (131.2, 33.6)])
let shikoku = poly([
    (132.7, 33.85), (132.4, 33.47), (132.05, 33.36), (132.45, 33.38), (132.55, 33.2), (132.7, 32.92), (133.0, 32.72),
    (133.2, 33.0), (133.55, 33.5), (133.9, 33.5), (134.18, 33.25), (134.65, 33.88), (134.6, 34.1), (134.6, 34.25),
    (134.05, 34.36), (133.8, 34.3), (133.3, 33.98), (133.0, 34.1)])
let sado = poly([(138.2, 38.3), (138.5, 38.3), (138.55, 38.05), (138.25, 37.85), (138.25, 38.05)])
let awaji = poly([(134.85, 34.6), (135.0, 34.5), (134.85, 34.25), (134.75, 34.35)])
let land = NSBezierPath()
for p in [honshu, kyushu, shikoku, sado, awaji] { land.append(p) }

// The cut: a straight line across the Kinai region, perpendicular to the archipelago's axis.
let cutA = P(134.4, 39.3), cutB = P(138.5, 32.9)
func westOfCut(_ x: CGFloat, _ y: CGFloat) -> Bool {
    (cutB.x - cutA.x) * (y - cutA.y) - (cutB.y - cutA.y) * (x - cutA.x) < 0
}

// MARK: - Canvas

let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: 512, pixelsHigh: 512, bitsPerSample: 8,
    samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
NSGraphicsContext.saveGraphicsState()
let gctx = NSGraphicsContext(bitmapImageRep: rep)!
gctx.imageInterpolation = .high
NSGraphicsContext.current = gctx
let full = NSRect(x: 0, y: 0, width: S, height: S)

// Sea: deep indigo with a soft lighter pool behind the islands.
NSGradient(colors: [rgb(8, 10, 20), ink2, rgb(30, 40, 66)])!.draw(in: full, angle: 90)
NSGradient(colors: [rgb(58, 74, 110, 0.55), rgb(58, 74, 110, 0)])!
    .draw(fromCenter: P(136, 36), radius: 0, toCenter: P(136, 36), radius: 260, options: [])

// Faint wave pattern (rows of nested arcs) over the sea.
NSGraphicsContext.saveGraphicsState()
rgb(170, 190, 230, 0.07).setStroke()
let wr: CGFloat = 22
var row = 0
for yy in stride(from: CGFloat(-10), through: S + 20, by: wr * 0.5) {
    let off: CGFloat = row % 2 == 0 ? 0 : wr
    for xx in stride(from: -wr + off, through: S + wr, by: wr * 2) {
        for r in [wr, wr * 0.68, wr * 0.36] {
            let a = NSBezierPath(); a.appendArc(withCenter: NSPoint(x: xx, y: yy), radius: r, startAngle: 0, endAngle: 180)
            a.lineWidth = 1; a.stroke()
        }
    }
    row += 1
}
NSGraphicsContext.restoreGraphicsState()

// MARK: - Domains: Voronoi cells computed per pixel at 2x, then drawn clipped to the coastline

var seeds: [NSPoint] = []
let lbox = land.bounds
for _ in 0..<4000 where seeds.count < 40 {
    let p = NSPoint(x: lbox.minX + rng.next() * lbox.width, y: lbox.minY + rng.next() * lbox.height)
    if land.contains(p) && !seeds.contains(where: { hypot($0.x - p.x, $0.y - p.y) < 19 }) { seeds.append(p) }
}
// Warring-domain colours; gold is deliberately absent so it stays exclusive to the unified side.
let clan: [(Int, Int, Int)] = [(178, 60, 46), (48, 86, 140), (88, 122, 64), (120, 62, 108),
                               (40, 118, 114), (128, 80, 50), (78, 74, 128)]
let W = 1024
let cellRep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: W, pixelsHigh: W, bitsPerSample: 8,
    samplesPerPixel: 4, hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: W * 4, bitsPerPixel: 32)!
let buf = cellRep.bitmapData!
let sx = seeds.map { Double($0.x) }, sy = seeds.map { Double($0.y) }, ns = seeds.count
let lb = land.bounds.insetBy(dx: -2, dy: -2)
// Pass 1: nearest seed per pixel, border flags and cell adjacency.
var owner = [Int16](repeating: -1, count: W * W), isBorder = [Bool](repeating: false, count: W * W)
var adj = [Set<Int>](repeating: [], count: ns)
for py in 0..<W {
    let y = S - (CGFloat(py) + 0.5) / 2   // bitmap rows run top-down
    if y < lb.minY || y > lb.maxY { continue }
    let yd = Double(y)
    for px in 0..<W {
        let x = (CGFloat(px) + 0.5) / 2
        if x < lb.minX || x > lb.maxX { continue }
        let xd = Double(x)
        var q1 = Double.greatestFiniteMagnitude, q2 = q1, i1 = 0, i2 = 0
        for i in 0..<ns {
            let ddx = sx[i] - xd, ddy = sy[i] - yd, q = ddx * ddx + ddy * ddy
            if q < q1 { q2 = q1; i2 = i1; q1 = q; i1 = i } else if q < q2 { q2 = q; i2 = i }
        }
        owner[py * W + px] = Int16(i1)
        if (q2.squareRoot() - q1.squareRoot()) < 1.3 { isBorder[py * W + px] = true; adj[i1].insert(i2); adj[i2].insert(i1) }
    }
}
// Greedy colouring so neighbouring domains never share a colour.
var colorOf = [Int](repeating: 0, count: ns)
for i in 0..<ns {
    let used = Set(adj[i].filter { $0 < i }.map { colorOf[$0] })
    let start = (i * 3) % clan.count
    colorOf[i] = (0..<clan.count).map { (start + $0) % clan.count }.first { !used.contains($0) } ?? 0
}
// Pass 2: paint.
for py in 0..<W {
    for px in 0..<W {
        let i1 = Int(owner[py * W + px]); if i1 < 0 { continue }
        let x = (CGFloat(px) + 0.5) / 2, y = S - (CGFloat(py) + 0.5) / 2
        let border = isBorder[py * W + px]
        var c: (CGFloat, CGFloat, CGFloat)
        if westOfCut(x, y) {
            let cc = clan[colorOf[i1]]
            let shade = 1.02 + 0.14 * (y - 160) / 352         // slightly lighter to the north
            c = (CGFloat(cc.0) * shade, CGFloat(cc.1) * shade, CGFloat(cc.2) * shade)
            if border { c = (34, 26, 22) }
        } else {
            // Unified realm: a gold field with a diagonal sheen; old borders survive only as faint lines.
            let t = max(0, min(1, (x - 250) / 230 + (y - 300) / 400))
            c = (214 + 34 * t, 168 + 46 * t, 82 + 50 * t)
            if border { c = (c.0 * 0.86, c.1 * 0.84, c.2 * 0.8) }
        }
        let o = (py * W + px) * 4
        buf[o] = UInt8(max(0, min(255, c.0))); buf[o + 1] = UInt8(max(0, min(255, c.1)))
        buf[o + 2] = UInt8(max(0, min(255, c.2))); buf[o + 3] = 255
    }
}

// Drop shadow under the islands, then the cells clipped to the coast.
NSGraphicsContext.saveGraphicsState()
let sh = NSShadow(); sh.shadowColor = rgb(0, 0, 0, 0.75); sh.shadowBlurRadius = 14; sh.shadowOffset = NSSize(width: 3, height: -5)
sh.set(); ink.setFill(); land.fill()
NSGraphicsContext.restoreGraphicsState()
NSGraphicsContext.saveGraphicsState()
land.addClip()
cellRep.draw(in: full, from: .zero, operation: .sourceOver, fraction: 1, respectFlipped: false, hints: [.interpolation: NSNumber(value: NSImageInterpolation.high.rawValue)])
NSGraphicsContext.restoreGraphicsState()
// Coastline: dark on the warring side, bright gold on the unified side.
NSGraphicsContext.saveGraphicsState()
let westClip = NSBezierPath(); westClip.move(to: NSPoint(x: cutA.x - (cutB.x - cutA.x) * 3, y: cutA.y - (cutB.y - cutA.y) * 3))
westClip.line(to: NSPoint(x: cutB.x + (cutB.x - cutA.x) * 3, y: cutB.y + (cutB.y - cutA.y) * 3))
westClip.line(to: NSPoint(x: -2000, y: -2000)); westClip.line(to: NSPoint(x: -2000, y: 3000)); westClip.close()
westClip.addClip(); land.lineWidth = 1.6; rgb(20, 14, 12).setStroke(); land.stroke()
NSGraphicsContext.restoreGraphicsState()
NSGraphicsContext.saveGraphicsState()
let eastClip = NSBezierPath(rect: full); eastClip.append(westClip); eastClip.windingRule = .evenOdd; eastClip.addClip()
land.lineWidth = 1.6; goldHi.setStroke(); land.stroke()
NSGraphicsContext.restoreGraphicsState()

// MARK: - The stroke of unification: a tapered blade of light along the cut

func blade(_ a: NSPoint, _ b: NSPoint, _ w: CGFloat) -> NSBezierPath {
    let dx = b.x - a.x, dy = b.y - a.y, L = hypot(dx, dy), nx = -dy / L * w, ny = dx / L * w
    let m1 = NSPoint(x: a.x + dx * 0.42, y: a.y + dy * 0.42)
    let p = NSBezierPath(); p.move(to: a)
    p.curve(to: b, controlPoint1: NSPoint(x: m1.x + nx, y: m1.y + ny), controlPoint2: NSPoint(x: b.x - dx * 0.25 + nx * 0.5, y: b.y - dy * 0.25 + ny * 0.5))
    p.curve(to: a, controlPoint1: NSPoint(x: b.x - dx * 0.25 - nx * 0.3, y: b.y - dy * 0.25 - ny * 0.3), controlPoint2: NSPoint(x: m1.x - nx * 0.6, y: m1.y - ny * 0.6))
    p.close(); return p
}
let ext: CGFloat = 0.16
let bA = NSPoint(x: cutA.x - (cutB.x - cutA.x) * ext, y: cutA.y - (cutB.y - cutA.y) * ext)
let bB = NSPoint(x: cutB.x + (cutB.x - cutA.x) * ext, y: cutB.y + (cutB.y - cutA.y) * ext)
for (w, a, blur) in [(CGFloat(16), CGFloat(0.22), CGFloat(22)), (8, 0.45, 10)] {
    NSGraphicsContext.saveGraphicsState()
    let g = NSShadow(); g.shadowColor = rgb(255, 214, 130, a * 2); g.shadowBlurRadius = blur; g.shadowOffset = .zero; g.set()
    rgb(255, 226, 160, a).setFill(); blade(bA, bB, w).fill()
    NSGraphicsContext.restoreGraphicsState()
}
rgb(255, 250, 236).setFill(); blade(bA, bB, 3.2).fill()

// Small embers drifting off the cut into the warring side, all moving in one direction (no radial burst).
let dirX = (cutB.x - cutA.x), dirY = (cutB.y - cutA.y), dL = hypot(dirX, dirY)
for _ in 0..<26 {
    let t = 0.08 + rng.next() * 0.84, off = 6 + rng.next() * 40
    let x = cutA.x + dirX * t + (dirY / dL) * off, y = cutA.y + dirY * t - (dirX / dL) * off
    let r = 0.7 + rng.next() * 1.5
    rgb(255, 220, 140, 0.35 + 0.55 * (1 - off / 46)).setFill()
    NSBezierPath(ovalIn: NSRect(x: x - r, y: y - r, width: r * 2, height: r * 2)).fill()
}

// MARK: - Title plate

// Darken the lower part so the title sits on a calm field.
NSGradient(colors: [rgb(8, 9, 18, 0.97), rgb(8, 9, 18, 0.9), rgb(8, 9, 18, 0)], atLocations: [0, 0.55, 1], colorSpace: .deviceRGB)!
    .draw(in: NSRect(x: 0, y: 0, width: S, height: 225), angle: 90)

func drawText(_ s: String, _ f: String, _ size: CGFloat, centerX: CGFloat, baseline y: CGFloat, maxW: CGFloat,
              kern: CGFloat, fill: NSGradient?, color: NSColor, outline: NSColor? = nil) {
    var fs = size
    var attrs: [NSAttributedString.Key: Any] = [.font: font(f, fs), .kern: kern]
    var w = (s as NSString).size(withAttributes: attrs).width - kern
    if w > maxW { fs = size * maxW / w; attrs[.font] = font(f, fs); w = (s as NSString).size(withAttributes: attrs).width - kern }
    let x = centerX - w / 2
    let line = CTLineCreateWithAttributedString(NSAttributedString(string: s, attributes: attrs))
    let cg = NSGraphicsContext.current!.cgContext
    // Glyph outlines as a path so we can stroke, shadow and gradient-fill them.
    let path = CGMutablePath()
    for run in CTLineGetGlyphRuns(line) as! [CTRun] {
        let n = CTRunGetGlyphCount(run)
        var glyphs = [CGGlyph](repeating: 0, count: n), pos = [CGPoint](repeating: .zero, count: n)
        CTRunGetGlyphs(run, CFRange(location: 0, length: n), &glyphs)
        CTRunGetPositions(run, CFRange(location: 0, length: n), &pos)
        let ctf = (CTRunGetAttributes(run) as NSDictionary)[kCTFontAttributeName] as! CTFont
        for i in 0..<n {
            if let gp = CTFontCreatePathForGlyph(ctf, glyphs[i], nil) {
                path.addPath(gp, transform: CGAffineTransform(translationX: x + pos[i].x, y: y + pos[i].y))
            }
        }
    }
    cg.saveGState()
    cg.setShadow(offset: CGSize(width: 0, height: -3), blur: 7, color: rgb(0, 0, 0, 0.9).cgColor)
    cg.addPath(path); cg.setFillColor(rgb(0, 0, 0).cgColor); cg.fillPath()
    cg.restoreGState()
    if let o = outline {
        cg.saveGState(); cg.addPath(path); cg.setLineWidth(3); cg.setLineJoin(.round); cg.setStrokeColor(o.cgColor); cg.strokePath(); cg.restoreGState()
    }
    cg.saveGState(); cg.addPath(path); cg.clip()
    if let g = fill {
        let bb = path.boundingBox
        g.draw(in: NSRect(x: bb.minX, y: bb.minY, width: bb.width, height: bb.height), angle: 90)
    } else { cg.setFillColor(color.cgColor); cg.fill(path.boundingBox) }
    cg.restoreGState()
}

let goldText = NSGradient(colors: [goldLo, gold, goldHi, rgb(255, 240, 196)], atLocations: [0, 0.35, 0.7, 1], colorSpace: .deviceRGB)!
let titleFont = "Optima-ExtraBlack"
drawText("FAST UNIFIED", titleFont, 60, centerX: 256, baseline: 150, maxW: 450, kern: 2, fill: nil, color: cream)
drawText("JAPAN", titleFont, 100, centerX: 256, baseline: 72, maxW: 450, kern: 10, fill: goldText, color: gold, outline: rgb(60, 36, 12))

// Sengoku Jidai on a vermilion ribbon.
let ribbonY: CGFloat = 22, ribbonH: CGFloat = 40
let rib = NSBezierPath()
rib.move(to: NSPoint(x: 70, y: ribbonY)); rib.line(to: NSPoint(x: 442, y: ribbonY)); rib.line(to: NSPoint(x: 458, y: ribbonY + ribbonH / 2))
rib.line(to: NSPoint(x: 442, y: ribbonY + ribbonH)); rib.line(to: NSPoint(x: 70, y: ribbonY + ribbonH)); rib.line(to: NSPoint(x: 54, y: ribbonY + ribbonH / 2)); rib.close()
NSGradient(colors: [rgb(150, 34, 28), vermilion, rgb(150, 34, 28)])!.draw(in: rib, angle: 90)
rib.lineWidth = 1.5; gold.setStroke(); rib.stroke()
drawText("& SENGOKU JIDAI", titleFont, 30, centerX: 256, baseline: ribbonY + 10, maxW: 360, kern: 2.5, fill: nil, color: cream)

// Vertical calligraphy column "天下統一" (unification of the realm) with a small seal reading "戦国" (warring states).
let kanjiX: CGFloat = 56, kanjiTop: CGFloat = 440, kanjiStep: CGFloat = 40
for (i, ch) in ["天", "下", "統", "一"].enumerated() {
    drawText(ch, "ToppanBunkyuMidashiMinchoStdN-ExtraBold", 35, centerX: kanjiX, baseline: kanjiTop - CGFloat(i) * kanjiStep,
             maxW: 60, kern: 0, fill: goldText, color: gold)
}
let sealR = NSRect(x: kanjiX - 17, y: kanjiTop - 4 * kanjiStep - 26, width: 34, height: 34)
let seal = NSBezierPath(roundedRect: sealR, xRadius: 3, yRadius: 3)
vermilion.setFill(); seal.fill()
drawText("戦", "ToppanBunkyuMidashiMinchoStdN-ExtraBold", 14, centerX: sealR.midX, baseline: sealR.minY + 19, maxW: 30, kern: 0, fill: nil, color: cream)
drawText("国", "ToppanBunkyuMidashiMinchoStdN-ExtraBold", 14, centerX: sealR.midX, baseline: sealR.minY + 4, maxW: 30, kern: 0, fill: nil, color: cream)

// Thin gold frame.
for (inset, width) in [(CGFloat(6), CGFloat(3)), (13, 1)] {
    let fr = NSBezierPath(rect: full.insetBy(dx: inset, dy: inset)); fr.lineWidth = width; gold.withAlphaComponent(0.9).setStroke(); fr.stroke()
}

NSGraphicsContext.restoreGraphicsState()
try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: CommandLine.arguments[1]))
