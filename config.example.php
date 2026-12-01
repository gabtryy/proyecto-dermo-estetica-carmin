<?php
/**
 * Plantilla de configuración para el hosting.
 *
 * En InfinityFree:
 *   - Panel -> MySQL Databases crea la base de datos y el usuario.
 *   - Copia este archivo como config.php y reemplaza los valores.
 *
 * En XAMPP local no necesitas config.php: se usan localhost / root / sin clave.
 */
return [
    // Ejemplo: sql104.infinityfree.com
    'db_host' => 'sqlXXX.infinityfree.com',

    // Ejemplo: if0_12345678_estetica_carmin
    'db_name' => 'if0_XXXXXXXX_estetica_carmin',

    // Ejemplo: if0_12345678
    'db_user' => 'if0_XXXXXXXX',

    // La contraseña que elegiste al crear la base de datos.
    'db_pass' => 'CAMBIA_ESTA_CLAVE',

    'db_charset' => 'utf8mb4',

    // false en producción: no muestra detalles internos de los errores.
    'app_debug' => false,

    // El manual pesa más de 10 MB y InfinityFree no permite subirlo.
    // Se enlaza al archivo publicado en el repositorio de GitHub.
    'manual_url' => 'https://raw.githubusercontent.com/gabtryy/proyecto-dermo-estetica-carmin/main/img/Manual_de_Usuario_Dermo_Estetica_Carmin.pdf',
];
