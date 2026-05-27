// ActivityTimerDelegate.mc
// Handles physical button input for the Activity Timer.
//
// Fenix 8 button mapping (app mode):
//   SELECT (middle-right) → onSelect()  — Start / Stop
//   DOWN   (lower-right)  → onNextPage() — Lap (running) / Reset (stopped)
//   BACK   (lower-left)   → onBack()    — Exit app

import Toybox.Lang;
import Toybox.WatchUi;

class ActivityTimerDelegate extends WatchUi.BehaviorDelegate {

    private var _view as ActivityTimerView;

    function initialize(view as ActivityTimerView) {
        BehaviorDelegate.initialize();
        _view = view;
    }

    // ── Button handlers ────────────────────────────────────────────────────

    // SELECT button — Start / Stop the timer
    function onSelect() as Lang.Boolean {
        _view.startStop();
        return true;
    }

    // DOWN button — Lap while running, Reset while stopped
    function onNextPage() as Lang.Boolean {
        if (_view.isRunning()) {
            _view.lap();
        } else {
            _view.reset();
        }
        return true;
    }

    // BACK / ESC — pop this view (exits the app when on the root view)
    function onBack() as Lang.Boolean {
        WatchUi.popView(WatchUi.SLIDE_RIGHT);
        return true;
    }
}
