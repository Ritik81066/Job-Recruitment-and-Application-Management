<%@ page import="com.myapp.jobapp.model.User" %>
<%
    User loggedUser = (User) session.getAttribute("loggedUser");
    if (loggedUser == null || !"admin".equalsIgnoreCase(loggedUser.getRole())) {
        response.sendRedirect("login");
        return;
    }
%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Post a New Job - Job Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-light bg-light fixed-top shadow-sm">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold text-primary" href="#">
                <i class="fas fa-briefcase me-2"></i>Job Portal
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarCollapse">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarCollapse">
                <ul class="navbar-nav ms-auto">
                    </ul>
            </div>
        </div>
    </nav>

    <main class="container py-5 mt-5">
        <div class="row justify-content-center">
            <div class="col-lg-8 col-md-10">
                <div class="card shadow-lg">
                    <div class="card-header bg-primary text-white text-center">
                        <h2 class="card-title fw-bold mb-0">Post a New Job</h2>
                    </div>
                    <div class="card-body p-4">
                        <form action="addjob" method="post">
                            <div class="mb-3">
                                <label for="postProfile" class="form-label">Job Title <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" id="postProfile" name="postProfile" required>
                            </div>
                            <div class="mb-3">
                                <!-- Company Name removed or add to model if needed -->
                            </div>
                            <div class="mb-3">
                                <label for="postDesc" class="form-label">Job Description <span class="text-danger">*</span></label>
                                <textarea class="form-control" id="postDesc" name="postDesc" rows="5" required></textarea>
                            </div>
                            <div class="mb-3">
                                <label for="reqExperience" class="form-label">Experience Required <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" id="reqExperience" name="reqExperience" placeholder="e.g., 2-5 years" required>
                            </div>
                            <div class="mb-3">
                                <label for="postTechStack" class="form-label">Required Tech Stack</label>
                                <input type="text" class="form-control" id="postTechStack" name="postTechStack" placeholder="e.g., Java, Spring Boot, MySQL">
                            </div>
                            <div class="d-grid gap-2">
                                <button type="submit" class="btn btn-success btn-lg">Post Job</button>
                                <a href="home" class="btn btn-outline-secondary">Cancel and Go Back</a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>