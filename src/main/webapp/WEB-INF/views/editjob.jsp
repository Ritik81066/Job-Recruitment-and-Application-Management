<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.myapp.jobapp.model.JobPost" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Job - Job Portal</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <main class="container py-5 mt-5">
        <div class="row justify-content-center">
            <div class="col-lg-8 col-md-10">
                <div class="card shadow-lg">
                    <div class="card-header bg-warning text-dark text-center">
                        <h2 class="card-title fw-bold mb-0">Edit Job</h2>
                    </div>
                    <div class="card-body p-4">
                        <form action="/updatejob" method="post">
                            <input type="hidden" name="postId" value="${jobPost.postId}" />
                            <div class="mb-3">
                                <label for="postProfile" class="form-label">Job Title</label>
                                <input type="text" class="form-control" id="postProfile" name="postProfile" value="${jobPost.postProfile}" required>
                            </div>
                            <div class="mb-3">
                                <label for="postDesc" class="form-label">Job Description</label>
                                <textarea class="form-control" id="postDesc" name="postDesc" rows="5" required>${jobPost.postDesc}</textarea>
                            </div>
                            <div class="mb-3">
                                <label for="reqExperience" class="form-label">Experience Required</label>
                                <input type="text" class="form-control" id="reqExperience" name="reqExperience" value="${jobPost.reqExperience}" required>
                            </div>
                            <div class="mb-3">
                                <label for="postTechStack" class="form-label">Required Tech Stack</label>
                                <input type="text" class="form-control" id="postTechStack" name="postTechStack" value="${jobPost.postTechStack}">
                            </div>
                            <div class="d-grid gap-2">
                                <button type="submit" class="btn btn-warning btn-lg">Update Job</button>
                                <a href="viewalljobs" class="btn btn-outline-secondary">Cancel</a>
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
