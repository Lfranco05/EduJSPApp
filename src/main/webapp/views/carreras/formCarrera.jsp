<%--
  Created by IntelliJ IDEA.
  User: luisa
  Date: 8/08/2025
  Time: 18:45
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="/templates/head.jsp" />
<jsp:include page="/templates/menu.jsp" />

<div class="container mt-5">
    <div class="card shadow-sm">
        <div class="card-header bg-primary text-white">
            <h3 class="mb-0">
                <c:choose>
                    <c:when test="${carrera != null}">Editar Carrera</c:when>
                    <c:otherwise>Registrar Nueva Carrera</c:otherwise>
                </c:choose>
            </h3>
        </div>
        <div class="card-body">
            <form method="post" action="${pageContext.request.contextPath}/carreras" class="row g-3 needs-validation" novalidate>
                <c:if test="${carrera != null}">
                    <input type="hidden" name="id" value="${carrera.id}" />
                </c:if>

                <div class="col-md-6">
                    <label for="nombre" class="form-label fw-semibold">Nombre de la Carrera</label>
                    <input type="text" id="nombre" name="nombre" class="form-control" required value="${carrera.nombre}">
                    <div class="invalid-feedback">Por favor, ingrese el nombre de la carrera.</div>
                </div>

                <div class="col-md-6">
                    <label for="codigo" class="form-label fw-semibold">Código</label>
                    <input type="text" id="codigo" name="codigo" class="form-control" required value="${carrera.codigo}">
                    <div class="invalid-feedback">Ingrese el código de la carrera.</div>
                </div>

                <div class="col-md-6">
                    <label for="facultad" class="form-label fw-semibold">Facultad</label>
                    <select id="facultad" name="facultad" class="form-select" required>
                        <option value="" disabled ${carrera.facultad == null ? "selected" : ""}>Seleccione...</option>
                        <option value="Ingeniería" ${carrera.facultad == 'Ingeniería' ? 'selected' : ''}>Ingeniería</option>
                        <option value="Arquitectura" ${carrera.facultad == 'Arquitectura' ? 'selected' : ''}>Arquitectura</option>
                        <option value="Administración" ${carrera.facultad == 'Administración' ? 'selected' : ''}>Administración</option>
                    </select>
                    <div class="invalid-feedback">Seleccione una facultad.</div>
                </div>

                <div class="col-md-6">
                    <label for="nivel" class="form-label fw-semibold">Nivel Académico</label>
                    <select id="nivel" name="nivel" class="form-select" required>
                        <option value="" disabled ${carrera.nivel == null ? "selected" : ""}>Seleccione...</option>
                        <option value="Técnico" ${carrera.nivel == 'Técnico' ? 'selected' : ''}>Técnico</option>
                        <option value="Licenciatura" ${carrera.nivel == 'Licenciatura' ? 'selected' : ''}>Licenciatura</option>
                        <option value="Maestría" ${carrera.nivel == 'Maestría' ? 'selected' : ''}>Maestría</option>
                    </select>
                    <div class="invalid-feedback">Seleccione el nivel académico.</div>
                </div>

                <div class="col-md-6">
                    <label class="form-label fw-semibold">Modalidades</label><br>
                    <c:set var="mods" value="${carrera.modalidades}" />
                    <div class="form-check form-check-inline">
                        <input type="checkbox" id="modPresencial" name="modalidades" value="Presencial"
                               class="form-check-input"
                               <c:if test="${mods != null and mods.contains('Presencial')}">checked</c:if>>
                        <label for="modPresencial" class="form-check-label">Presencial</label>
                    </div>
                    <div class="form-check form-check-inline">
                        <input type="checkbox" id="modVirtual" name="modalidades" value="Virtual"
                               class="form-check-input"
                               <c:if test="${mods != null and mods.contains('Virtual')}">checked</c:if>>
                        <label for="modVirtual" class="form-check-label">Virtual</label>
                    </div>
                    <div class="form-check form-check-inline">
                        <input type="checkbox" id="modSemipresencial" name="modalidades" value="Semipresencial"
                               class="form-check-input"
                               <c:if test="${mods != null and mods.contains('Semipresencial')}">checked</c:if>>
                        <label for="modSemipresencial" class="form-check-label">Semipresencial</label>
                    </div>
                </div>

                <div class="col-md-6 d-flex align-items-center">
                    <div class="form-check mt-4">
                        <input type="checkbox" id="estadoActiva" name="estadoActiva" value="true"
                               class="form-check-input"
                               <c:if test="${carrera != null and carrera.estadoActiva}">checked</c:if>>
                        <label for="estadoActiva" class="form-check-label fw-semibold">Activa</label>
                    </div>
                </div>

                <div class="col-12">
                    <label for="descripcion" class="form-label fw-semibold">Descripción</label>
                    <textarea id="descripcion" name="descripcion" class="form-control" rows="4">${carrera.descripcion}</textarea>
                </div>

                <div class="col-12 d-flex justify-content-between">
                    <button type="submit" class="btn btn-primary px-4">Guardar</button>
                    <a href="${pageContext.request.contextPath}/carreras" class="btn btn-secondary px-4">Cancelar</a>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    // Bootstrap 5 form validation (optional)
    (() => {
        'use strict'
        const forms = document.querySelectorAll('.needs-validation')
        Array.from(forms).forEach(form => {
            form.addEventListener('submit', event => {
                if (!form.checkValidity()) {
                    event.preventDefault()
                    event.stopPropagation()
                }
                form.classList.add('was-validated')
            }, false)
        })
    })();
</script>

<jsp:include page="/templates/footer.jsp" />