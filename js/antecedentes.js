function enviaAjax({datos, done, fail, always, url = 'index.php?pagina=antecedentes', type = 'POST', dataType = 'json'}) {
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

function consultar() {
    var datos = new FormData();
    datos.append('accion', 'consultar');
    enviaAjax({
        datos: datos,
        done: function(resp) {
            if (!resp?.ok) return;
            renderTabla(resp.data || []);
        }
    });
}

function cargarClientes() {
    var datos = new FormData();
    datos.append('accion', 'clientes');
    enviaAjax({
        datos: datos,
        done: function(resp) {
            if (!resp?.ok) return;
            var $select = $('#cedulaCliente');
            $select.empty();
            $select.append('<option value="">Seleccione un cliente</option>');
            (resp.data || []).forEach(function(item) {
                $select.append('<option value="' + (item.cedulaCliente || '') + '">' + (item.nombreCliente || item.cedulaCliente) + '</option>');
            });
        }
    });
}

function cargarTiposAntecedentes() {
    var datos = new FormData();
    datos.append('accion', 'tipos_antecedentes');
    enviaAjax({
        datos: datos,
        done: function(resp) {
            if (!resp?.ok) return;
            renderTiposAntecedentes(resp.data || []);
        }
    });
}

function renderTiposAntecedentes(lista) {
    var $contenedor = $('#listaTiposAntecedentes');
    $contenedor.empty();
    if (!lista.length) {
        $contenedor.append('<div class="text-muted">No hay categorías clínicas registradas.</div>');
        return;
    }

    lista.forEach(function(item) {
        var id = item.id_tipo_antecedente || '';
        var nombre = item.nom_tipo_antecedente || '';

        var html = `
            <div class="border rounded p-2 mb-2 bg-white">
                <div class="d-flex align-items-center justify-content-between gap-2 mb-2">
                    <label class="d-flex align-items-center gap-2 mb-0">
                        <input type="checkbox" class="form-check-input tipo-check" value="${id}">
                        <span class="fw-semibold">${nombre}</span>
                    </label>
                </div>
                <textarea class="form-control descripcion-tipo" data-id="${id}" rows="2" placeholder="Descripción del antecedente para ${nombre}"></textarea>
            </div>
        `;

        $contenedor.append(html);
    });
}

function resetChecklist() {
    $('#formulario_antecedente')[0].reset();
    $('#listaTiposAntecedentes .tipo-check').prop('checked', false);
    $('#listaTiposAntecedentes .descripcion-tipo').val('');
    $('#cedulaCliente').val('');
    $('#accion').val('');
    $('#id_antecedente').val('');
}

function cargarAntecedentesCliente(cedulaCliente) {
    var datos = new FormData();
    datos.append('accion', 'antecedentesCliente');
    datos.append('cedulaCliente', cedulaCliente);
    enviaAjax({
        datos: datos,
        done: function(resp) {
            if (!resp?.ok) return;
            $('.tipo-check').prop('checked', false);
            $('.descripcion-tipo').val('');

            (resp.data || []).forEach(function(item) {
                var tipoId = item.id_tipo_antecedente;
                $('.tipo-check[value="' + tipoId + '"]').prop('checked', true);
                $('.descripcion-tipo[data-id="' + tipoId + '"]').val(item.descripcion_antecedente || '');
            });
        },
        fail: function(xhr) {
            var mensaje = xhr.responseJSON && xhr.responseJSON.mensaje
                ? xhr.responseJSON.mensaje
                : 'No se pudo cargar la información clínica del cliente.';
            Swal.fire('Error', mensaje, 'error');
        }
    });
}

function renderTabla(lista) {
    var $tbody = $('#resultadoconsulta');
    $tbody.empty();

    if (!lista.length) {
        $tbody.append('<tr><td colspan="3" class="text-center text-muted">Sin registros</td></tr>');
        return;
    }

    lista.forEach(function(item) {
        var $ver = $('<button type="button" title="Ver ficha clínica" aria-label="Ver ficha clínica">')
            .attr({
                'data-cedula-cliente': item.cedulaCliente,
                'data-nombre-cliente': item.nombreCliente || item.cedulaCliente
            })
            .addClass('btn btn-sm btn-outline-primary btn-ver-detalle me-1')
            .append('<i class="fas fa-eye"></i>');
        var $editar = $('<button type="button" title="Modificar ficha clínica">')
            .attr('data-cedula-cliente', item.cedulaCliente)
            .addClass('btn btn-sm btn-purple btn-editar')
            .append('<i class="fas fa-edit"></i>');
        var $eliminar = $('<button type="button" title="Eliminar ficha clínica">')
            .attr('data-cedula-cliente', item.cedulaCliente)
            .addClass('btn btn-sm btn-danger btn-eliminar-cliente')
            .append('<i class="fas fa-trash-alt"></i>');
        $tbody.append($('<tr>')
            .append($('<td>').text(item.nombreCliente || item.cedulaCliente))
            .append($('<td>').text(item.enfermedades || ''))
            .append($('<td>').addClass('text-nowrap').append($ver, $editar, ' ', $eliminar)));
    });
}

function renderDetalleAntecedentes(lista) {
    var $contenedor = $('#detalleAntecedentes').empty();
    if (!lista.length) {
        $contenedor.append(
            $('<div>').addClass('text-muted').text('No hay información clínica registrada para este cliente.')
        );
        return;
    }

    lista.forEach(function(item) {
        var $detalle = $('<div>').addClass('border rounded p-3 mb-2 bg-light');
        $detalle.append(
            $('<h3>').addClass('h6 fw-semibold mb-2').text(item.nom_tipo_antecedente || 'Antecedente')
        );
        $detalle.append(
            $('<p>').addClass('mb-0 text-break')
                .css('white-space', 'pre-wrap')
                .text(item.descripcion_antecedente || 'Sin descripción registrada.')
        );
        $contenedor.append($detalle);
    });
}

$(document).ready(function () {
    cargarClientes();
    cargarTiposAntecedentes();
    consultar();

    $('#incluir').on('click', function () {
        $('#proceso').text('REGISTRAR');
        $('#accion').val('incluir');
        $('#id_antecedente').val('');
        resetChecklist();
        var $modal = $('#modal1');
        if (!$modal.length || typeof bootstrap === 'undefined' || !bootstrap.Modal) {
            return;
        }
        bootstrap.Modal.getOrCreateInstance($modal[0]).show();
    });

    $('#resultadoconsulta').on('click', '.btn-eliminar-cliente', function () {
        var cedulaCliente = $(this).attr('data-cedula-cliente');
        if (!cedulaCliente) return;

        Swal.fire({
            title: '¿Eliminar la ficha clínica?',
            text: 'Se eliminará toda la ficha clínica de este cliente. Esta acción no se puede deshacer.',
            icon: 'warning',
            showCancelButton: true,
            confirmButtonText: 'Sí, eliminar',
            cancelButtonText: 'Cancelar'
        }).then((result) => {
            if (result.isConfirmed) {
                var datos = new FormData();
                datos.append('accion', 'eliminarCliente');
                datos.append('cedulaCliente', cedulaCliente);

                enviaAjax({
                    datos: datos,
                    done: function(resp) {
                        if (resp?.ok) {
                            Swal.fire('Eliminada', resp.mensaje || 'Ficha clínica eliminada.', 'success');
                            consultar();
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

    $('#resultadoconsulta').on('click', '.btn-ver-detalle', function () {
        var cedulaCliente = $(this).attr('data-cedula-cliente');
        if (!cedulaCliente) return;

        $('#detalleNombreCliente').text($(this).attr('data-nombre-cliente') || cedulaCliente);
        $('#detalleAntecedentes').empty().append(
            $('<div>').addClass('text-muted').text('Cargando información clínica...')
        );
        bootstrap.Modal.getOrCreateInstance(
            document.getElementById('modalDetalleAntecedente')
        ).show();

        var datos = new FormData();
        datos.append('accion', 'antecedentesCliente');
        datos.append('cedulaCliente', cedulaCliente);
        enviaAjax({
            datos: datos,
            done: function(resp) {
                if (!resp?.ok) {
                    $('#detalleAntecedentes').empty().append(
                        $('<div>').addClass('alert alert-danger').text(
                            resp?.mensaje || 'No se pudo cargar la información clínica del cliente.'
                        )
                    );
                    return;
                }
                renderDetalleAntecedentes(resp.data || []);
            },
            fail: function(xhr) {
                var mensaje = xhr.responseJSON && xhr.responseJSON.mensaje
                    ? xhr.responseJSON.mensaje
                    : 'No se pudo cargar la información clínica del cliente.';
                $('#detalleAntecedentes').empty().append(
                    $('<div>').addClass('alert alert-danger').text(mensaje)
                );
            }
        });
    });

    $('#resultadoconsulta').on('click', '.btn-editar', function () {
        var idAntecedente = $(this).data('idAntecedente') || $(this).attr('data-id-antecedente');
        var cedulaCliente = $(this).data('cedulaCliente') || $(this).attr('data-cedula-cliente');
        if (!cedulaCliente) return;

        $('#proceso').text('MODIFICAR');
        $('#accion').val('modificar');
        $('#id_antecedente').val(idAntecedente || '');
        $('#cedulaCliente').val(cedulaCliente);
        cargarAntecedentesCliente(cedulaCliente);

        var $modal = $('#modal1');
        if ($modal.length && typeof bootstrap !== 'undefined' && bootstrap.Modal) {
            bootstrap.Modal.getOrCreateInstance($modal[0]).show();
        }
    });

    $('#formulario_antecedente').on('submit', function (e) {
        e.preventDefault();
        var form = this;
        var cedulaCliente = $('#cedulaCliente').val();

        if (!cedulaCliente) {
            Swal.fire({
                icon: 'error',
                title: 'Error',
                text: 'Debe seleccionar un cliente.',
                confirmButtonText: 'Aceptar'
            });
            return;
        }

        var tipos = [];
        var descripciones = [];
        $('.tipo-check:checked').each(function () {
            var tipo = $(this).val();
            var descripcion = $('.descripcion-tipo[data-id="' + tipo + '"]').val() || '';
            tipos.push(tipo);
            descripciones.push(descripcion);
        });

        if (!tipos.length) {
            Swal.fire({
                icon: 'error',
                title: 'Error',
                text: 'Debe seleccionar al menos un tipo de antecedente.',
                confirmButtonText: 'Aceptar'
            });
            return;
        }

        var datos = new FormData(form);
        datos.delete('id_tipo_antecedente[]');
        datos.delete('descripcion_antecedente[]');
        datos.append('cedulaCliente', cedulaCliente);
        datos.append('accion', $('#accion').val() || 'incluir');

        tipos.forEach(function (tipo) {
            datos.append('id_tipo_antecedente[]', tipo);
        });

        descripciones.forEach(function (descripcion) {
            datos.append('descripcion_antecedente[]', descripcion);
        });

        enviaAjax({
            datos: datos,
            done: function (resp) {
                if (!resp || !resp.ok) {
                    Swal.fire('Error', (resp && resp.mensaje) || 'No se pudo guardar.', 'error');
                    return;
                }
                Swal.fire({
                    icon: 'success',
                    title: '¡Éxito!',
                    text: resp.mensaje || 'Ficha clínica guardada correctamente.',
                    confirmButtonText: 'Aceptar'
                });
                bootstrap.Modal.getOrCreateInstance(document.getElementById('modal1')).hide();
                form.reset();
                consultar();
            },
            fail: function (xhr) {
                var msg = 'Error al guardar la ficha clínica.';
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
});
