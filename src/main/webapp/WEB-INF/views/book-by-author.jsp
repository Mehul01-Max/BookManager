<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Books by ${authorName} - Book Manager</title>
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
                    <li class="nav-item"><a class="nav-link" href="/authors">Authors</a></li>
                    <li class="nav-item"><a class="nav-link active" href="/books">Books</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container mb-5">
        <div class="row justify-content-center">
            <div class="col-lg-10">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h2><i class="bi bi-funnel text-primary"></i> Books by <span class="text-primary">${authorName}</span></h2>
                    <a href="/books" class="btn btn-outline-secondary"><i class="bi bi-x-circle"></i> Clear Filter</a>
                </div>

                <div class="alert alert-info border-0 shadow-sm d-flex align-items-center">
                    <i class="bi bi-info-circle-fill fs-4 me-3 text-info"></i>
                    <div>
                        <strong>JOIN Query Execution:</strong> This view is generated using a custom JPQL Inner Join query:
                        <br><code class="text-dark bg-light px-2 py-1 rounded">SELECT b FROM Book b JOIN b.author a WHERE a.name = :authorName</code>
                    </div>
                </div>

                <div class="mb-4">
                    <p class="text-muted fw-bold mb-2">Filter by other authors:</p>
                    <div class="d-flex flex-wrap gap-2">
                        <c:forEach items="${allAuthors}" var="author">
                            <a href="/books/by-author/${author.name}" 
                               class="btn btn-sm ${author.name == authorName ? 'btn-primary' : 'btn-outline-primary rounded-pill'}">
                                ${author.name}
                            </a>
                        </c:forEach>
                    </div>
                </div>

                <div class="row g-4">
                    <c:forEach items="${books}" var="book">
                        <div class="col-md-6">
                            <div class="card h-100 shadow-sm border-0 border-start border-4 border-primary">
                                <div class="card-body">
                                    <div class="d-flex justify-content-between">
                                        <h5 class="card-title text-dark fw-bold">${book.title}</h5>
                                    </div>
                                    <p class="text-muted mb-3"><i class="bi bi-person me-1"></i> ${book.author.name}</p>
                                    
                                    <div class="d-flex align-items-center gap-3">
                                        <span class="badge bg-light text-dark border"><i class="bi bi-calendar3"></i> ${book.publicationYear}</span>
                                        <span class="badge bg-light text-dark border"><i class="bi bi-upc-scan"></i> ${book.isbn}</span>
                                    </div>
                                </div>
                                <div class="card-footer bg-white border-top-0 d-flex justify-content-end gap-2">
                                    <a href="/books/edit/${book.id}" class="btn btn-sm btn-outline-primary"><i class="bi bi-pencil"></i></a>
                                    <a href="/books/delete/${book.id}" class="btn btn-sm btn-outline-danger" onclick="return confirm('Delete this book?');"><i class="bi bi-trash"></i></a>
                                </div>
                            </div>
                        </div>
                    </c:forEach>

                    <c:if test="${empty books}">
                        <div class="col-12">
                            <div class="text-center py-5 bg-white rounded shadow-sm">
                                <i class="bi bi-journal-x display-1 text-muted mb-3"></i>
                                <h4>No books found for this author</h4>
                                <p class="text-muted">You can add some books for ${authorName}.</p>
                                <a href="/books/new" class="btn btn-primary mt-2">Add Book</a>
                            </div>
                        </div>
                    </c:if>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
