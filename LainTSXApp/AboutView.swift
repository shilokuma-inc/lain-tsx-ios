//
//  AboutView.swift
//  LainTSXApp
//

import SwiftUI

/// 「このアプリについて」の画面。著作権表示を出す。
struct AboutView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text(verbatim: AppCopyright.notice)
                        .font(.system(size: 15, weight: .semibold, design: .monospaced))
                        .accessibilityIdentifier(AppCopyright.noticeIdentifier)

                    // ゲーム本編（lainTSX）は Web から読み込む第三者の作品のため、
                    // 権利を主張するのはこのアプリが自分で作った部分に限る
                    Text("このアプリのプログラムと操作画面は、著作権で保護されています。許可なく複製・改変・再配布することはできません。")
                        .accessibilityIdentifier(AppCopyright.descriptionIdentifier)

                    Text("アプリ内で遊べるゲーム（lainTSX）と、その絵・音・文章の権利は、それぞれの権利者にあります。")
                }
                .font(.system(size: 13, design: .monospaced))
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(24)
            }
            .background(Color.black.ignoresSafeArea())
            .navigationTitle("このアプリについて")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("閉じる") {
                        dismiss()
                    }
                    .tint(ControllerStyle.accent)
                }
            }
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    AboutView()
}
