.pragma library

// Workspaces on one monitor: normal ones by id, special ones (negative id) last.
function visible(list, monitorName) {
    return list
        .filter(w => w.monitor && w.monitor.name === monitorName)
        .sort((a, b) => {
            const sa = a.id < 0, sb = b.id < 0
            if (sa !== sb) return sa ? 1 : -1
            return a.id - b.id
        })
}

// Window classes that belong to work mode (see bin/work-mode.sh).
const WORK_CLASS = /^(brave-work|work-term)$/

// [{ cls, workspaceId }] → sorted ids of workspaces holding at least one work window.
function workIds(windows) {
    const ids = new Set()
    for (const w of windows)
        if (WORK_CLASS.test(w.cls)) ids.add(w.workspaceId)
    return [...ids].sort((a, b) => a - b)
}
