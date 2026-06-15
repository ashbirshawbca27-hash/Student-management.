<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${empty student ? 'Add' : 'Edit'} Student</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="container">
    <h1>${empty student ? 'Add New Student' : 'Edit Student'}</h1>

    <form method="post" action="${pageContext.request.contextPath}/students" class="card">
        <c:if test="${not empty student}">
            <input type="hidden" name="id" value="${student.id}">
        </c:if>

        <label>Name
            <input type="text" name="name" required value="<c:out value='${student.name}'/>">
        </label>

        <label>Email
            <input type="email" name="email" required value="<c:out value='${student.email}'/>">
        </label>

        <label>Course
            <input type="text" name="course" required value="<c:out value='${student.course}'/>">
        </label>

        <label>Age
            <input type="number" name="age" min="1" max="120" required
                   value="${student != null ? student.age : ''}">
        </label>

        <div class="form-actions">
            <button type="submit" class="btn btn-primary">Save</button>
            <a class="btn" href="${pageContext.request.contextPath}/students">Cancel</a>
        </div>
    </form>
</div>
</body>
</html>
