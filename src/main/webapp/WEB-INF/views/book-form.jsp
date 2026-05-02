<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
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
                            <h4 class="mb-0 text-success">${pageTitle}</h4>
                            <a href="/books" class="btn btn-outline-secondary btn-sm"><i class="bi bi-arrow-left"></i> Back to List</a>
                        </div>
                    </div>
                    <div class="card-body p-4">
                        <form:form action="/books/save" modelAttribute="book" method="POST">
                            <form:hidden path="id" />
                            
                            <div class="mb-3">
                                <label for="title" class="form-label fw-bold">Book Title <span class="text-danger">*</span></label>
                                <form:input path="title" class="form-control" id="title" placeholder="Enter book title" />
                                <form:errors path="title" cssClass="text-danger small mt-1 d-block" />
                            </div>

                            <div class="row mb-3">
                                <div class="col-md-6">
                                    <label for="isbn" class="form-label fw-bold">ISBN <span class="text-danger">*</span></label>
                                    <form:input path="isbn" class="form-control" id="isbn" placeholder="e.g. 978-3-16-148410-0" />
                                    <form:errors path="isbn" cssClass="text-danger small mt-1 d-block" />
                                </div>
                                <div class="col-md-6 mt-3 mt-md-0">
                                    <label for="publicationYear" class="form-label fw-bold">Publication Year <span class="text-danger">*</span></label>
                                    <form:input path="publicationYear" type="number" class="form-control" id="publicationYear" placeholder="e.g. 2024" />
                                    <form:errors path="publicationYear" cssClass="text-danger small mt-1 d-block" />
                                </div>
                            </div>

                            <div class="mb-4">
                                <label for="author" class="form-label fw-bold">Author <span class="text-danger">*</span></label>
                                <form:select path="author.id" class="form-select" id="author">
                                    <form:option value="" label="-- Select Author --" />
                                    <form:options items="${authors}" itemValue="id" itemLabel="name" />
                                </form:select>
                                <form:errors path="author" cssClass="text-danger small mt-1 d-block" />
                                <c:if test="${empty authors}">
                                    <div class="form-text text-warning">
                                        <i class="bi bi-exclamation-triangle"></i> You need to add authors first. 
                                        <a href="/authors/new">Add Author</a>
                                    </div>
                                </c:if>
                            </div>
                            
                            <hr class="mb-4">
                            
                            <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                                <a href="/books" class="btn btn-light me-md-2">Cancel</a>
                                <button type="submit" class="btn btn-success px-4"><i class="bi bi-save"></i> Save Book</button>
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
