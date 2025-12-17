//
//  LanguageCatalog.swift
//  NeuroNavigate
//
//  Created by Murugesan Viswanathan on 12/15/25.
//

import Foundation

struct LanguageItem: Identifiable, Hashable {
    let code: String          // BCP-47-ish (simple form)
    let displayName: String   // localized name shown in UI
    var id: String { code }
}

enum LanguageCatalog {
    // Curated list of common iOS languages (expand anytime)
    static let all: [LanguageItem] = [
        .init(code: "en", displayName: "English"),
        .init(code: "es", displayName: "Spanish"),
        .init(code: "fr", displayName: "French"),
        .init(code: "de", displayName: "German"),
        .init(code: "it", displayName: "Italian"),
        .init(code: "pt", displayName: "Portuguese"),
        .init(code: "pt-BR", displayName: "Portuguese (Brazil)"),
        .init(code: "nl", displayName: "Dutch"),
        .init(code: "sv", displayName: "Swedish"),
        .init(code: "da", displayName: "Danish"),
        .init(code: "no", displayName: "Norwegian"),
        .init(code: "fi", displayName: "Finnish"),
        .init(code: "pl", displayName: "Polish"),
        .init(code: "cs", displayName: "Czech"),
        .init(code: "tr", displayName: "Turkish"),
        .init(code: "ru", displayName: "Russian"),
        .init(code: "uk", displayName: "Ukrainian"),
        .init(code: "ar", displayName: "Arabic"),
        .init(code: "he", displayName: "Hebrew"),
        .init(code: "fa", displayName: "Persian"),
        .init(code: "hi", displayName: "Hindi"),
        .init(code: "bn", displayName: "Bengali"),
        .init(code: "ta", displayName: "Tamil"),
        .init(code: "te", displayName: "Telugu"),
        .init(code: "ml", displayName: "Malayalam"),
        .init(code: "kn", displayName: "Kannada"),
        .init(code: "mr", displayName: "Marathi"),
        .init(code: "gu", displayName: "Gujarati"),
        .init(code: "pa", displayName: "Punjabi"),
        .init(code: "ur", displayName: "Urdu"),
        .init(code: "zh-Hans", displayName: "Chinese (Simplified)"),
        .init(code: "zh-Hant", displayName: "Chinese (Traditional)"),
        .init(code: "ja", displayName: "Japanese"),
        .init(code: "ko", displayName: "Korean"),
        .init(code: "th", displayName: "Thai"),
        .init(code: "vi", displayName: "Vietnamese"),
        .init(code: "id", displayName: "Indonesian"),
        .init(code: "ms", displayName: "Malay")
    ]

    static func name(for code: String) -> String {
        all.first(where: { $0.code == code })?.displayName ?? code
    }
}
