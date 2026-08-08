import SwiftUI

var head: some BodyPart {
    Head {
        ZStack {
            Color.black
                .ignoresSafeArea()
            Circle()
                .frame(width: 800, height: 800)
                .foregroundStyle(.white)
            Circle()
                .frame(width: 200, height: 200)
                .foregroundStyle(.red)

            
            HStack(spacing: 10) {
                ForEach(0..<5) { _ in
                    Image(systemName: "star.fill")
                        .font(.system(size: 16))
                        .foregroundStyle(.white)
                }
            }
            .offset(y: -25)

            
            ZStack {
                Circle()
                    .frame(width: 60, height: 60)
                    .foregroundStyle(.white)
                
                Circle()
                    .frame(width: 60, height: 60)
                    .foregroundStyle(.red)
                    .offset(y: -18)
            }
            .offset(y: 45)
        }
    }
}

#Preview(traits: .fixedLayout(width: 200, height: 200)) {
    head
}
