import SwiftUI

struct ContentView: View {
  @State private var counter: Int? = nil
  @State private var value = 0

  var body: some View {
    VStack {
      Text("Value: \(value)")

      Button("Crash Me") {
        // ❌ 100% crash risk: 強制解包 nil
        value = counter! + 1
      }

      Button("Background Write") {
        // ❌ 在 background thread 更新 @State（SwiftUI 禁止）
        DispatchQueue.global().async {
          value += 1
        }
      }

      Button("Logic Bug") {
        // ❌ 明確邏輯錯誤：永遠都不可能成立
        if value > 10 && value < 0 {
          print("impossible")
        }
      }
    }
  }
}




#Preview {
  ContentView()
}
