<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Error - MedManage</title>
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

    <div class="container main-container text-center d-flex justify-content-center">
        <div class="glass-card w-100" style="max-width: 600px; border-color: #ef4444;">
            <h1 class="text-danger mb-4">Oops! Something went wrong.</h1>
            <p class="lead text-muted">${errorMessage}</p>
            <a href="/" class="btn btn-custom mt-4">Return to Dashboard</a>
        </div>
    </div>
</body>
</html>
