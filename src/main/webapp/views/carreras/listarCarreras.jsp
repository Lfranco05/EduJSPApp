<%--
  Created by IntelliJ IDEA.
  User: luisa
  Date: 8/08/2025
  Time: 18:46
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<jsp:include page="/templates/head.jsp" />
<jsp:include page="/templates/menu.jsp" />

<div class="container mt-5">
  <div class="d-flex justify-content-between align-items-center mb-4">
    <h2 class="text-primary fw-bold">Listado de Carreras</h2>
    <a href="${pageContext.request.contextPath}/carreras?accion=nuevo" class="btn btn-success px-4">
      <i class="bi bi-plus-circle"></i> Nueva Carrera
    </a>
  </div>

  <div class="table-responsive shadow-sm rounded">
    <table class="table table-striped table-hover align-middle mb-0">
      <thead class="table-primary">
      <tr>
        <th>ID</th>
        <th>Nombre</th>
        <th>Código</th>
        <th>Facultad</th>
        <th>Nivel</th>
        <th>Modalidades</th>
        <th>Estado</th>
        <th>Descripción</th>
        <th>Acciones</th>
      </tr>
      </thead>
      <tbody>
      <c:forEach var="c" items="${lista}">
        <tr>
          <td>${c.id}</td>
          <td class="fw-semibold">${c.nombre}</td>
          <td>${c.codigo}</td>
          <td>${c.facultad}</td>
          <td>${c.nivel}</td>
          <td>
            <c:forEach var="m" items="${c.modalidades}">
              <span class="badge bg-info text-dark me-1">${m}</span>
            </c:forEach>
          </td>
          <td>
            <c:choose>
              <c:when test="${c.estadoActiva}">
                <span class="badge bg-success">Activa</span>
              </c:when>
              <c:otherwise>
                <span class="badge bg-danger">Suspendida</span>
              </c:otherwise>
            </c:choose>
          </td>
          <td style="max-width: 250px; word-wrap: break-word;">${c.descripcion}</td>
          <td>
            <a href="${pageContext.request.contextPath}/carreras?accion=editar&id=${c.id}" class="btn btn-warning btn-sm me-1">
              <i class="bi bi-pencil-square"></i> Editar
            </a>
            <a href="${pageContext.request.contextPath}/carreras?accion=eliminar&id=${c.id}"
               class="btn btn-danger btn-sm"
               onclick="return confirm('¿Está seguro de eliminar esta carrera?')">
              <i class="bi bi-trash"></i> Eliminar
            </a>
          </td>
        </tr>
      </c:forEach>
      </tbody>
    </table>
  </div>
</div>

<jsp:include page="/templates/footer.jsp" />
