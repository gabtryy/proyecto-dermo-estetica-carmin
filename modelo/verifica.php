<?php
require_once __DIR__ . '/entorno.php';

class verifica {
    private function iniciarSesion(): void {
        if (session_status() === PHP_SESSION_ACTIVE) {
            return;
        }

        $seguro = (!empty($_SERVER['HTTPS']) && $_SERVER['HTTPS'] !== 'off')
            || (($_SERVER['SERVER_PORT'] ?? '') == 443);

        session_set_cookie_params([
            'lifetime' => 0,
            'path' => '/',
            'httponly' => true,
            'samesite' => 'Lax',
            'secure' => $seguro,
        ]);
        session_name('dermoestetica');
        session_start();
    }

    public function leesesion() {
        $this->iniciarSesion();

        return isset($_SESSION['nivel']) ? $_SESSION['nivel'] : '';
    }

    public function destruyesesion() {
        $this->iniciarSesion();

        $_SESSION = [];

        if (ini_get('session.use_cookies')) {
            $parametros = session_get_cookie_params();
            setcookie(session_name(), '', [
                'expires' => time() - 42000,
                'path' => $parametros['path'],
                'domain' => $parametros['domain'],
                'secure' => $parametros['secure'],
                'httponly' => $parametros['httponly'],
                'samesite' => $parametros['samesite'] ?? 'Lax',
            ]);
        }

        session_destroy();
        header('Location: index.php');
        exit;
    }
}
