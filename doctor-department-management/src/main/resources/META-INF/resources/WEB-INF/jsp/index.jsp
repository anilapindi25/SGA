<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Dashboard - MedManage</title>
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
                    <li class="nav-item"><a class="nav-link" href="/doctors">Doctors</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container main-container text-center">
        <h1 class="page-title mt-5" style="font-size: 3.5rem;">Welcome to MedManage</h1>
        <p class="lead text-muted mb-5">Your premium portal for managing hospital departments and doctors.</p>
        
        <div class="row justify-content-center mt-5 gap-4">
            <div class="col-md-5">
                <div class="glass-card">
                    <h3 class="mb-3">Departments</h3>
                    <p class="text-muted mb-4">Manage hospital departments, heads, and locations seamlessly.</p>
                    <a href="/departments" class="btn btn-custom w-100">View Departments</a>
                </div>
            </div>
            <div class="col-md-5">
                <div class="glass-card">
                    <h3 class="mb-3">Doctors</h3>
                    <p class="text-muted mb-4">Manage doctor profiles, specializations, and assignments to departments.</p>
                    <a href="/doctors" class="btn btn-custom w-100">View Doctors</a>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
