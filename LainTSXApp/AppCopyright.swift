//
//  AppCopyright.swift
//  LainTSXApp
//

/// アプリ内に出す著作権表示。表示の文字と識別子はここだけで持つ。
enum AppCopyright {
    /// 著作権表示。年と名義は `LICENSE` の 1 行目と同じにする。人名と記号なので訳さない。
    static let notice = "© 2024 Takumi Muraishi"

    /// 著作権表示のアクセシビリティ識別子。
    static let noticeIdentifier = "about_copyright"

    /// 説明文のアクセシビリティ識別子。
    static let descriptionIdentifier = "about_copyright_description"
}
