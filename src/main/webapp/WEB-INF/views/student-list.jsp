<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Students</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <h1>Student Management System</h1>

    <a class="btn btn-primary" href="${pageContext.request.contextPath}/students?action=new">
        + Add New Student
    </a>

    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Course</th>
            <th>Age</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:choose>
            <c:when test="${empty students}">
                <tr><td colspan="6" class="empty">No students yet.</td></tr>
            </c:when>
            <c:otherwise>
                <c:forEach var="s" items="${students}">
                    <tr>
                        <td>${s.id}</td>
                        <td><c:out value="${s.name}"/></td>
                        <td><c:out value="${s.email}"/></td>
                        <td><c:out value="${s.course}"/></td>
                        <td>${s.age}</td>
                        <td class="actions">
                            <a class="btn btn-edit"
                               href="${pageContext.request.contextPath}/students?action=edit&id=${s.id}">Edit</a>
                            <a class="btn btn-delete"
                               href="${pageContext.request.contextPath}/students?action=delete&id=${s.id}"
                               onclick="return confirm('Delete this student?');">Delete</a>
                        </td>
                    </tr>
                </c:forEach>
            </c:otherwise>
        </c:choose>
        </tbody>
    </table>
</div>
</body>
</html>
