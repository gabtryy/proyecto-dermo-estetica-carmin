// Función centralizada para enviar AJAX 
var tablaEsteticistas = null;

function enviaAjaxEst({datos, done, fail, always, url = 'index.php?pagina=esteticistas', type = 'POST', dataType = 'json'}) {
    $.ajax({
        url: url,
        type: type,
        data: datos,
        processData: false,
        contentType: false,
        dataType: dataType
    })
    .done(done || function(){})
    .fail(fail || function(){})
    .always(always || function(){});
}

function consultarEst() {
    var datos = new FormData();
    datos.append('accion', 'consultar');
    enviaAjaxEst({
        datos: datos,
        done: function (resp) {
            if (!resp?.ok) return;
            renderTablaEst(resp.data || []);
        }
    });
}

function cargarEspecialidades(selectedId) {
    var datos = new FormData();
    datos.append('accion', 'especialidades');
    enviaAjaxEst({
        datos: datos,
        done: function (resp) {
            if (!resp?.ok) return;
            var $sel = $('#especialidad');
            $sel.empty();
            $sel.append('<option value="">-- Seleccione --</option>');
            (resp.data || []).forEach(function (it) {
                var opt = '<option value="' + (it.idEspecialidad || '') + '">' + (it.nombreEspecialidad || '') + '</option>';
                $sel.append(opt);
            });
            if (selectedId) $sel.val(selectedId);
        }
    });
}

function renderTablaEst(lista) {
    if (!tablaEsteticistas) return;
    tablaEsteticistas.clear();
    lista.forEach(function (item) {
        var cedula = escaparHtmlEst(item.cedula_esteticista);
        var especialidadId = escaparHtmlEst(item.id_especialidad);
        var acciones = ''
            + '<button class="btn btn-sm btn-purple me-1 btn-editar" title="Modificar" data-cedula="' + cedula + '" data-especialidad-id="' + especialidadId + '"><i class="fas fa-edit"></i></button>'
            + '<button class="btn btn-sm btn-danger btn-eliminar" title="Eliminar" data-cedula="' + cedula + '"><i class="fas fa-trash-alt"></i></button>';

        tablaEsteticistas.row.add([
            escaparHtmlEst(item.cedula_esteticista),
            escaparHtmlEst(item.nombre_esteticista),
            escaparHtmlEst(item.telefono_esteticista),
            escaparHtmlEst(item.correo),
            escaparHtmlEst(item.fecha_nacimiento),
            escaparHtmlEst(item.especialidad),
            acciones
        ]);
    });
    tablaEsteticistas.draw();
}

function escaparHtmlEst(valor) {
    return String(valor == null ? '' : valor).replace(/[&<>"']/g, function (caracter) {
        return {
            '&': '&amp;',
            '<': '&lt;',
            '>': '&gt;',
            '"': '&quot;',
            "'": '&#39;'
        }[caracter];
    });
}

function obtenerErroresEsteticista(telefono) {
    var campos = {
        cedula: $('#cedula').val().trim(),
        nombres: $('#nombres').val().trim(),
        correo: $('#correo').val().trim(),
        fechaNacimiento: $('#fechaNacimiento').val().trim(),
        especialidad: $('#especialidad').val(),
        telefono: telefono.trim()
    };
    var errores = {
        cedula: '',
        nombres: '',
        telefono: '',
        correo: '',
        fechaNacimiento: '',
        especialidad: ''
    };

    if (!/^\d{6,12}$/.test(campos.cedula)) {
        errores.cedula = 'La cédula debe tener entre 6 y 12 dígitos.';
    }
    var longitudNombre = Array.from(campos.nombres).length;
    if (
        longitudNombre < 1 ||
        longitudNombre > 100 ||
        !/^[\p{L}\s'-]+$/u.test(campos.nombres)
    ) {
        errores.nombres = 'Use entre 1 y 100 caracteres: solo letras, espacios, apóstrofes o guiones.';
    }
    if (!campos.telefono) {
        errores.telefono = 'El teléfono es obligatorio.';
    } else if (
        campos.telefono.length > 20 ||
        !/^(?:04(?:12|13|14|16|24|26)\d{7}|\+?58\d{10}|\d{7,15})$/.test(campos.telefono)
    ) {
        errores.telefono = 'Ingrese un teléfono válido con prefijo móvil venezolano.';
    }
    if (!campos.correo) {
        errores.correo = 'El correo electrónico es obligatorio.';
    } else if (
        Array.from(campos.correo).length > 100 ||
        document.getElementById('correo').validity.typeMismatch ||
        !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(campos.correo)
    ) {
        errores.correo = 'Ingrese un correo electrónico válido de hasta 100 caracteres.';
    }
    if (!campos.fechaNacimiento) {
        errores.fechaNacimiento = 'La fecha de nacimiento es obligatoria.';
    } else if (!/^\d{4}-\d{2}-\d{2}$/.test(campos.fechaNacimiento)) {
        errores.fechaNacimiento = 'Ingrese una fecha de nacimiento válida.';
    } else {
        var partesFecha = campos.fechaNacimiento.split('-').map(Number);
        var fecha = new Date(partesFecha[0], partesFecha[1] - 1, partesFecha[2]);
        if (
            fecha.getFullYear() !== partesFecha[0] ||
            fecha.getMonth() !== partesFecha[1] - 1 ||
            fecha.getDate() !== partesFecha[2]
        ) {
            errores.fechaNacimiento = 'Ingrese una fecha de nacimiento válida.';
        } else {
            var hoy = new Date();
            hoy.setHours(0, 0, 0, 0);
            var edad = hoy.getFullYear() - fecha.getFullYear();
            var antesDelCumpleanos = hoy.getMonth() < fecha.getMonth()
                || (hoy.getMonth() === fecha.getMonth() && hoy.getDate() < fecha.getDate());
            if (antesDelCumpleanos) {
                edad--;
            }
            if (edad < 18 || edad > 70) {
                errores.fechaNacimiento = 'La edad de la esteticista debe estar entre 18 y 70 años.';
            }
        }
    }
    if (!campos.especialidad || !/^[1-9]\d*$/.test(campos.especialidad)) {
        errores.especialidad = 'Seleccione una especialidad válida.';
    }

    return errores;
}

function mostrarErrorEsteticista(campo, error) {
    $('#s' + campo).text(error || '');
    $('#' + campo).toggleClass('is-invalid', Boolean(error));
}

function validarCampoEsteticista(campo) {
    var telefono = obtenerTelefono('prefijoTelefono', 'telefono', 'telefonoOriginal');
    var errores = obtenerErroresEsteticista(telefono === null ? 'invalido' : telefono);
    mostrarErrorEsteticista(campo, errores[campo]);
    return !errores[campo];
}

function validarFormularioEsteticista(telefono) {
    var errores = obtenerErroresEsteticista(telefono);
    Object.keys(errores).forEach(function (campo) {
        mostrarErrorEsteticista(campo, errores[campo]);
    });
    var primerCampoInvalido = Object.keys(errores).find(function (campo) {
        return errores[campo] !== '';
    });
    if (primerCampoInvalido) {
        $('#' + primerCampoInvalido).trigger('focus');
        return false;
    }
    return true;
}

$(document).ready(function () {
    tablaEsteticistas = $('#tablausuarios').DataTable({
        pageLength: 10,
        lengthMenu: [5, 10, 25, 50],
        order: [[1, 'asc']],
        columnDefs: [{
            targets: 6,
            className: 'text-nowrap text-center',
            orderable: false,
            searchable: false
        }],
        language: {
            emptyTable: 'Sin registros',
            info: 'Mostrando _START_ a _END_ de _TOTAL_ esteticistas',
            infoEmpty: 'Mostrando 0 a 0 de 0 esteticistas',
            infoFiltered: '(filtrado de _MAX_ esteticistas)',
            lengthMenu: 'Mostrar _MENU_ esteticistas',
            loadingRecords: 'Cargando...',
            processing: 'Procesando...',
            search: 'Buscar:',
            zeroRecords: 'No se encontraron esteticistas',
            paginate: {
                first: 'Primero',
                last: 'Último',
                next: 'Siguiente',
                previous: 'Anterior'
            }
        }
    });

    function filtrarEntradaEsteticista(input) {
        var posicion = input.selectionStart;
        var antesDelCursor = input.value.slice(0, posicion);
        var valor = input.value;
        var limpio;
        var antesLimpio;

        if (input.id === 'cedula') {
            limpio = valor.replace(/\D/g, '').slice(0, 12);
            antesLimpio = antesDelCursor.replace(/\D/g, '').slice(0, 12);
        } else {
            limpio = Array.from(valor.replace(/[^\p{L}\s'-]/gu, '')).slice(0, 100).join('');
            antesLimpio = Array.from(antesDelCursor.replace(/[^\p{L}\s'-]/gu, '')).slice(0, 100).join('');
        }

        if (input.value !== limpio) {
            input.value = limpio;
            var nuevaPosicion = Math.min(antesLimpio.length, limpio.length);
            input.setSelectionRange(nuevaPosicion, nuevaPosicion);
        }
    }

    $('#formulario_esteticista').on('input change blur', 'input, select', function () {
        if (this.id === 'cedula' || this.id === 'nombres') {
            filtrarEntradaEsteticista(this);
        }
        if (this.id === 'prefijoTelefono') {
            validarCampoEsteticista('telefono');
        } else if (['cedula', 'nombres', 'telefono', 'correo', 'fechaNacimiento', 'especialidad'].indexOf(this.id) !== -1) {
            validarCampoEsteticista(this.id);
        }
    });

    document.getElementById('modal1').addEventListener('hidden.bs.modal', function () {
        $('#formulario_esteticista .is-invalid').removeClass('is-invalid');
        $('#scedula, #snombres, #stelefono, #scorreo, #sfechaNacimiento, #sespecialidad').text('');
    });

    // Delegación para botón eliminar
    $('#resultadoconsulta').on('click', '.btn-eliminar', function () {
        var cedula = $(this).data('cedula');
        if (!cedula) return;

        Swal.fire({
            title: '¿Eliminar esteticista?',
            text: 'Esta acción no se puede deshacer.',
            icon: 'warning',
            showCancelButton: true,
            confirmButtonText: 'Sí, eliminar',
            cancelButtonText: 'Cancelar'
        }).then((result) => {
            if (result.isConfirmed) {
                var datos = new FormData();
                datos.append('accion', 'eliminar');
                datos.append('cedula', cedula);

                enviaAjaxEst({
                    datos: datos,
                    done: function (resp) {
                        if (resp?.ok) {
                            Swal.fire('Eliminado', resp.mensaje || 'Esteticista eliminado.', 'success');
                            consultarEst();
                        } else {
                            Swal.fire('Error', resp?.mensaje || 'No se pudo eliminar.', 'error');
                        }
                    },
                    fail: function () {
                        Swal.fire('Error', 'No se pudo comunicarse con el servidor.', 'error');
                    }
                });
            }
        });
    });

    // Delegación para botón editar
    $('#resultadoconsulta').on('click', '.btn-editar', function () {
        var cedula = $(this).data('cedula');
        if (!cedula) return;

        var $fila = $(this).closest('tr');
        var nombre = $fila.find('td').eq(1).text();
        var telefono = $fila.find('td').eq(2).text();
        var correo = $fila.find('td').eq(3).text();
        var fecha = $fila.find('td').eq(4).text();
        var espId = $(this).attr('data-especialidad-id') || '';

        $('#cedula').val(cedula).prop('readonly', true);
        $('#nombres').val(nombre);
        cargarTelefono('prefijoTelefono', 'telefono', 'telefonoOriginal', telefono);
        $('#correo').val(correo);
        $('#fechaNacimiento').val(fecha);

        // cargar especialidades y seleccionar la correspondiente
        $('#especialidad').empty().append('<option value="">Cargando...</option>');
        cargarEspecialidades(espId);

        $('#proceso').text('MODIFICAR');
        $('#accion').val('modificar');
        var $modal = $('#modal1');
        if ($modal.length && typeof bootstrap !== 'undefined' && bootstrap.Modal) {
            bootstrap.Modal.getOrCreateInstance($modal[0]).show();
        }
    });

    // Botón Incluir (Abrir modal)
    $('#incluir').on('click', function () {
        $('#proceso').text('REGISTRAR');
        $('#accion').val('incluir');
        var $modal = $('#modal1');
        // resetear formulario y permitir editar cédula
        $('#formulario_esteticista')[0].reset();
        $('#formulario_esteticista .is-invalid').removeClass('is-invalid');
        $('#scedula, #snombres, #stelefono, #scorreo, #sfechaNacimiento, #sespecialidad').text('');
        $('#cedula').prop('readonly', false);
        $('#telefonoOriginal').val('');
        $('#prefijoTelefono').val('0414');
        $('#especialidad').empty().append('<option value="">Cargando...</option>');
        cargarEspecialidades();
        if (!$modal.length || typeof bootstrap === 'undefined' || !bootstrap.Modal) {
            return;
        }
        bootstrap.Modal.getOrCreateInstance($modal[0]).show();
    });

    // Submit del formulario
    $('#formulario_esteticista').on('submit', function (e) {
        e.preventDefault();
        var form = this;
        var telefono = obtenerTelefono('prefijoTelefono', 'telefono', 'telefonoOriginal');
        if (telefono === null) {
            $('#stelefono').text('Ingresa 7 dígitos después del prefijo seleccionado.');
            $('#telefono').addClass('is-invalid');
            $('#telefono').trigger('focus');
            return;
        }
        if (!validarFormularioEsteticista(telefono)) return;

        var datos = new FormData(form);
        datos.set('telefono', telefono);

        var vacio = true;
        for (var pair of datos.entries()) {
            var key = pair[0];
            var value = pair[1];
            if (key !== 'accion' && key !== 'proceso' && value && value.toString().trim() !== '') {
                vacio = false;
                break;
            }
        }
        if (vacio) {
            Swal.fire({
                icon: 'error',
                title: 'Error',
                text: 'El formulario está vacío. Por favor, complete al menos un campo.',
                confirmButtonText: 'Aceptar'
            });
            return;
        }

        enviaAjaxEst({
            datos: datos,
            done: function (resp) {
                if (!resp || !resp.ok) {
                    alert((resp && resp.mensaje) || 'No se pudo guardar.');
                    return;
                }
                Swal.fire({
                    icon: 'success',
                    title: '¡Éxito!',
                    text: resp.mensaje || 'Esteticista guardado correctamente.',
                    confirmButtonText: 'Aceptar'
                });
                bootstrap.Modal.getOrCreateInstance(document.getElementById('modal1')).hide();
                form.reset();
                consultarEst();
            },
            fail: function (xhr) {
                console.log('Respuesta AJAX fallida:', xhr.responseText);
                var msg = 'Error al guardar esteticista.';
                if (xhr.responseJSON && xhr.responseJSON.mensaje) {
                    msg = xhr.responseJSON.mensaje;
                } else if (xhr.responseText) {
                    try {
                        var json = JSON.parse(xhr.responseText);
                        if (json.mensaje) msg = json.mensaje;
                    } catch (e) {}
                }
                Swal.fire({
                    icon: 'error',
                    title: 'Error',
                    text: msg,
                    confirmButtonText: 'Aceptar'
                });
            }
        });
    });

    consultarEst();
});