using Toybox.System;
using Toybox.WatchUi;

class password_generatorDelegate extends WatchUi.InputDelegate {
   // permitir null hasta que se asigne en initialize
// permitir null hasta que se asigne en initialize
    var classe as password_generatorView?;

    function initialize(v as password_generatorView) {
        InputDelegate.initialize();
        classe = v;
    }
    function onKey(keyEvent) {
        var numero=keyEvent.getKey();
        if(numero==KEY_UP){
            System.print("up button");
            classe.contenido();
        }else if(numero==KEY_DOWN){
            System.print("down button");
            classe.menoscompleja();
        }else if(numero==KEY_ENTER){
            System.print("enter button");
            classe.generar();
        }         // e.g. KEY_MENU = 7
        if (numero==KEY_ESC) {
            return false;  // Allow the back operation to occur
        }
        System.println(numero);
        return true;
    }
}