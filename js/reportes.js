$(function () {
    function actualizarColumnasReporte() {
        var tipo = $('#tipoReporte').val();
        $('.campo-reporte').each(function () {
            var visible = $(this).data('tipo') === tipo;
            $(this).toggleClass('d-none', !visible)
                .find('input[type="checkbox"]').prop('disabled', !visible);
        });
    }

    $('#tipoReporte').on('change', actualizarColumnasReporte);
    actualizarColumnasReporte();
});
