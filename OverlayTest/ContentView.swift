import SwiftUI
import AppKit

struct ContentView: View {
    @State private var chineseText = "你好"
    @State private var pinyinText = "nǐ hǎo"
    @State private var lastChangeCount = NSPasteboard.general.changeCount

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(chineseText)
                .font(.system(size: 30, weight: .bold))
                .lineLimit(2)

            Text(pinyinText)
                .font(.title2)
                .lineLimit(2)

            HStack(spacing: 6) {

                Text("Select Chinese, then press")

                Text("⌘C")

                    .font(.caption)

                    .fontWeight(.semibold)

                    .padding(.horizontal, 8)

                    .padding(.vertical, 5)

                    .background(.regularMaterial)

                    .clipShape(RoundedRectangle(cornerRadius: 8))
                
                Text(" to update")

            }

            .font(.body)

            .foregroundStyle(.secondary)
            
        }
        .frame(width: 300, alignment: .leading)
        .padding(20)
        .background(.ultraThinMaterial)

        .overlay(

            LinearGradient(

                colors: [

                    .blue.opacity(0.04),

                    .purple.opacity(0.02)

                ],

                startPoint: .topLeading,

                endPoint: .bottomTrailing

            )

            .clipShape(RoundedRectangle(cornerRadius: 24))

        )

        .clipShape(RoundedRectangle(cornerRadius: 24))

        .overlay(

            RoundedRectangle(cornerRadius: 24)

                .stroke(.white.opacity(0.08), lineWidth: 1)

        )
        .shadow(

            color: .black.opacity(0.05),

            radius: 6,

            x: 0,

            y: 2

        )
        .padding()
        .onAppear {
            startClipboardWatcher()
        }
    }

    // checks if anything is highlighted every 0.5 seconds
    func startClipboardWatcher() {
        Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { _ in checkClipboard()
        }
    }

    // checks if the user has highlighted anything new
    func checkClipboard() {
        let pasteboard = NSPasteboard.general

        guard pasteboard.changeCount != lastChangeCount else { return }

        lastChangeCount = pasteboard.changeCount

        guard let copiedText = pasteboard.string(forType: .string) else { return }

        handleCopiedText(copiedText)
    }

    
    func handleCopiedText(_ copiedText: String) {
        let trimmedText = copiedText.trimmingCharacters(in: .whitespacesAndNewlines)

        guard containsChinese(trimmedText) else { return }

        guard trimmedText.count <= 30 else { return }

        let converted = convertToPinyin(trimmedText)

        DispatchQueue.main.async {

            chineseText = trimmedText

            pinyinText = converted

        }
    }
    
    
    func containsChinese(_ text: String) -> Bool {
        text.unicodeScalars.contains { scalar in
            // unicode range of chinese characters
            scalar.value >= 0x4E00 && scalar.value <= 0x9FFF
        }
    }
    
    
    func convertToPinyin(_ text: String) -> String {
        let mutableString = NSMutableString(string: text) as CFMutableString
        
        /*
         
         CFStringTransform does transliteration between
         chinese characters and Pinyin
         
        */
        
        CFStringTransform(mutableString, nil, kCFStringTransformMandarinLatin, false)
    
        return mutableString as String
    }
}

#Preview {
    ContentView()
}

