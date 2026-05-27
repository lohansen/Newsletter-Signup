// ActivityTimerApp.mc
// Entry point for the Activity Timer Connect IQ application.

import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

class ActivityTimerApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    // Called when the app starts
    function onStart(state as Lang.Dictionary?) as Void {
    }

    // Called when the app stops
    function onStop(state as Lang.Dictionary?) as Void {
    }

    // Returns the initial view and input delegate
    function getInitialView() as [WatchUi.Views] or [WatchUi.Views, WatchUi.InputDelegates] {
        var view = new ActivityTimerView();
        var delegate = new ActivityTimerDelegate(view);
        return [view, delegate];
    }
}

// Convenience accessor used by delegates/views to reach the app instance
function getApp() as ActivityTimerApp {
    return Application.getApp() as ActivityTimerApp;
}
