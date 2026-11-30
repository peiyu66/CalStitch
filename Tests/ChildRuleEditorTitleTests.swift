@main
enum ChildRuleEditorTitleTests {
    static func main() {
        #if FORCE_ENGLISH_PREVIEW
        let expected = ["3 days before 立冬", "Same day as 立冬", "3 days after 立冬", "1 day before 自訂上層", "12 days after 自訂上層"]
        #else
        let expected = ["立冬前3天", "立冬當天", "立冬後3天", "自訂上層前1天", "自訂上層後12天"]
        #endif
        let actual = [
            RelativePosition.before.editorTitle(parentTitle: "立冬", offsetDays: 3),
            RelativePosition.same.editorTitle(parentTitle: "立冬", offsetDays: 3),
            RelativePosition.after.editorTitle(parentTitle: "立冬", offsetDays: 3),
            RelativePosition.before.editorTitle(parentTitle: "自訂上層", offsetDays: 1),
            RelativePosition.after.editorTitle(parentTitle: "自訂上層", offsetDays: 12)
        ]
        precondition(actual == expected, "Unexpected child rule titles: \(actual)")
        print("Child rule editor titles passed")
    }
}
