<%-- 
    Document   : viewProfile
    Author     : Amanina
--%>

<%@page import="java.util.List"%><%@page import="profile.ProfileBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"><title>Student Directory</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        body { font-family: 'Poppins', sans-serif; background: url('images/profilecsc.jpg') fixed center/cover; min-height: 100vh; padding: 40px 0; }
        .glass-card { background: rgba(255, 255, 255, 0.92); border-radius: 15px; border: none; box-shadow: 0 8px 32px rgba(0,0,0,0.1); }
        .profile-card { transition: transform 0.2s; border-left: 5px solid #3498db; margin-bottom: 20px; }
        .profile-card:hover { transform: translateY(-5px); }
        .search-bar { background: rgba(255,255,255,0.8); border-radius: 10px; padding: 15px; margin-bottom: 30px; }
    </style>
</head>
<body>
<div class="container">
    <div class="glass-card p-4 mb-4 text-center">
        <h2 class="fw-bold"><i class="bi bi-people-fill me-2"></i>Student Management Dashboard</h2>
        <div class="mt-3">
            <a href="index.html" class="btn btn-primary"><i class="bi bi-plus-circle me-1"></i> Register New</a>
        </div>
    </div>

    <div class="search-bar shadow-sm">
        <form action="ProfileServlet" method="GET" class="row g-2">
            <input type="hidden" name="action" value="search">
            <div class="col-md-10">
                <input type="text" name="searchQuery" class="form-control" placeholder="Search by Student ID or Name..." value="<%= request.getAttribute("lastSearch") != null ? request.getAttribute("lastSearch") : "" %>">
            </div>
            <div class="col-md-2">
                <button type="submit" class="btn btn-dark w-100">Search</button>
            </div>
        </form>
    </div>

    <% ProfileBean edit = (ProfileBean) request.getAttribute("editProfile"); if(edit != null) { %>
    <div class="glass-card p-4 mb-5 border-success border-top border-4">
        <h4 class="text-success mb-4"><i class="bi bi-pencil-square me-2"></i>Update Profile: <%= edit.getStudentID() %></h4>
        <form action="ProfileServlet" method="POST" class="row g-3">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="studentID" value="<%= edit.getStudentID() %>">
            <div class="col-md-6"><label class="form-label">Name</label><input type="text" name="name" class="form-control" value="<%= edit.getName() %>" required></div>
            <div class="col-md-6"><label class="form-label">Programme</label><input type="text" name="programme" class="form-control" value="<%= edit.getProgramme() %>" required></div>
            <div class="col-md-6"><label class="form-label">Email</label><input type="email" name="email" class="form-control" value="<%= edit.getEmail() %>" required></div>
            <div class="col-md-6"><label class="form-label">Hobbies</label><input type="text" name="hobbies" class="form-control" value="<%= edit.getHobbies() %>"></div>
            <div class="col-12"><label class="form-label">Bio</label><textarea name="introduction" class="form-control" rows="2"><%= edit.getIntroduction() %></textarea></div>
            <div class="col-12 text-end"><button type="submit" class="btn btn-success px-4">Save Changes</button></div>
        </form>
    </div>
    <% } %>

    <div class="row">
        <% List<ProfileBean> list = (List<ProfileBean>) request.getAttribute("profileList");
           if(list != null && !list.isEmpty()) { for(ProfileBean p : list) { %>
        <div class="col-md-6 col-lg-4">
            <div class="glass-card profile-card p-3 h-100">
                <h5 class="fw-bold mb-1"><%= p.getName() %></h5>
                <p class="text-muted small mb-3"><i class="bi bi-tag me-1"></i><%= p.getStudentID() %></p>
                <div class="small mb-2"><strong>Prog:</strong> <%= p.getProgramme() %></div>
                <div class="small mb-2"><strong>Email:</strong> <%= p.getEmail() %></div>
                <p class="bg-light p-2 rounded small text-truncate"><%= p.getIntroduction() %></p>
                <div class="text-end mt-2">
                    <a href="ProfileServlet?action=editFetch&studentID=<%= p.getStudentID() %>" class="btn btn-sm btn-outline-success"><i class="bi bi-pencil"></i> Edit</a>
                </div>
            </div>
        </div>
        <% } } else { %>
            <div class="col-12 text-center text-white"><p>No student records found.</p></div>
        <% } %>
    </div>
</div>
</body>
</html>