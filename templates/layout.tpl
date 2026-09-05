{* Cargar la configuración global *}
{config_load file="proyecto.conf"}

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{$title} | {#title#}</title>
    <link rel="stylesheet" href="public/css/style.css">
</head>
<body>
    <header>
        <nav>
            <ul>
                <li><a href="index.php">Inicio</a></li>
                <li><a href="index.php?page=welcome">Bienvenida</a></li>
                <li><a href="index.php?page=about">Acerca de</a></li>
            </ul>
        </nav>
    </header>

    <main>
        {include file="partials/messages.tpl"}
        {block name="content"}
            <!-- El contenido de cada página se inserta aquí -->
        {/block}
    </main>

    <footer>
        <p>&copy; {#version#} {#author#}</p>
    </footer>

    <script src="public/js/main.js"></script>
</body>
</html>
