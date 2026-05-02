<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Book Manager</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <style>
        body { background-color: #f8f9fa; }
        .hero { background: linear-gradient(135deg, #2c3e50, #3498db); color: white; padding: 3rem 0; border-radius: 0 0 1rem 1rem; margin-bottom: 2rem; }
        .stat-card { border: none; border-radius: 15px; box-shadow: 0 4px 6px rgba(0,0,0,0.05); transition: transform 0.2s; }
        .stat-card:hover { transform: translateY(-5px); }
        .icon-box { width: 60px; height: 60px; border-radius: 12px; display: flex; align-items: center; justify-content: center; font-size: 24px; }
    </style>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
        <div class="container">
            <a class="navbar-brand" href="/"><i class="bi bi-book"></i> Book Manager</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto">
                    <li class="nav-item"><a class="nav-link active" href="/">Dashboard</a></li>
                    <li class="nav-item"><a class="nav-link" href="/authors">Authors</a></li>
                    <li class="nav-item"><a class="nav-link" href="/books">Books</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="hero shadow-sm">
        <div class="container">
            <h1 class="display-4 fw-bold">Welcome to Book Manager</h1>
            <p class="lead">Manage your books and authors in one place.</p>
        </div>
    </div>

    <div class="container pb-5">
        <div class="row g-4 mb-5">
            <div class="col-md-6">
                <div class="card stat-card h-100">
                    <div class="card-body d-flex align-items-center">
                        <div class="icon-box bg-primary bg-opacity-10 text-primary me-3">
                            <i class="bi bi-person-lines-fill"></i>
                        </div>
                        <div>
                            <h5 class="card-title text-muted mb-1">Total Authors</h5>
                            <h2 class="mb-0 fw-bold">${authorCount}</h2>
                        </div>
                    </div>
                    <div class="card-footer bg-white border-0 p-3">
                        <a href="/authors" class="btn btn-outline-primary btn-sm w-100">Manage Authors</a>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="card stat-card h-100">
                    <div class="card-body d-flex align-items-center">
                        <div class="icon-box bg-success bg-opacity-10 text-success me-3">
                            <i class="bi bi-book"></i>
                        </div>
                        <div>
                            <h5 class="card-title text-muted mb-1">Total Books</h5>
                            <h2 class="mb-0 fw-bold">${bookCount}</h2>
                        </div>
                    </div>
                    <div class="card-footer bg-white border-0 p-3">
                        <a href="/books" class="btn btn-outline-success btn-sm w-100">Manage Books</a>
                    </div>
                </div>
            </div>
        </div>

        <div class="d-flex justify-content-between align-items-center mb-4">
            <h3 class="mb-0">Browse by Author</h3>
            <a href="/authors/new" class="btn btn-sm btn-primary"><i class="bi bi-plus-lg"></i> Add Author</a>
        </div>
        
        <div class="row g-4">
            <c:forEach items="${authors}" var="author">
                <div class="col-md-4 col-lg-3">
                    <div class="card h-100 shadow-sm border-0">
                        <div class="card-body text-center">
                            <div class="mb-3">
                                <i class="bi bi-person-circle display-4 text-secondary"></i>
                            </div>
                            <h5 class="card-title text-truncate">${author.name}</h5>
                            <p class="text-muted small">${author.nationality}</p>
                            <span class="badge bg-secondary mb-3">${author.books.size()} Books</span>
                            <br>
                            <a href="/books/by-author/${author.name}" class="btn btn-outline-primary btn-sm rounded-pill px-3">
                                View Books
                            </a>
                        </div>
                    </div>
                </div>
            </c:forEach>
            <c:if test="${empty authors}">
                <div class="col-12 text-center py-5">
                    <p class="text-muted mb-0">No authors found. Add some to get started!</p>
                </div>
            </c:if>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
