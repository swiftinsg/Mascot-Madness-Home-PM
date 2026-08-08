import SwiftUI

struct legOne: Shape {
    func path(in rect: CGRect) -> Path {
        let r = rect.insetBy(dx: 9, dy: 0)

        func p(_ fx: CGFloat, _ fy: CGFloat) -> CGPoint {
            CGPoint(x: r.minX + r.width * fx, y: r.minY + r.height * fy)
        }

        var path = Path()
        path.move(to: p(0.5, 0.02))
        path.addCurve(
            to: p(0.14, 0.34),
            control1: p(0.5, 0.14),
            control2: p(0.14, 0.18)
        )
        path.addCurve(
            to: p(0.82, 0.64),
            control1: p(0.14, 0.50),
            control2: p(0.82, 0.48)
        )
        path.addCurve(
            to: p(0.30, 0.88),
            control1: p(0.82, 0.78),
            control2: p(0.30, 0.74)
        )
        return path
    }
}

/// Side view of a lush-green double decker, front facing right.
struct SingaporeBus: View {
    var width: CGFloat
    var height: CGFloat

    private let lushGreen = Color(red: 0.59, green: 0.76, blue: 0.12)
    private let glass = Color(red: 0.36, green: 0.47, blue: 0.53)

    var body: some View {
        ZStack {
            // Body shell.
            RoundedRectangle(cornerRadius: width * 0.06)
                .foregroundStyle(lushGreen)
                .frame(width: width, height: height * 0.82)
                .position(x: width * 0.5, y: height * 0.41)

            // Destination sign above the front windows.
            RoundedRectangle(cornerRadius: width * 0.01)
                .foregroundStyle(.black)
                .frame(width: width * 0.26, height: height * 0.06)
                .position(x: width * 0.80, y: height * 0.06)

            // Upper deck windows.
            ForEach(0..<5, id: \.self) { i in
                RoundedRectangle(cornerRadius: width * 0.015)
                    .foregroundStyle(glass)
                    .frame(width: width * 0.15, height: height * 0.20)
                    .position(x: width * (0.15 + Double(i) * 0.175), y: height * 0.22)
            }

            // Stripe between the decks.
            Rectangle()
                .foregroundStyle(.white)
                .frame(width: width, height: height * 0.025)
                .position(x: width * 0.5, y: height * 0.40)

            // Lower deck windows.
            ForEach(0..<3, id: \.self) { i in
                RoundedRectangle(cornerRadius: width * 0.015)
                    .foregroundStyle(glass)
                    .frame(width: width * 0.17, height: height * 0.20)
                    .position(x: width * (0.13 + Double(i) * 0.20), y: height * 0.58)
            }

            // Folding door, two panels.
            ForEach(0..<2, id: \.self) { i in
                RoundedRectangle(cornerRadius: width * 0.01)
                    .foregroundStyle(glass)
                    .frame(width: width * 0.065, height: height * 0.34)
                    .position(x: width * (0.72 + Double(i) * 0.075), y: height * 0.60)
            }

            // Headlight.
            Circle()
                .foregroundStyle(.yellow)
                .frame(width: height * 0.08, height: height * 0.08)
                .position(x: width * 0.955, y: height * 0.72)

            // Wheels: tyre plus hub.
            ForEach(0..<2, id: \.self) { i in
                let x = width * (i == 0 ? 0.24 : 0.78)
                ZStack {
                    Circle()
                        .foregroundStyle(.black)
                        .frame(width: height * 0.28, height: height * 0.28)
                    Circle()
                        .foregroundStyle(.gray)
                        .frame(width: height * 0.13, height: height * 0.13)
                }
                .position(x: x, y: height * 0.82)
            }
        }
        .frame(width: width, height: height)
    }
}

var legs: some BodyPart {
    Legs {
        ZStack {
            legOne()
                .stroke(style: StrokeStyle(lineWidth: 16, lineCap: .round))
                .foregroundStyle(.yellow)
                .frame(width: 90, height: 196)
                .offset(x: -38)
            Rectangle()
                .foregroundStyle(.green)
                .frame(width: 20, height: 100)
                .offset(x: 20, y: -50)
            Rectangle()
                .foregroundStyle(.blue)
                .frame(width: 200, height: 30)
                .offset(x: 100, y: -20)
                .rotationEffect(.degrees(20))
            Rectangle()
                .foregroundStyle(.orange)
                .frame(width: 100, height:50)
                .offset(x: -100, y: -100)
                .rotationEffect(.degrees(150))
            Circle()
                .foregroundStyle(.indigo)
                .frame(width: 100, height: 100)
                .offset(x: -150, y: 200)
            Rectangle()
                .foregroundStyle(.brown)
                .frame(width: 300, height: 100)
                .rotationEffect(.degrees(-30))
                .offset(x: 150, y: 150)
            SingaporeBus(width: 330, height: 220)
                .offset(x: 0, y: 100)
        }
        .frame(width: 200, height: 200)
    }
}

#Preview(traits: .fixedLayout(width: 200, height: 200)) {
    legs
}
