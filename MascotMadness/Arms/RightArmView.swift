import SwiftUI

var rightArm: some BodyPart {
    RightArm {
        RightUpperArmSegment {
            ZStack {
             
            }
        }
    } foreArm: {
        RightLowerArmSegment {
            ZStack {
                Image("rightarm")
            }
        }
    }
}

#Preview(traits: .fixedLayout(width: 200, height: 200)) {
    rightArm
}
