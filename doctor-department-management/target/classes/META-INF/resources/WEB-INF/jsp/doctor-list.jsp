<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Doctors - MedManage</title>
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

    <div class="container main-container">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="page-title mb-0">Doctors</h2>
            <a href="/doctors/new" class="btn btn-custom">+ Add Doctor</a>
        </div>
        
        <div class="glass-card p-0 overflow-hidden" style="background: rgba(255, 255, 255, 0.9);">
            <table class="table table-hover doctors-table mb-0">
                <thead>
                    <tr>
                        <th class="ps-4 py-3">ID</th>
                        <th class="py-3">Name</th>
                        <th class="py-3">Specialization</th>
                        <th class="py-3">Department</th>
                        <th class="py-3">Salary ($)</th>
                        <th class="py-3">Exp. (Yrs)</th>
                        <th class="pe-4 py-3 text-end">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="doctor" items="${doctors}">
                        <tr>
                            <td class="ps-4">${doctor.doctorId}</td>
                            <td><strong>${doctor.doctorName}</strong></td>
                            <td>${doctor.specialization}</td>
                            <td><span class="badge bg-secondary">${doctor.department.departmentName}</span></td>
                            <td>${doctor.salary}</td>
                            <td>${doctor.experienceYears}</td>
                            <td class="pe-4 text-end">
                                <a href="/doctors/edit/${doctor.doctorId}" class="btn-action">Edit</a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty doctors}">
                        <tr>
                            <td colspan="7" class="text-center py-4 text-muted">No doctors found.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>
