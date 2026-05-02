<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${pageTitle} - Book Manager</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>
<body class="bg-light">
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
        <div class="container">
            <a class="navbar-brand" href="/"><i class="bi bi-book"></i> Book Manager</a>
        </div>
    </nav>

    <div class="container mb-5">
        <div class="row justify-content-center">
            <div class="col-lg-8">
                <div class="card shadow-sm border-0">
                    <div class="card-header bg-white py-3">
                        <div class="d-flex justify-content-between align-items-center">
                            <h4 class="mb-0 text-primary">${pageTitle}</h4>
                            <a href="/authors" class="btn btn-outline-secondary btn-sm"><i class="bi bi-arrow-left"></i> Back to List</a>
                        </div>
                    </div>
                    <div class="card-body p-4">
                        <form:form action="/authors/save" modelAttribute="author" method="POST">
                            <form:hidden path="id" />
                            
                            <div class="mb-3">
                                <label for="name" class="form-label fw-bold">Author Name <span class="text-danger">*</span></label>
                                <form:input path="name" class="form-control" id="name" placeholder="Enter full name" />
                                <form:errors path="name" cssClass="text-danger small mt-1 d-block" />
                            </div>

                            <div class="mb-3">
                                <label for="nationality" class="form-label fw-bold">Nationality <span class="text-danger">*</span></label>
                                <form:input path="nationality" class="form-control" id="nationality" placeholder="e.g. British" />
                                <form:errors path="nationality" cssClass="text-danger small mt-1 d-block" />
                            </div>

                            <div class="mb-4">
                                <label for="bio" class="form-label fw-bold">Biography</label>
                                <form:textarea path="bio" class="form-control" id="bio" rows="4" placeholder="Brief biography..." />
                                <form:errors path="bio" cssClass="text-danger small mt-1 d-block" />
                                <div class="form-text">Max 1000 characters.</div>
                            </div>
                            
                            <hr class="mb-4">
                            
                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="/authors" class="btn btn-light me-md-2">Cancel</a>
                                <button type="submit" class="btn btn-primary px-4"><i class="bi bi-save"></i> Save Author</button>
                            </div>
                        </form:form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
