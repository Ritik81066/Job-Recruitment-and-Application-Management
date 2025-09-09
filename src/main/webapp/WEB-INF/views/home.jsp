<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.myapp.jobapp.model.User" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Dashboard - Job Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");
%>

<nav class="navbar navbar-expand-lg navbar-light bg-light fixed-top shadow-sm">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold text-primary" href="home">
            <i class="fas fa-briefcase me-2"></i>Job Portal
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarCollapse">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarCollapse">
            <ul class="navbar-nav ms-auto">
                <% if (loggedUser != null) { %>
                    <li class="nav-item">
                        <a class="nav-link text-dark fw-bold">Welcome, <%= loggedUser.getName() %>!</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link text-danger" href="logout">Logout</a>
                    </li>
                <% } else { %>
                    <li class="nav-item">
                        <a class="nav-link text-dark fw-bold">Welcome, Guest!</a>
                    </li>
                <% } %>
            </ul>
        </div>
    </div>
</nav>

<main class="container py-5 mt-5">
    <div class="text-center mb-5">
        <h1 class="display-5 fw-bold text-primary">Your Dashboard</h1>
        <p class="lead">Manage your profile and job activities here.</p>
    </div>

    <div class="row justify-content-center g-4">
        <% if (loggedUser != null && "admin".equals(loggedUser.getRole())) { %>
            <!-- Admin options -->
            <div class="col-md-6 col-lg-4">
                <div class="card h-100 shadow">
                    <div class="card-body text-center">
                        <i class="fas fa-plus-circle fa-4x text-success mb-3"></i>
                        <h5 class="card-title fw-bold">Post a New Job</h5>
                        <p class="card-text">Create and publish new job listings for your company.</p>
                        <a href="addjob" class="btn btn-success mt-auto">Add Job</a>
                    </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-4">
                <div class="card h-100 shadow">
                    <div class="card-body text-center">
                        <i class="fas fa-tasks fa-4x text-info mb-3"></i>
                        <h5 class="card-title fw-bold">Manage All Jobs</h5>
                        <p class="card-text">View, edit, or delete all posted job listings.</p>
                        <a href="viewalljobs" class="btn btn-info mt-auto text-white">Manage Jobs</a>
                    </div>
                </div>
            </div>
        <% } else if (loggedUser != null) { %>
            <!-- Normal user options -->
            <div class="col-md-6 col-lg-4">
                <div class="card h-100 shadow">
                    <div class="card-body text-center">
                        <i class="fas fa-search fa-4x text-primary mb-3"></i>
                        <h5 class="card-title fw-bold">View Job Listings</h5>
                        <p class="card-text">Explore the latest job openings that match your skills.</p>
                        <a href="viewalljobs" class="btn btn-primary mt-auto">Browse Jobs</a>
                    </div>
                </div>
            </div>
            <div class="col-md-6 col-lg-4">
                <div class="card h-100 shadow">
                    <div class="card-body text-center">
                        <i class="fas fa-user-edit fa-4x text-warning mb-3"></i>
                        <h5 class="card-title fw-bold">Manage Your Profile</h5>
                        <p class="card-text">Update your resume and profile information.</p>
                        <a href="#" class="btn btn-warning mt-auto">Edit Profile</a>
                    </div>
                </div>
            </div>
        <% } %>
    </div>
</main>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
