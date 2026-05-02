<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Doctor - MedManage</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="/css/style.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg">
        <div class="container-fluid">
            <a class="navbar-brand" href="/">🏥 MedManage</a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item"><a class="nav-link" href="/departments">Departments</a></li>
                    <li class="nav-item"><a class="nav-link active" href="/doctors">Doctors</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container main-container d-flex justify-content-center">
        <div class="glass-card w-100" style="max-width: 600px;">
            <h2 class="page-title mb-4">Add New Doctor</h2>
            <form action="/doctors/save" method="post">
                <div class="mb-3">
                    <label class="form-label">Doctor Name</label>
                    <input type="text" name="doctorName" class="form-control" required placeholder="e.g. Dr. Jane Doe">
                </div>
                <div class="mb-3">
                    <label class="form-label">Specialization</label>
                    <input type="text" name="specialization" class="form-control" required placeholder="e.g. Cardiologist">
                </div>
                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Salary</label>
                        <input type="number" step="0.01" name="salary" class="form-control" required placeholder="e.g. 120000">
                    </div>
                    <div class="col-md-6 mb-3">
                        <label class="form-label">Experience (Years)</label>
                        <input type="number" name="experienceYears" class="form-control" required placeholder="e.g. 10">
                    </div>
                </div>
                <div class="mb-4">
                    <label class="form-label">Department</label>
                    <select name="department.departmentId" class="form-select" required>
                        <option value="" disabled selected>Select a Department</option>
                        <c:forEach var="dept" items="${departments}">
                            <option value="${dept.departmentId}">${dept.departmentName}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-custom flex-grow-1">Save Doctor</button>
                    <a href="/doctors" class="btn btn-outline-secondary text-white border-secondary">Cancel</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
