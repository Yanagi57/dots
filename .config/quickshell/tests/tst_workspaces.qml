import QtQuick
import QtTest
import "../lib/workspaces.js" as WS

TestCase {
    name: "Workspaces"

    function mon(n) { return { name: n } }

    function test_filter_and_sort() {
        const list = [
            { id: 3, monitor: mon("A") },
            { id: -98, monitor: mon("A") },
            { id: 1, monitor: mon("A") },
            { id: 2, monitor: mon("B") },
        ]
        compare(WS.visible(list, "A").map(w => w.id), [1, 3, -98])
    }
    function test_no_monitor() {
        compare(WS.visible([{ id: 1, monitor: null }], "A"), [])
    }
    function test_work_ids() {
        const wins = [
            { cls: "brave-work", workspaceId: 10 },
            { cls: "work-term", workspaceId: 10 },
            { cls: "work-term", workspaceId: 3 },
            { cls: "brave-browser", workspaceId: 1 },
            { cls: "brave-work-ish", workspaceId: 2 },
            { cls: "", workspaceId: 4 },
        ]
        compare(WS.workIds(wins), [3, 10])
    }
    function test_work_ids_empty() {
        compare(WS.workIds([]), [])
    }
}
