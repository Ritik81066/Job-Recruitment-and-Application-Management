<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.myapp.jobapp.model.JobPost" %>
<%@ page import="com.myapp.jobapp.model.User" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Jobs - Job Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
          rel="stylesheet">
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-light bg-light fixed-top shadow-sm">
        <div class="container-fluid">
            <a class="navbar-brand fw-bold text-primary" href="guesthome">
                <i class="fas fa-briefcase me-2"></i>Job Portal
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarCollapse">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarCollapse">
                <ul class="navbar-nav ms-auto">
                    <% User loggedUser = (User) session.getAttribute("loggedUser"); %>
                    <% if (loggedUser != null) { %>
                        <li class="nav-item">
                            <a class="nav-link text-dark fw-bold">Welcome, <%= loggedUser.getName() %>!</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-danger" href="logout">Logout</a>
                        </li>
                    <% } else { %>
                        <li class="nav-item">
                            <a class="nav-link" href="login">Login</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="signup">Sign Up</a>
                        </li>
                    <% } %>
                </ul>
            </div>
        </div>
    </nav>

    <main class="container py-5 mt-5">
        <div class="text-center mb-5">
            <h1 class="display-5 fw-bold text-primary">All Job Listings</h1>
            <p class="lead">Explore the latest job openings from top companies.</p>
        </div>

        <div class="row g-4 justify-content-center">
            <%
                java.util.List<JobPost> jobList = (java.util.List<JobPost>) request.getAttribute("jobPosts");
                if (jobList != null && !jobList.isEmpty()) {
                    for (JobPost job : jobList) {
            %>
            <div class="col-lg-4 col-md-6">
                <div class="card h-100 shadow-lg border-0">
                    <div class="card-body d-flex flex-column">
                        <h5 class="card-title fw-bold"><%= job.getPostProfile() %></h5>
                        <h6 class="card-subtitle mb-2 text-muted"><%= job.getPostDesc() %></h6>
                        <hr>
                        <ul class="list-unstyled">
                            <li>
                                <i class="fas fa-briefcase me-2 text-secondary"></i>
                                <span class="fw-bold">Experience:</span> <%= job.getReqExperience() %> years
                            </li>
                            <li>
                                <i class="fas fa-laptop-code me-2 text-secondary"></i>
                                <span class="fw-bold">Tech Stack:</span>
                            </li>
                            <ul class="list-unstyled ps-4 mt-2">
                                <% for (String tech : job.getPostTechStackAsList()) { %>
                                    <li><i class="fas fa-code text-primary me-2"></i><%= tech %></li>
                                <% } %>
                            </ul>
                        </ul>

                        <div class="mt-auto pt-3 text-center">
                            <% if (loggedUser != null && "admin".equalsIgnoreCase(loggedUser.getRole())) { %>
                                <a href="editjob/<%= job.getPostId() %>" class="btn btn-warning me-2">Edit</a>
                                <a href="deletejob/<%= job.getPostId() %>" class="btn btn-danger">Delete</a>
                            <% } else { %>
                                <a href="#" class="btn btn-primary">Apply Now</a>
                            <% } %>
                        </div>
                    </div>
                </div>
            </div>
            <%
                    }
                } else {
            %>
            <div class="col-12 text-center py-5">
                <i class="fas fa-search-minus fa-5x text-muted mb-4"></i>
                <h3 class="text-muted">No jobs available at the moment.</h3>
            </div>
            <%
                }
            %>
        </div>
    </main>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
