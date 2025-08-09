<%--
  Created by IntelliJ IDEA.
  User: DarwinRuiz
  Date: 8/1/2025
  Time: 10:14 PM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<div class="container mt-4">
  <div class="card shadow-lg">
    <div class="card-header bg-primary text-white">
      <h4 class="mb-0">Formulario de Profesor</h4>
    </div>
    <div class="card-body">

      <form method="post" action="" class="row g-3">
        <c:if test="${profesor != null}">
          <input type="hidden" name="id" value="${profesor.id}" />
        </c:if>

        <div class="col-md-6">
          <label class="form-label">Nombre:</label>
          <input type="text" name="nombre" class="form-control" required
                 value="${profesor != null ? profesor.nombre : ''}" />
        </div>

        <div class="col-md-6">
          <label class="form-label">Email:</label>
          <input type="email" name="email" class="form-control" required
                 value="${profesor != null ? profesor.email : ''}" />
        </div>

        <div class="col-md-6">
          <label class="form-label">Género:</label><br />
          <div class="form-check form-check-inline">
            <input class="form-check-input" type="radio" name="genero" value="Femenino"
                   <c:if test="${profesor.genero == 'Femenino'}">checked</c:if> />
            <label class="form-check-label">Femenino</label>
          </div>
          <div class="form-check form-check-inline">
            <input class="form-check-input" type="radio" name="genero" value="Masculino"
                   <c:if test="${profesor.genero == 'Masculino'}">checked</c:if> />
            <label class="form-check-label">Masculino</label>
          </div>
        </div>

        <div class="col-md-6">
          <label class="form-label">Tiempo completo:</label><br />
          <div class="form-check form-switch">
            <input class="form-check-input" type="checkbox" name="tiempoCompleto"
                   <c:if test="${profesor.tiempoCompleto}">checked</c:if> />
            <label class="form-check-label">Sí</label>
          </div>
        </div>

        <div class="col-md-6">
          <label class="form-label">Especialidad:</label>
          <select name="especialidad" class="form-select">
            <c:forEach var="esp" items="${['Matemática','Física','Informática','Química']}">
              <option value="${esp}" <c:if test="${profesor.especialidad == esp}">selected</c:if>>${esp}</option>
            </c:forEach>
          </select>
        </div>

        <div class="col-md-6">
          <label class="form-label">Cursos asignados:</label>
          <select name="cursos" class="form-select" multiple size="4">
            <c:forEach var="curso" items="${['Álgebra','Programación','Estadística','Bases de Datos']}">
              <option value="${curso}"
                      <c:if test="${profesor.cursosAsignados != null && profesor.cursosAsignados.contains(curso)}">selected</c:if>>
                  ${curso}
              </option>
            </c:forEach>
          </select>
        </div>

        <div class="col-md-12">
          <label class="form-label">Observaciones:</label>
          <textarea name="observaciones" class="form-control" rows="3">${profesor != null ? profesor.observaciones : ''}</textarea>
        </div>

        <div class="col-md-6">
          <label class="form-label">Fecha de ingreso:</label>
          <input type="date" name="fechaIngreso" class="form-control"
                 value="${profesor != null ? profesor.fechaIngreso : ''}" />
        </div>

        <div class="col-12 text-end mt-3">
          <button type="submit" class="btn btn-success">Guardar</button>
          <a href="?accion=listar" class="btn btn-secondary">Cancelar</a>
        </div>
      </form>

    </div>
  </div>
</div>