<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Authors - Book Manager</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</head>
<body class="bg-light">
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
        <div class="container">
            <a class="navbar-brand" href="/"><i class="bi bi-book"></i> Book Manager</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item"><a class="nav-link" href="/">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link active" href="/authors">Authors</a></li>
                    <li class="nav-item"><a class="nav-link" href="/books">Books</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mb-5">
        <c:if test="${not empty successMessage}">
            <div class="alert alert-success alert-dismissible fade show" role="alert">
                <i class="bi bi-check-circle-fill me-2"></i>${successMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger alert-dismissible fade show" role="alert">
                <i class="bi bi-exclamation-triangle-fill me-2"></i>${errorMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>

        <div class="card shadow-sm border-0">
            <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center">
                <h4 class="mb-0 text-primary"><i class="bi bi-person-lines-fill me-2"></i>Authors</h4>
                <div>
                    <span class="badge bg-secondary me-2">Total: ${totalCount}</span>
                    <a href="/authors/new" class="btn btn-primary btn-sm"><i class="bi bi-plus-lg"></i> Add New</a>
                </div>
            </div>
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover table-striped align-middle mb-0">
                        <thead class="table-light">
                            <tr>
                                <th scope="col" class="ps-4">ID</th>
                                <th scope="col">Name</th>
                                <th scope="col">Nationality</th>
                                <th scope="col">Bio</th>
                                <th scope="col" class="text-center">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${authors}" var="author">
                                <tr>
                                    <td class="ps-4 text-muted">#${author.id}</td>
                                    <td class="fw-bold">${author.name}</td>
                                    <td><span class="badge bg-info text-dark">${author.nationality}</span></td>
                                    <td class="text-truncate" style="max-width: 300px;" title="${author.bio}">${author.bio}</td>
                                    <td class="text-center">
                                        <div class="btn-group" role="group">
                                            <a href="/books/by-author/${author.name}" class="btn btn-sm btn-outline-info" title="View Books">
                                                <i class="bi bi-journal-text"></i>
                                            </a>
                                            <a href="/authors/edit/${author.id}" class="btn btn-sm btn-outline-primary" title="Edit">
                                                <i class="bi bi-pencil"></i>
                                            </a>
                                            <a href="/authors/delete/${author.id}" class="btn btn-sm btn-outline-danger" 
                                               onclick="return confirm('Are you sure you want to delete this author and all their books?');" title="Delete">
                                                <i class="bi bi-trash"></i>
                                            </a>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty authors}">
                                <tr>
                                    <td colspan="5" class="text-center py-4 text-muted">No authors found.</td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
