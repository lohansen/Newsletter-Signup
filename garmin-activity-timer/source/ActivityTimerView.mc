// ActivityTimerView.mc
// Handles all rendering for the Activity Timer app.

import Toybox.Graphics;
import Toybox.Lang;
import Toybox.Timer;
import Toybox.WatchUi;

class ActivityTimerView extends WatchUi.View {

    // ── State ──────────────────────────────────────────────────────────────
    private var _timer       as Timer.Timer;
    private var _elapsed     as Lang.Number;   // total seconds elapsed
    private var _running     as Lang.Boolean;
    private var _lapCount    as Lang.Number;
    private var _lapStartAt  as Lang.Number;   // elapsed at last lap start

    // ── Lifecycle ──────────────────────────────────────────────────────────

    function initialize() {
        View.initialize();
        _timer      = new Timer.Timer();
        _elapsed    = 0;
        _running    = false;
        _lapCount   = 0;
        _lapStartAt = 0;
    }

    // Called once so you can load resources / set a layout XML
    function onLayout(dc as Graphics.Dc) as Void {
        // We draw everything programmatically — no layout XML needed
    }

    function onShow() as Void {
    }

    function onHide() as Void {
    }

    // Called every frame or on requestUpdate()
    function onUpdate(dc as Graphics.Dc) as Void {
        drawScreen(dc);
    }

    // ── Drawing ────────────────────────────────────────────────────────────

    private function drawScreen(dc as Graphics.Dc) as Void {
        var w  = dc.getWidth();
        var h  = dc.getHeight();
        var cx = w / 2;
        var cy = h / 2;

        // --- Background ---
        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_BLACK);
        dc.clear();

        // --- App title ---
        dc.setColor(0x00AAFF, Graphics.COLOR_TRANSPARENT);  // bright blue
        dc.drawText(cx, 28, Graphics.FONT_SMALL, "ACTIVITY TIMER", Graphics.TEXT_JUSTIFY_CENTER);

        // --- Divider line ---
        dc.setColor(0x444444, Graphics.COLOR_TRANSPARENT);
        dc.drawLine(cx - 80, 58, cx + 80, 58);

        // --- Main elapsed time (large) ---
        var mainColor = _running ? Graphics.COLOR_WHITE : 0xAAAAAA;
        dc.setColor(mainColor, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, cy - 45, Graphics.FONT_NUMBER_HOT,
            formatTime(_elapsed), Graphics.TEXT_JUSTIFY_CENTER);

        // --- Status badge ---
        var badgeColor = _running ? 0x00CC44 : 0xCC2200;  // green / red
        var badgeLabel = _running ? "● RUNNING" : "■ STOPPED";
        dc.setColor(badgeColor, Graphics.COLOR_TRANSPARENT);
        dc.drawText(cx, cy + 28, Graphics.FONT_SMALL, badgeLabel, Graphics.TEXT_JUSTIFY_CENTER);

        // --- Lap info ---
        if (_lapCount > 0) {
            var lapSecs  = _elapsed - _lapStartAt;
            var lapLabel = "Lap " + _lapCount + "  " + formatTime(lapSecs);
            dc.setColor(0xFFCC00, Graphics.COLOR_TRANSPARENT);  // yellow
            dc.drawText(cx, cy + 58, Graphics.FONT_TINY, lapLabel, Graphics.TEXT_JUSTIFY_CENTER);
        }

        // --- Divider line ---
        dc.setColor(0x444444, Graphics.COLOR_TRANSPARENT);
        dc.drawLine(cx - 80, h - 48, cx + 80, h - 48);

        // --- Button hints at the bottom ---
        dc.setColor(0x888888, Graphics.COLOR_TRANSPARENT);
        var hint = _running ? "▶/■ SELECT   LAP DOWN" : "▶/■ SELECT   RESET DOWN";
        dc.drawText(cx, h - 36, Graphics.FONT_XTINY, hint, Graphics.TEXT_JUSTIFY_CENTER);
    }

    // ── Helpers ────────────────────────────────────────────────────────────

    // Format a second count into "MM:SS"
    private function formatTime(secs as Lang.Number) as Lang.String {
        var m = secs / 60;
        var s = secs % 60;
        return m.format("%02d") + ":" + s.format("%02d");
    }

    // ── Public API (called by the delegate) ────────────────────────────────

    // Toggle start/stop
    function startStop() as Void {
        if (_running) {
            _timer.stop();
            _running = false;
        } else {
            // tick every 1 000 ms
            _timer.start(method(:onTick), 1000, true);
            _running = true;
        }
        WatchUi.requestUpdate();
    }

    // Record a lap (only while running)
    function lap() as Void {
        if (_running) {
            _lapCount++;
            _lapStartAt = _elapsed;
            WatchUi.requestUpdate();
        }
    }

    // Reset elapsed time and laps (only while stopped)
    function reset() as Void {
        if (!_running) {
            _elapsed    = 0;
            _lapCount   = 0;
            _lapStartAt = 0;
            WatchUi.requestUpdate();
        }
    }

    // Timer callback — fires every second
    function onTick() as Void {
        _elapsed++;
        WatchUi.requestUpdate();
    }

    function isRunning() as Lang.Boolean {
        return _running;
    }
}
