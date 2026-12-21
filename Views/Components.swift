import SwiftUI

struct MacroBar: View { let title: String; let value: Double; let goal: Double; let color: Color; var body: some View { VStack(alignment: .leading, spacing: 6) { HStack { Text(title).font(.subheadline.weight(.semibold)); Spacer(); Text("\(Int(value))g / \(Int(goal))g").font(.caption.monospacedDigit()).foregroundStyle(.secondary) }; GeometryReader { geo in ZStack(alignment: .leading) { Capsule().fill(color.opacity(0.15)); Capsule().fill(color).frame(width: min(geo.size.width, geo.size.width * value / max(goal, 1))).animation(.spring, value: value) } }.frame(height: 9) } }
struct MetricPill: View { let title: String; let value: String; let tint: Color; var body: some View { VStack(alignment: .leading, spacing: 3) { Text(title).font(.caption).foregroundStyle(.secondary); Text(value).font(.headline.bold()).foregroundStyle(tint) }.frame(maxWidth: .infinity, alignment: .leading) }
}
struct Card<Content: View>: View { @ViewBuilder var content: Content; var body: some View { content.padding(18).background(.thinMaterial, in: RoundedRectangle(cornerRadius: 20, style: .continuous)).overlay(RoundedRectangle(cornerRadius: 20).stroke(.white.opacity(0.08))) } }
