using Toybox.System;
using Toybox.WatchUi;

class password_generatorInputDelegate extends WatchUi.BehaviorDelegate {
    function onKey(keyEvent) {
        System.println(keyEvent.getKey());  // e.g. KEY_MENU = 7
        System.println(keyEvent.getType()); // e.g. PRESS_TYPE_DOWN = 0
        return true;
    }
    function initialize() {
        BehaviorDelegate.initialize();
    }
}