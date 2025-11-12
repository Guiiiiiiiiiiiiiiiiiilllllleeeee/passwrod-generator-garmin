import Toybox.Graphics;
import Toybox.WatchUi;
import Toybox.Math;
class password_generatorView extends WatchUi.View {
    var passwdtext;
    var longtext;
    var contenidotext;
    function initialize() {
        View.initialize();
    }

    // Load your resources here
    function onLayout(dc as Dc) as Void {
        setLayout(Rez.Layouts.MainLayout(dc));
        passwdtext = findDrawableById("passwd");
        longtext = findDrawableById("longitud");
        contenidotext = findDrawableById("tipo");
    }
    // Called when this View is brought to the foreground. Restore
    // the state of this View and prepare it to be shown. This includes
    // loading resources into memory.
    function onShow() as Void {
        contenidotext.setFont(Graphics.FONT_XTINY);
        passwdtext.setFont(Graphics.FONT_XTINY);
        contenidotext.setText("lowercase only");
        longtext.setText("length: 0");
    }
    // Update the view
    function onUpdate(dc as Dc) as Void {
        // Call the parent onUpdate function to redraw the layout
        View.onUpdate(dc);
    }
    var numero=0;
    
    function menoscompleja(){
         numero--;
        if (numero<=-2) {
            numero=1;
        }
        longtext.setText("length: "+numero.toString());
        requestUpdate();
    System.println("--");
    System.println(numero);
    }
    // ...existing code...
    var opciones = ["lowercase only", "lowercase and uppercase", "lowercase, uppercase\nand numbers", "lowercase, uppercase,\nnumbers and symbols"];
    var indexopcion=0;
    function contenido(){
        indexopcion++;
        if (indexopcion>=opciones.size()){
            indexopcion=0;
        }
        contenidotext.setText(opciones[indexopcion]);
        requestUpdate();

    }
    function generar() {
    var longitudmax = 0;
    var longitudmin = 0;
    var password = "";

    // Definir longitud según nivel de complejidad
    if (numero == 0) {
        longitudmax = 12;
        longitudmin = 10;
    } else if (numero == 1) {
        longitudmax = 18;
        longitudmin = 14;
    } else if (numero == -1) {
        longitudmax = 8;
        longitudmin = 6;
    }

    // Asegurar coherencia
    if (longitudmax < longitudmin) {
        var tmp = longitudmax;
        longitudmax = longitudmin;
        longitudmin = tmp;
    }

    var rango = longitudmax - longitudmin + 1;
    if (rango <= 0) {
        rango = 1;
    }

    var longitud = (Math.rand() % rango) + longitudmin;

    // -----------------------------------------------
    // CASOS SEGÚN OPCIÓN SELECCIONADA
    // -----------------------------------------------
    if (indexopcion == 0) {
        for (var i = 0; i < longitud; i++) {
            var letra = (Math.rand() % 26) + 97; // 'a'–'z'
            password += letra.toChar();
        }

    } else if (indexopcion==1) {
        for (var i = 0; i < longitud; i++) {
            var opcion = Math.rand() % 2; // 0 o 1
            var letra = 0;
            if (opcion == 0) {
                letra = (Math.rand() % 26) + 97; // minúscula
            } else {
                letra = (Math.rand() % 26) + 65; // mayúscula
            }
            password += letra.toChar();
        }

    } else if (indexopcion==2){
        for (var i = 0; i < longitud; i++) {
            var opcion = Math.rand() % 3; // 0..2
            var letra = 0;
            if (opcion == 0) {
                letra = (Math.rand() % 26) + 97; // minúscula
            } else if (opcion == 1) {
                letra = (Math.rand() % 26) + 65; // mayúscula
            } else {
                letra = (Math.rand() % 10) + 48; // número
            }
            password += letra.toChar();
        }

    } else if (indexopcion==opciones.size()-1) {
        for (var i = 0; i < longitud; i++) {
            var opcion = Math.rand() % 4; // 0..3
            var letra = 0;
            if (opcion == 0) {
                letra = (Math.rand() % 26) + 97; // minúscula
            } else if (opcion == 1) {
                letra = (Math.rand() % 26) + 65; // mayúscula
            } else if (opcion == 2) {
                letra = (Math.rand() % 10) + 48; // número
            } else {
                // símbolos: 33–47, 58–64, 91–96, 123–126
                var simboloSet = [33,34,35,36,37,38,40,41,42,43,45,46,47,63,64];
                letra = simboloSet[Math.rand() % simboloSet.size()];
            }
            password += letra.toChar();
        }
    }

    // Mostrar y refrescar
    System.println("Contraseña generada: " + password);
    passwdtext.setText(password);
    requestUpdate();
}

// ...existing code...
    function onHide() as Void {
    }

}
