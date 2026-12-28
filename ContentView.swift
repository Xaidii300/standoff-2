import SwiftUI

struct ContentView: View {
    @State private var menuOpen = true
    @State private var esp = false
    @State private var aimAssist = false
    @State private var recoilOption = false
    @State private var showFOV = false
    @State private var fov: Double = 90

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.05, green: 0.07, blue: 0.11),
                         Color(red: 0.10, green: 0.13, blue: 0.20)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 18) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("STANDOFF 2")
                            .font(.system(size: 12, weight: .bold, design: .rounded))
                            .tracking(2)
                            .foregroundStyle(.cyan)
                        Text("CONTROL PANEL")
                            .font(.system(size: 24, weight: .heavy, design: .rounded))
                    }
                    Spacer()
                    Circle()
                        .fill(Color.green)
                        .frame(width: 8, height: 8)
                    Text("UI DEMO")
                        .font(.caption2.bold())
                        .foregroundStyle(.green)
                }

                Button {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.82)) {
                        menuOpen.toggle()
                    }
                } label: {
                    HStack {
                        Image(systemName: menuOpen ? "eye.slash.fill" : "eye.fill")
                        Text(menuOpen ? "CLOSE MENU" : "OPEN MENU")
                        Spacer()
                        Image(systemName: "chevron.right")
                    }
                    .font(.subheadline.bold())
                    .foregroundStyle(.white)
                    .padding()
                    .background(Color.cyan.opacity(0.18), in: RoundedRectangle(cornerRadius: 14))
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.cyan.opacity(0.45)))
                }
                .buttonStyle(.plain)

                if menuOpen {
                    VStack(spacing: 12) {
                        settingRow("ESP / WH", subtitle: "Interface preview only", icon: "viewfinder", value: $esp)
                        settingRow("AIM ASSIST", subtitle: "No game connection", icon: "scope", value: $aimAssist)
                        settingRow("RECOIL OPTION", subtitle: "Visual toggle only", icon: "arrow.down.to.line", value: $recoilOption)
                        settingRow("FOV", subtitle: "Adjust demo value", icon: "circle.dashed", value: $showFOV)

                        if showFOV {
                            VStack(alignment: .leading, spacing: 8) {
                                HStack {
                                    Text("FOV VALUE")
                                    Spacer()
                                    Text("\(Int(fov))°")
                                        .foregroundStyle(.cyan)
                                        .monospacedDigit()
                                }
                                .font(.caption.bold())
                                Slider(value: $fov, in: 40...140, step: 1)
                                    .tint(.cyan)
                            }
                            .padding(14)
                            .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 12))
                        }
                    }
                    .transition(.opacity.combined(with: .move(edge: .top)))
                }

                Text("This is a standalone interface demo. iOS does not let an ordinary app draw a floating panel over Standoff 2 or control its gameplay.")
                    .font(.footnote)
                    .foregroundStyle(.white.opacity(0.62))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, 4)

                Spacer(minLength: 0)
            }
            .padding(20)
        }
    }

    private func settingRow(
        _ title: String,
        subtitle: String,
        icon: String,
        value: Binding<Bool>
    ) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 17, weight: .semibold))
                .foregroundStyle(.cyan)
                .frame(width: 34, height: 34)
                .background(Color.cyan.opacity(0.12), in: RoundedRectangle(cornerRadius: 10))

            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.subheadline.bold())
                    .foregroundStyle(.white)
                Text(subtitle)
                    .font(.caption2)
                    .foregroundStyle(.white.opacity(0.5))
            }
            Spacer()
            Toggle(title, isOn: value)
                .labelsHidden()
                .tint(.cyan)
        }
        .padding(14)
        .background(Color.white.opacity(0.06), in: RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    ContentView()
}
