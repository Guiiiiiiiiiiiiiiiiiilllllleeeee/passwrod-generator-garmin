import Toybox.Application;
import Toybox.Lang;
import Toybox.WatchUi;

class password_generatorApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    // onStart() is called on application start up
    

    // onStop() is called when your application is exiting
    function onStop(state as Dictionary?) as Void {
    }
    var view;
    // Return the initial view of your application here
    function getInitialView() as [Views] or [Views, InputDelegates] {
        view = new password_generatorView();
        var delegate = new password_generatorDelegate(view);
        return [ view, delegate ]; 
    }
    function onStart(state as Dictionary?) as Void {
        
    }

}

function getApp() as password_generatorApp {
    return Application.getApp() as password_generatorApp;
}