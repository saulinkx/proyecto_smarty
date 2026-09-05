<?php
/*
 * Controlador principal
 * Maneja la lógica de cada página y pasa datos a las plantillas
 */

require_once __DIR__ . '/../classes/SmartySingleton.php';

class HomeController
{
    private $smarty;

    public function __construct()
    {
        $this->smarty = SmartySingleton::getInstance();
    }

    // Página principal
    public function index()
    {
        $data = [
            'title'   => 'Bienvenido a Smarty',
            'message' => 'Tu proyecto Smarty funciona correctamente.',
            'items'   => ['Primer item', 'Segundo item', 'Tercer item']
        ];

        $this->render('home.tpl', $data);
    }

    // Página "Acerca de"
    public function about()
    {
        $data = [
            'title' => 'Acerca de',
            'description' => 'Esto es un ejemplo de una segunda página con Smarty.'
        ];

        $this->render('about.tpl', $data);
    }

    public function welcome()
    {
        $data = [
            'title' => 'Bienvenidos',
            'description' => 'Página de bienvenida para los usuarios que deseen conocer nuestros servicios'
        ];

        $this->render('welcome.tpl', $data);
    }

    // Método auxiliar para pasar datos y mostrar plantilla
    private function render($template, $data = [])
    {
        foreach ($data as $key => $value) {
            $this->smarty->assign($key, $value);
        }
        $this->smarty->display($template);
    }
}
