#!/bin/bash

# apple menu
if [ "$1" = "apple" ]; then
  osascript -e 'tell application "System Events" to tell (first process whose frontmost is true) to perform action "AXPress" of menu bar item 1 of menu bar 1' > /dev/null
  exit
fi

# menu bar panels
osascript -l JavaScript - "$1" <<'END' > /dev/null
ObjC.import("AppKit")
ObjC.import("CoreGraphics")
ObjC.bindFunction("SLSMainConnectionID", ["int", []])
ObjC.bindFunction("SLSSetMenuBarVisibilityOverrideOnDisplay", ["void", ["int", "int", "bool"]])

function run(argv) {
  const events = Application("System Events")
  const processes = events.processes
  const controls = processes.byName("ControlCenter")
  const spotlight = processes.byName("Spotlight")
  const panels = { clock: processes.byName("NotificationCenter"), spotlight }
  const panel = panels[argv[0]] || controls
  const item = argv[0] === "spotlight"
    ? spotlight.menuBars[1].menuBarItems[0]
    : controls.menuBars[0].menuBarItems().find((extra) => {
      try {
        return extra.attributes.byName("AXIdentifier").value() === "com.apple.menuextra." + argv[0]
      } catch (e) {
        return false
      }
    })
  if (!item) return

  const pid = panel.unixId()
  const openWindows = () => ObjC.deepUnwrap(ObjC.castRefToObject($.CGWindowListCopyWindowInfo($.kCGWindowListOptionOnScreenOnly, 0)))
    .filter((w) => w.kCGWindowOwnerPID === pid && w.kCGWindowLayer > 0 && w.kCGWindowLayer !== 25)
    .map((w) => w.kCGWindowNumber)
  const before = openWindows()
  const connection = $.SLSMainConnectionID()
  $.SLSSetMenuBarVisibilityOverrideOnDisplay(connection, 0, true)
  try {
    for (let i = 0; i < 20 && item.position()[1] < 0; i++) delay(0.02)
    if (argv[0] === "spotlight") events.keyCode(49, { using: "command down" })
    else item.actions.byName("AXPress").perform()
    let opened = []
    for (let i = 0; i < 20 && opened.length === 0; i++) {
      delay(0.05)
      opened = openWindows().filter((id) => !before.includes(id))
    }
    const limit = Date.now() + 5 * 60 * 1000
    while (Date.now() < limit && openWindows().some((id) => opened.includes(id))) delay(0.2)
  } finally {
    $.SLSSetMenuBarVisibilityOverrideOnDisplay(connection, 0, false)
  }
}
END
