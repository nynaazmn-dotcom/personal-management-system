<%-- 
    Document   : profile
    Created on : Jun 21, 2026, 2:48:20 PM
    Author     : Amanina
--%>

<%@page import="profile.ProfileBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Profile Confirmation</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background-image: url('images/profilecsc.jpg');
            background-size: cover;
            background-position: center center;
            background-attachment: fixed;
            background-repeat: no-repeat;
            min-height: 100vh;
        }
        .confirmation-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            padding: 30px;
            margin-top: 50px;
            border-top: 5px solid #2ecc71;
        }
        .data-label {
            font-weight: 600;
            color: #495057;
            width: 120px;
            display: inline-block;
        }
    </style>
</head>
<body class="bg-light">

    <div class="container">
        <div class="row justify-content-center">
            <div class="col-md-8 col-lg-6">
                
                <% 
                    ProfileBean p = (ProfileBean) request.getAttribute("profile"); 
                    String msg = (String) request.getAttribute("message");
                    if(p != null) { 
                %>
                <div class="confirmation-card mx-auto">
                    <div class="text-center">
                        <div class="text-success display-2 mb-2">
                            <i class="bi bi-check-circle-fill"></i>
                        </div>
                        <h3 class="fw-bold text-dark"><%= (msg != null) ? msg : "Profile Successfully Processed!" %></h3>
                        <p class="text-muted small">The record has been updated within StudentProfilesDB</p>
                    </div>
                    <hr class="my-4">
                    
                    <div class="bg-white p-3 border rounded-3 shadow-sm">
                        <div class="mb-2"><span class="data-label"><i class="bi bi-card-text me-2"></i>ID:</span><span class="text-secondary"><%= p.getStudentID() %></span></div>
                        <div class="mb-2"><span class="data-label"><i class="bi bi-person me-2"></i>Name:</span><span class="text-secondary"><%= p.getName() %></span></div>
                        <div class="mb-2"><span class="data-label"><i class="bi bi-book me-2"></i>Programme:</span><span class="text-secondary"><%= p.getProgramme() %></span></div>
                        <div class="mb-2"><span class="data-label"><i class="bi bi-envelope me-2"></i>Email:</span><span class="text-secondary"><%= p.getEmail() %></span></div>
                        <div class="mb-2"><span class="data-label"><i class="bi bi-controller me-2"></i>Hobbies:</span><span class="text-secondary"><%= (p.getHobbies() != null && !p.getHobbies().isEmpty()) ? p.getHobbies() : "-" %></span></div>
                        
                        <div class="mt-3 pt-2 border-top">
                            <span class="data-label mb-1"><i class="bi bi-chat-left-quote me-2"></i>Introduction:</span>
                            <p class="text-muted small mb-0 bg-light p-2 rounded border" style="font-style: italic;">
                                <%= (p.getIntroduction() != null && !p.getIntroduction().isEmpty()) ? p.getIntroduction() : "No introduction provided." %>
                            </p>
                        </div>
                    </div>
                    
                    <div class="mt-4 d-flex gap-2 justify-content-center">
                        <a href="index.html" class="btn btn-primary w-50 py-2 fw-semibold">
                            <i class="bi bi-person-plus-fill me-1"></i>Add New
                        </a>
                        <a href="ProfileServlet?action=viewAll" class="btn btn-secondary w-50 py-2 fw-semibold">
                            <i class="bi bi-database-fill me-1"></i>View Directory
                        </a>
                    </div>
                </div>
                <% 
                    } else { 
                        // Guard layer redirect if accessed directly without attributes
                        response.sendRedirect("index.html");
                    } 
                %>

            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>