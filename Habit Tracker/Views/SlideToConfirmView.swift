//
//  SlideToConfirmView.swift
//  Habit Tracker
//
//  Created by Joel Coakes on 11/29/26.
//

import SwiftUI

struct SlideToConfirmView: View {
    let label: String
    let onConfirm: () -> Void

    @State var knobOffset: CGFloat = 0
    @State var isConfirming = false

    let trackHeight: CGFloat = 56
    let knobPadding: CGFloat = 4

    // How far along the track (0 to 1) the knob must be when released to count.
    let confirmThreshold: CGFloat = 0.70

    var knobSize: CGFloat {
        trackHeight - knobPadding * 2
    }

    var body: some View {
        GeometryReader { geometry in
            let maxOffset = geometry.size.width - knobSize - knobPadding * 2
            let progress = maxOffset > 0 ? knobOffset / maxOffset : 0

            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color(red: 0.92, green: 0.92, blue: 0.95))

                // Green fill that follows the knob.
                Capsule()
                    .fill(Color.green.opacity(0.35 + 0.65 * progress))
                    .frame(width: knobOffset + knobSize + knobPadding * 2)

                Text(label)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundStyle(Color.gray)
                    .frame(maxWidth: .infinity)
                    .opacity(1 - progress * 1.5)

                Circle()
                    .fill(.white)
                    .frame(width: knobSize, height: knobSize)
                    .shadow(color: .black.opacity(0.25), radius: 3, x: 0, y: 2)
                    .overlay(
                        Image(systemName: progress >= confirmThreshold ? "checkmark" : "chevron.right.2")
                            .font(.system(size: 18, weight: .black))
                            .foregroundStyle(Color.green)
                    )
                    .scaleEffect(isConfirming ? 0.9 : 1)
                    .offset(x: knobOffset + knobPadding)
                    .gesture(
                        DragGesture()
                            .onChanged { value in
                                if isConfirming {
                                    return
                                }

                                // Keep the knob inside the track.
                                knobOffset = min(max(0, value.translation.width), maxOffset)
                            }
                            .onEnded { _ in
                                if isConfirming {
                                    return
                                }

                                if knobOffset >= maxOffset * confirmThreshold {
                                    confirm(maxOffset: maxOffset)
                                } else {
                                    snapKnobBack()
                                }
                            }
                    )
            }
        }
        .frame(height: trackHeight)
    }

    func snapKnobBack() {
        // Low damping gives the "bounce back" feel when released too early.
        withAnimation(.spring(response: 0.45, dampingFraction: 0.5)) {
            knobOffset = 0
        }
    }

    func confirm(maxOffset: CGFloat) {
        isConfirming = true

        withAnimation(.easeOut(duration: 0.15)) {
            knobOffset = maxOffset
        }

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.2) {
            onConfirm()
        }
    }
}

#Preview {
    SlideToConfirmView(label: "Slide to complete", onConfirm: {})
        .padding()
}
