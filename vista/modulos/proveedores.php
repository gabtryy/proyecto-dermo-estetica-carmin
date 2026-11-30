<?php require_once("vista/layouts/header.php"); ?>

<div class="container py-2">
    <div class="d-flex flex-wrap align-items-center gap-2 mb-3">
        <button type="button" class="btn btn-primary shadow-sm" id="incluir">
            <i class="fas fa-user-plus me-1"></i>REGISTRAR
        </button>
        <a href="index.php?pagina=home" class="btn btn-outline-primary">
            <i class="fas fa-arrow-left me-1"></i>REGRESAR
        </a>
    </div>

    <h1 class="h3 mb-3">Proveedores</h1>

    <div class="card shadow-sm border-0">
        <div class="card-header border-bottom py-3">
            <span class="fw-semibold">Listado de proveedores</span>
        </div>
        <div class="card-body p-0">
            <div class="table-responsive">
                <table
                    class="table table-striped table-hover table-bordered align-middle mb-0"
                    id="tablausuarios"
                    aria-describedby="tabla-proveedores-desc"
                >
                    <thead>
                        <tr>
                            <th scope="col" class="text-nowrap" style="min-width: 9rem">RIF</th>
                            <th scope="col">Nombre del proveedor</th>
                            <th scope="col">Estado</th>
                            <th scope="col">Municipio</th>
                            <th scope="col">Parroquia</th>
                            <th scope="col">Teléfono</th>
                            <th scope="col">Correo</th>
                            <th scope="col" class="text-nowrap" style="width: 1%">Acciones</th>
                        </tr>
                    </thead>
                    <tbody id="resultadoconsulta">
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>

<div class="modal fade" id="modal1" tabindex="-1" aria-labelledby="modal1Label" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-scrollable">
        <div class="modal-content">
            <div class="modal-header text-bg-info">
                <h2 class="modal-title fs-5" id="modal1Label">Añadir proveedor</h2>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Cerrar"></button>
            </div>
            <div class="modal-body">
                <form method="post" id="formulario_proveedor" autocomplete="off">
                    <input type="hidden" name="accion" id="accion" value="">
                    <input type="hidden" name="idProveedor" id="idProveedor" value="">

                    <div class="row g-3 mb-3">
                        <div class="col-md-6">
                            <label class="form-label" for="rif">RIF</label>
                            <div class="input-group">
                                <select class="form-select" id="tipoRif" name="tipoRif" aria-label="Tipo de RIF" required>
                                    <option value="V">V- Venezolano</option>
                                    <option value="E">E- Extranjero</option>
                                    <option value="J" selected>J- Jurídico</option>
                                    <option value="P">P- Pasaporte</option>
                                </select>
                                <input class="form-control" type="text" id="rif" name="rif" inputmode="numeric" autocomplete="off" maxlength="10" pattern="[0-9]{8}-?[0-9]" placeholder="12345678-9" required aria-describedby="srif">
                            </div>
                            <span class="form-text text-danger" id="srif"></span>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label" for="nombreProveedor">Nombre del proveedor</label>
                            <input class="form-control" type="text" id="nombreProveedor" name="nombreProveedor" minlength="2" maxlength="100" autocomplete="off" required>
                            <span class="form-text text-danger" id="snombreProveedor"></span>
                        </div>
                    </div>

                    <div class="row g-3 mb-3">
                        <div class="col-md-4">
                            <label class="form-label" for="estadoDirProveedor">Estado</label>
                            <select class="form-select" id="estadoDirProveedor" name="estadoDirProveedor" aria-describedby="sestadoDirProveedor">
                                <option value="">Seleccione un estado</option>
                                <?php
                                $estadosProveedor = [
                                    'Amazonas', 'Anzoátegui', 'Apure', 'Aragua', 'Barinas', 'Bolívar',
                                    'Carabobo', 'Cojedes', 'Delta Amacuro', 'Distrito Capital', 'Falcón',
                                    'Guárico', 'La Guaira', 'Lara', 'Mérida', 'Miranda', 'Monagas',
                                    'Nueva Esparta', 'Portuguesa', 'Sucre', 'Táchira', 'Trujillo',
                                    'Yaracuy', 'Zulia',
                                ];
                                foreach ($estadosProveedor as $estado):
                                ?>
                                    <option value="<?php echo htmlspecialchars($estado, ENT_QUOTES, 'UTF-8'); ?>"><?php echo htmlspecialchars($estado, ENT_QUOTES, 'UTF-8'); ?></option>
                                <?php endforeach; ?>
                            </select>
                            <span class="form-text text-danger" id="sestadoDirProveedor"></span>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label" id="labelMunicipioDirProveedor" for="municipioDirProveedor">Municipio</label>
                            <input class="form-control" type="text" id="municipioDirProveedor" name="municipioDirProveedor" autocomplete="off" disabled>
                            <select class="form-select d-none" id="municipioDirProveedorSelect" name="municipioDirProveedor" disabled>
                                <option value="">Seleccione un municipio</option>
                            </select>
                            <span class="form-text text-danger" id="smunicipioDirProveedor"></span>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label" id="labelParroquiaDirProveedor" for="parroquiaDirProveedor">Parroquia</label>
                            <input class="form-control" type="text" id="parroquiaDirProveedor" name="parroquiaDirProveedor" autocomplete="off" disabled>
                            <select class="form-select d-none" id="parroquiaDirProveedorSelect" name="parroquiaDirProveedor" disabled>
                                <option value="">Seleccione una parroquia</option>
                            </select>
                            <span class="form-text text-danger" id="sparroquiaDirProveedor"></span>
                        </div>
                        <div class="col-12">
                            <span class="form-text">Elige primero un municipio para cargar sus parroquias. Si un municipio no tiene parroquias en el catálogo, podrás ingresarla manualmente.</span>
                        </div>
                    </div>

                    <div class="row g-3 mb-3">
                        <div class="col-md-6">
                            <label class="form-label" for="telefono">Teléfono</label>
                            <div class="input-group">
                                <select class="form-select telefono-prefijo" id="prefijoTelefono" aria-label="Prefijo telefónico">
                                    <option value="0412">0412</option>
                                    <option value="0413">0413</option>
                                    <option value="0414" selected>0414</option>
                                    <option value="0416">0416</option>
                                    <option value="0424">0424</option>
                                    <option value="0426">0426</option>
                                </select>
                                <input class="form-control telefono-numero" type="tel" id="telefono" name="telefono" inputmode="numeric" autocomplete="off" maxlength="7" pattern="[0-9]{7}" placeholder="1234567" aria-describedby="stelefono" required>
                            </div>
                            <input type="hidden" id="telefonoOriginal" value="">
                            <span class="form-text text-danger" id="stelefono"></span>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label" for="correo">Correo</label>
                            <input class="form-control" type="email" id="correo" name="correo" maxlength="254" autocomplete="off" required>
                            <span class="form-text text-danger" id="scorreo"></span>
                        </div>
                    </div>
                </form>
            </div>
            <div class="modal-footer bg-light">
                <button type="button" class="btn btn-outline-primary" data-bs-dismiss="modal">Cerrar</button>
                <button class="btn btn-primary" type="submit" form="formulario_proveedor" id="proceso">REGISTRAR</button>
            </div>
        </div>
    </div>
</div>

<?php require_once("vista/layouts/footer.php"); ?>
