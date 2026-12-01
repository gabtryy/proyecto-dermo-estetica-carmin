var rolUsuarioPendiente = '';
var rolesUsuarioCargados = false;

function muestraMensajeUsuario(mensaje, icono) {
    Swal.fire({
        icon: icono,
        text: mensaje,
        showConfirmButton: true,
        position: 'center'
    });
}

function consultarUsuarios() {
    var datos = new FormData();
    datos.append('accion', 'consultar');
    $.ajax({
        url: 'index.php?pagina=usuarios',
        type: 'POST',
        data: datos,
        processData: false,
        contentType: false,
        dataType: 'json'
    }).done(function (respuesta) {
        if (respuesta.ok) {
            renderTablaUsuarios(respuesta.data);
        } else {
            muestraMensajeUsuario(respuesta.mensaje || 'No se pudieron consultar los usuarios.', 'error');
        }
    }).fail(function (request) {
        muestraMensajeUsuario(
            request.responseJSON?.mensaje || 'No se pudieron consultar los usuarios.',
            'error'
        );
    });
}

function cargarRolesUsuario() {
    var datos = new FormData();
    datos.append('accion', 'roles');
    $.ajax({
        url: 'index.php?pagina=usuarios',
        type: 'POST',
        data: datos,
        processData: false,
        contentType: false,
        dataType: 'json'
    }).done(function (respuesta) {
        if (!respuesta.ok) {
            muestraMensajeUsuario(respuesta.mensaje || 'No se pudieron cargar los roles.', 'error');
            return;
        }

        var $rol = $('#rol').empty();
        $rol.append($('<option>', { value: '', text: 'Seleccione un rol' }));
        respuesta.data.forEach(function (item) {
            $rol.append($('<option>', {
                value: item.id_rol,
                text: item.tipo_usuario
            }));
        });
        rolesUsuarioCargados = true;
        $rol.val(rolUsuarioPendiente);
    }).fail(function (request) {
        muestraMensajeUsuario(
            request.responseJSON?.mensaje || 'No se pudieron cargar los roles.',
            'error'
        );
    });
}

function renderTablaUsuarios(lista) {
    var $tbody = $('#resultadoconsulta').empty();
    if (!lista.length) {
        $tbody.append($('<tr>').append(
            $('<td>', { colspan: 4, class: 'text-center text-muted', text: 'Sin registros' })
        ));
        return;
    }

    lista.forEach(function (item) {
        var $fila = $('<tr>');
        $fila.append($('<td>').text(item.cedula || ''));
        $fila.append($('<td>').text(item.usuario || ''));
        $fila.append($('<td>').text(item.rol || ''));
        var $acciones = $('<td>').addClass('text-nowrap text-center').css('width', '1%').append(
            $('<button>').attr({
                type: 'button',
                title: 'Modificar',
                'aria-label': 'Modificar usuario ' + (item.usuario || ''),
                'data-cedula': item.cedula || '',
                'data-usuario': item.usuario || '',
                'data-rol': item.id_rol || ''
            }).addClass('btn btn-sm btn-purple me-1 btn-editar-usuario')
                .append($('<i>').addClass('fas fa-edit'))
        ).append(
            $('<button>').attr({
                type: 'button',
                title: 'Eliminar',
                'aria-label': 'Eliminar usuario ' + (item.usuario || ''),
                'data-cedula': item.cedula || '',
                'data-usuario': item.usuario || ''
            }).addClass('btn btn-sm btn-danger btn-eliminar-usuario')
                .append($('<i>').addClass('fas fa-trash-alt'))
        );
        $fila.append($acciones);
        $tbody.append($fila);
    });
}

function validarUsuario() {
    var cedula = $('#cedula').val().trim();
    var usuario = $('#usuario').val().trim();
    var clave = $('#clave').val();
    var rol = $('#rol').val();
    var accion = $('#accionUsuario').val();
    var errores = {
        cedula: !/^[1-9]\d{6,9}$/.test(cedula) || Number(cedula) > 2147483647
            ? 'Ingrese una cédula válida de 7 a 10 dígitos.'
            : '',
        usuario: !/^[A-Za-z0-9._-]{3,32}$/.test(usuario)
            ? 'Use entre 3 y 32 caracteres: letras, números, punto, guion o guion bajo.'
            : '',
        clave: (accion === 'incluir' && !clave) || clave.length > 255
            ? (accion === 'incluir'
                ? 'La clave es obligatoria y debe tener hasta 255 caracteres.'
                : 'La clave debe tener hasta 255 caracteres.')
            : '',
        rol: !rol ? 'Seleccione un rol.' : ''
    };

    Object.keys(errores).forEach(function (campo) {
        $('#s' + campo).text(errores[campo]);
        $('#' + campo).toggleClass('is-invalid', Boolean(errores[campo]));
    });
    return !Object.keys(errores).some(function (campo) { return Boolean(errores[campo]); });
}

$(document).ready(function () {
    consultarUsuarios();
    cargarRolesUsuario();

    function prepararNuevoUsuario() {
        $('#formulario_usuario')[0].reset();
        $('#accionUsuario').val('incluir');
        $('#cedula').prop('readonly', false);
        $('#clave').prop('required', true);
        $('#modal1Label').text('Añadir usuario');
        $('#proceso').text('REGISTRAR');
        $('#ayudaClaveUsuario').text('');
        rolUsuarioPendiente = '';
        if (rolesUsuarioCargados) {
            $('#rol').val('');
        }
        $('#formulario_usuario .is-invalid').removeClass('is-invalid');
        $('#formulario_usuario .form-text').text('');
    }

    $('#incluir').on('click', function () {
        prepararNuevoUsuario();
        bootstrap.Modal.getOrCreateInstance(document.getElementById('modal1')).show();
    });

    $('#resultadoconsulta').on('click', '.btn-editar-usuario', function () {
        prepararNuevoUsuario();
        $('#accionUsuario').val('modificar');
        $('#cedula').val($(this).attr('data-cedula')).prop('readonly', true);
        $('#usuario').val($(this).attr('data-usuario'));
        $('#clave').val('').prop('required', false);
        $('#ayudaClaveUsuario').text('Deja este campo vacío para conservar la clave actual.');
        $('#modal1Label').text('Modificar usuario');
        $('#proceso').text('GUARDAR CAMBIOS');
        rolUsuarioPendiente = String($(this).attr('data-rol') || '');
        if (rolesUsuarioCargados) {
            $('#rol').val(rolUsuarioPendiente);
        }
        bootstrap.Modal.getOrCreateInstance(document.getElementById('modal1')).show();
    });

    $('#resultadoconsulta').on('click', '.btn-eliminar-usuario', function () {
        var cedula = $(this).attr('data-cedula');
        if (!cedula) {
            return;
        }

        Swal.fire({
            title: '¿Eliminar usuario?',
            text: 'Esta acción no se puede deshacer.',
            icon: 'warning',
            showCancelButton: true,
            confirmButtonText: 'Sí, eliminar',
            cancelButtonText: 'Cancelar'
        }).then(function (resultado) {
            if (!resultado.isConfirmed) {
                return;
            }

            var datos = new FormData();
            datos.append('accion', 'eliminar');
            datos.append('cedula', cedula);
            $.ajax({
                url: 'index.php?pagina=usuarios',
                type: 'POST',
                data: datos,
                processData: false,
                contentType: false,
                dataType: 'json'
            }).done(function (respuesta) {
                if (!respuesta.ok) {
                    muestraMensajeUsuario(respuesta.mensaje || 'No se pudo eliminar el usuario.', 'error');
                    return;
                }
                muestraMensajeUsuario(respuesta.mensaje || 'Usuario eliminado correctamente.', 'success');
                consultarUsuarios();
            }).fail(function (request) {
                muestraMensajeUsuario(
                    request.responseJSON?.mensaje || 'No se pudo eliminar el usuario.',
                    'error'
                );
            });
        });
    });

    $('#formulario_usuario').on('submit', function (evento) {
        evento.preventDefault();
        if (!validarUsuario()) {
            return;
        }

        var datos = new FormData(this);
        var accion = $('#accionUsuario').val();
        datos.set('accion', accion);
        $.ajax({
            url: 'index.php?pagina=usuarios',
            type: 'POST',
            data: datos,
            processData: false,
            contentType: false,
            dataType: 'json'
        }).done(function (respuesta) {
            if (!respuesta.ok) {
                muestraMensajeUsuario(respuesta.mensaje || 'No se pudo guardar el usuario.', 'error');
                return;
            }

            bootstrap.Modal.getOrCreateInstance(document.getElementById('modal1')).hide();
            muestraMensajeUsuario(respuesta.mensaje, 'success');
            consultarUsuarios();
            prepararNuevoUsuario();
        }).fail(function (request) {
            muestraMensajeUsuario(
                request.responseJSON?.mensaje || 'No se pudo guardar el usuario.',
                'error'
            );
        });
    });
});
