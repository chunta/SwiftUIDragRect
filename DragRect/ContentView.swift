//
//  ContentView.swift
//  DragRect
//
//  Created by rex on 11/13/25.
//

import SwiftUI

struct ContentView: View {
    @State private var offset: CGSize = .zero
    @State private var dragStart: CGSize = .zero
    private let innerSize: CGFloat = 80
    private let hPadding: CGFloat = 20
    private let vPadding: CGFloat = 20
    var body: some View {
        GeometryReader { geometry in
            let width = geometry.size.width - hPadding
            ZStack
            {
                Rectangle()
                    .stroke(style: StrokeStyle(lineWidth: 1))
                    .frame(width: width, height: width)
                    .position(x: geometry.size.width / 2, y: geometry.size.height / 2)
                
                // Create a small rect with a gesture that can move the rect itself
                // small draggable rect
                let centerX = geometry.size.width / 2
                let centerY = geometry.size.height / 2
                // Avoid negative maxOffset if the containing square is smaller than the inner rect
                let maxOffset = max(0, (width - innerSize) / 2)

                RoundedRectangle(cornerRadius: 8)
                    .fill(Color.accentColor)
                    .frame(width: innerSize, height: innerSize)
                    .position(x: centerX + offset.width, y: centerY + offset.height)
                    .gesture(
                        DragGesture()
                            .onChanged { value in
                                // Compute new offset based on the starting offset plus translation
                                var newWidth = dragStart.width + value.translation.width
                                var newHeight = dragStart.height + value.translation.height

                                // Clamp so the small rect stays inside the larger square
                                newWidth = min(maxOffset, max(-maxOffset, newWidth))
                                newHeight = min(maxOffset, max(-maxOffset, newHeight))

                                offset = CGSize(width: newWidth, height: newHeight)
                            }
                            .onEnded { _ in
                                // Save the final offset as the new drag start
                                dragStart = offset
                            }
                    )
                    .shadow(radius: 2)
                
            }
        }
    }
}

#Preview {
    ContentView()
}
