import SwiftUI

struct LiquidGlassPreferences: View {
    @AppStorage("glassTransparency") private var transparency = LiquidGlassDefaults.transparency
    @AppStorage("glassReadability") private var readability = LiquidGlassDefaults.readability
    @AppStorage("glassSearch") private var search = true
    @AppStorage("glassSettingsButton") private var settingsButton = true
    @AppStorage("glassHomeTabs") private var homeTabs = true

    var body: some View {
        Form {
            Section {
                percentSlider("玻璃透明度", value: $transparency, range: 0.2...1.0, id: "settings.glass.transparency")
                percentSlider("文字可读性", value: $readability, range: 0...1, id: "settings.glass.readability")
            } header: {
                Text("液态玻璃材质")
            } footer: {
                Text("透明度控制系统玻璃底色的着色浓度：100% 更通透，20% 更厚实。可读性会为玻璃上的内容增加轻微阴影。")
            }
            Section("应用位置") {
                Toggle("首页搜索框", isOn: $search).accessibilityIdentifier("settings.glass.search")
                Toggle("设置按钮", isOn: $settingsButton).accessibilityIdentifier("settings.glass.settingsButton")
                Toggle("首页分区标签", isOn: $homeTabs).accessibilityIdentifier("settings.glass.homeTabs")
            }
            Section {
                Button("恢复液态玻璃默认设置") {
                    transparency = LiquidGlassDefaults.transparency
                    readability = LiquidGlassDefaults.readability
                    search = true
                    settingsButton = true
                    homeTabs = true
                }.accessibilityIdentifier("settings.glass.reset")
            }
            Section {
                Text("iOS 原生 glassEffect 不开放 Android 版的渐进模糊、边缘色散和内容形变的数值接口；这里只提供 iOS 上能实际生效的调节项。")
                    .font(.caption).foregroundStyle(.secondary)
            }
        }
        .navigationTitle("液态玻璃自定义")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func percentSlider(_ title: String, value: Binding<Double>, range: ClosedRange<Double>, id: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(title)
                Spacer()
                Text("\(Int((value.wrappedValue * 100).rounded()))%").monospacedDigit().foregroundStyle(.secondary)
            }
            Slider(value: value, in: range, step: 0.05).accessibilityLabel(title).accessibilityIdentifier(id)
        }
    }
}
