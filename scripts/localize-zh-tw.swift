#!/usr/bin/env swift
import Foundation

let fileManager = FileManager.default
let arguments = CommandLine.arguments.dropFirst()

guard !arguments.isEmpty else {
    fputs("usage: localize-zh-tw.swift <path> [path ...]\n", stderr)
    exit(64)
}

let textExtensions: Set<String> = ["swift", "json", "plist"]

// The upstream app stores Simplified Chinese inline.  This fork keeps upstream
// sources easy to sync, then produces a Taiwan-localized source tree at build
// time.  We first convert script, then normalize product wording for Taiwan.
let replacements: [(String, String)] = [
    ("人類最強者", "AI 協作大師"),
    ("超級個體", "AI 超級個體"),
    ("硅基統帥", "AI 指揮官"),
    ("硅基領主", "AI 團隊主管"),
    ("分身隊長", "多 Agent 隊長"),
    ("賽博監工", "AI 協作主管"),
    ("碳基牛馬", "AI 新手"),
    ("設置", "設定"),
    ("默認", "預設"),
    ("刷新", "重新整理"),
    ("狀態欄", "選單列"),
    ("菜單欄", "選單列"),
    ("展示模式", "顯示模式"),
    ("展示內容", "顯示內容"),
    ("展示範圍", "顯示範圍"),
    ("展示 Runtime", "顯示 Runtime"),
    ("實時預覽", "即時預覽"),
    ("額度口徑", "額度顯示方式"),
    ("自然日口徑", "自然日統計"),
    ("統計口徑", "統計方式"),
    ("項目用量", "專案用量"),
    ("項目排行", "專案排行"),
    ("跨項目", "跨專案"),
    ("本地", "本機"),
    ("數據", "資料"),
    ("賬戶", "帳號"),
    ("帳戶", "帳號"),
    ("鼠標", "滑鼠"),
    ("懸停", "游標停留"),
    ("文件夾", "資料夾"),
    ("文件", "檔案"),
    ("倉庫", "儲存庫"),
    ("許可證", "授權"),
    ("構建", "建置"),
    ("快捷鍵", "快速鍵"),
    ("當前", "目前"),
    ("後臺", "背景"),
    ("後台", "背景"),
    ("響應", "回應"),
    ("配置", "設定"),
    ("用戶", "使用者"),
    ("信息", "資訊"),
    ("軟件", "軟體"),
    ("硬件", "硬體"),
    ("程序", "程式"),
    ("運行", "執行"),
    ("服務器", "伺服器"),
    ("網絡", "網路"),
    ("鏈接", "連結"),
    ("支持", "支援"),
    ("創建", "建立"),
    ("加載", "載入"),
    ("保存", "儲存"),
    ("接口", "介面"),
    ("反饋", "回饋"),
    ("登錄", "登入"),
    ("注銷", "登出"),
    ("窗口", "視窗"),
    ("屏幕", "螢幕"),
    ("安裝包", "安裝檔"),
    ("暫不可用", "暫時無法使用"),
    ("暫無", "目前沒有"),
    ("點擊", "按一下"),
    ("打開", "開啟"),
    ("簡約", "精簡"),
    ("豐富", "完整"),
    ("線程", "對話"),
    ("zh_CN", "zh_TW"),
    ("\"中文\"", "\"繁體中文\""),
    ("owner: String = \"shanggqm\"", "owner: String = \"thgt0394\"")
]

let forbiddenPhrases = [
    "設置", "默認", "刷新", "狀態欄", "菜單欄", "數據", "賬戶",
    "鼠標", "文件夾", "快捷鍵", "當前", "zh_CN"
]

func localized(_ source: String) -> String {
    var result = source.applyingTransform(
        StringTransform("Simplified-Traditional"),
        reverse: false
    ) ?? source
    for (from, to) in replacements {
        result = result.replacingOccurrences(of: from, with: to)
    }
    return result
}

func eligibleFiles(at input: URL) -> [URL] {
    var isDirectory: ObjCBool = false
    guard fileManager.fileExists(atPath: input.path, isDirectory: &isDirectory) else {
        fputs("missing path: \(input.path)\n", stderr)
        exit(66)
    }

    if !isDirectory.boolValue {
        return textExtensions.contains(input.pathExtension.lowercased()) ? [input] : []
    }

    guard let enumerator = fileManager.enumerator(
        at: input,
        includingPropertiesForKeys: [.isRegularFileKey, .isSymbolicLinkKey],
        options: [.skipsHiddenFiles]
    ) else { return [] }

    var result: [URL] = []
    for case let url as URL in enumerator {
        guard textExtensions.contains(url.pathExtension.lowercased()) else { continue }
        let values = try? url.resourceValues(forKeys: [.isRegularFileKey, .isSymbolicLinkKey])
        guard values?.isRegularFile == true, values?.isSymbolicLink != true else { continue }
        result.append(url)
    }
    return result
}

var files: [URL] = []
for argument in arguments {
    files.append(contentsOf: eligibleFiles(at: URL(fileURLWithPath: String(argument))))
}
files = Array(Set(files)).sorted { $0.path < $1.path }

var changedCount = 0
for file in files {
    let original = try String(contentsOf: file, encoding: .utf8)
    let converted = localized(original)
    if converted != original {
        try converted.write(to: file, atomically: true, encoding: .utf8)
        changedCount += 1
    }
}

var failures: [String] = []
for file in files {
    let content = try String(contentsOf: file, encoding: .utf8)
    for phrase in forbiddenPhrases where content.contains(phrase) {
        failures.append("\(file.path): still contains \(phrase)")
    }
}

if !failures.isEmpty {
    for failure in failures.prefix(50) {
        fputs("localization check failed: \(failure)\n", stderr)
    }
    if failures.count > 50 {
        fputs("... and \(failures.count - 50) more\n", stderr)
    }
    exit(1)
}

print("Taiwan localization: \(changedCount)/\(files.count) files updated")
