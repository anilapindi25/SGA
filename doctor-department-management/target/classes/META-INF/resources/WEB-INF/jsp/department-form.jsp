<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Department - MedManage</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="/css/style.css" rel="stylesheet">
</head>
<body>
    <nav class="navbar navbar-expand-lg">
        <div class="container-fluid">
            <a class="navbar-brand" href="/">🏥 MedManage</a>
            <div class="collapse navbar-collapse">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item"><a class="nav-link active" href="/departments">Departments</a></li>
                    <li class="nav-item"><a class="nav-link" href="/doctors">Doctors</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container main-container d-flex justify-content-center">
        <div class="glass-card w-100" style="max-width: 600px;">
            <h2 class="page-title mb-4">Add New Department</h2>
            <form action="/departments/save" method="post">
                <div class="mb-3">
                    <label class="form-label">Department Name</label>
                    <input type="text" name="departmentName" class="form-control" required placeholder="e.g. Cardiology">
                </div>
                <div class="mb-3">
                    <label class="form-label">Department Head</label>
                    <input type="text" name="departmentHead" class="form-control" required placeholder="e.g. Dr. John Doe">
                </div>
                <div class="mb-4">
                    <label class="form-label">Location</label>
                    <input type="text" name="location" class="form-control" required placeholder="e.g. Building A">
                </div>
                <div class="d-flex gap-2">
                    <button type="submit" class="btn btn-custom flex-grow-1">Save Department</button>
                    <a href="/departments" class="btn btn-outline-secondary text-white border-secondary">Cancel</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
