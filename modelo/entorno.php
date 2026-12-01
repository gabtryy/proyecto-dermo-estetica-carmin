<?php
/**
 * Configuración central de la aplicación.
 *
 * Prioridad de lectura:
 *   1. config.php en la raíz del proyecto (recomendado en el hosting).
 *   2. Variables de entorno (DB_HOST, DB_NAME, DB_USER, DB_PASS, DB_CHARSET,
 *      APP_DEBUG, MANUAL_URL).
 *   3. Valores por defecto para XAMPP local.
 */
function configuracion_app(): array
{
    static $config = null;

    if ($config !== null) {
        return $config;
    }

    $archivo = dirname(__DIR__) . '/config.php';
    $config = [];

    if (is_file($archivo)) {
        $cargada = require $archivo;
        if (is_array($cargada)) {
            $config = $cargada;
        }
    }

    $env = static function (string $nombre, string $porDefecto = ''): string {
        $valor = getenv($nombre);
        return $valor === false ? $porDefecto : $valor;
    };

    $config += [
        'db_host' => $env('DB_HOST', 'localhost'),
        'db_name' => $env('DB_NAME', 'estetica_carmin'),
        'db_user' => $env('DB_USER', 'root'),
        'db_pass' => $env('DB_PASS', ''),
        'db_charset' => $env('DB_CHARSET', 'utf8mb4'),
        // En local mostramos errores; en el hosting config.php debe poner false.
        'app_debug' => !is_file($archivo),
        'manual_url' => $env('MANUAL_URL', ''),
    ];

    if (getenv('APP_DEBUG') !== false) {
        $config['app_debug'] = filter_var(getenv('APP_DEBUG'), FILTER_VALIDATE_BOOLEAN);
    }

    return $config;
}
