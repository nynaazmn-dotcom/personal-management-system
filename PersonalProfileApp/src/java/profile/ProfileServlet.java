package profile;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {
    // 1. Fixed the database name to StudentProfilesDB and separated credentials cleanly
    private static final String DB_URL = "jdbc:derby://localhost:1527/StudentProfilesDB";
    private static final String DB_USER = "app";
    private static final String DB_PASS = "app";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "viewAll";

        try {
            if (action.equals("viewAll")) {
                request.setAttribute("profileList", getAllProfiles());
                request.getRequestDispatcher("viewProfiles.jsp").forward(request, response);
            } else if (action.equals("search")) {
                String query = request.getParameter("searchQuery");
                request.setAttribute("profileList", searchProfiles(query));
                request.setAttribute("lastSearch", query);
                request.getRequestDispatcher("viewProfiles.jsp").forward(request, response);
            } else if (action.equals("editFetch")) {
                String id = request.getParameter("studentID");
                request.setAttribute("editProfile", getProfileById(id));
                request.setAttribute("profileList", getAllProfiles());
                request.getRequestDispatcher("viewProfiles.jsp").forward(request, response);
            }
        } catch (SQLException e) { throw new ServletException(e); }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        ProfileBean bean = new ProfileBean();
        bean.setStudentID(request.getParameter("studentID"));
        bean.setName(request.getParameter("name"));
        bean.setProgramme(request.getParameter("programme"));
        bean.setEmail(request.getParameter("email"));
        bean.setHobbies(request.getParameter("hobbies"));
        bean.setIntroduction(request.getParameter("introduction"));

        try {
            if ("update".equals(action)) {
                updateProfile(bean);
                request.setAttribute("message", "Profile Updated Successfully!");
            } else {
                insertProfile(bean);
                request.setAttribute("message", "Profile Registered Successfully!");
            }
            request.setAttribute("profile", bean);
            request.getRequestDispatcher("profile.jsp").forward(request, response);
        } catch (SQLException e) { throw new ServletException(e); }
    }

    // JDBC Methods - All fixed to use clean credentials explicitly
    private void insertProfile(ProfileBean p) throws SQLException {
        String sql = "INSERT INTO Profile VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection c = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, p.getStudentID()); ps.setString(2, p.getName());
            ps.setString(3, p.getProgramme()); ps.setString(4, p.getEmail());
            ps.setString(5, p.getHobbies()); ps.setString(6, p.getIntroduction());
            ps.executeUpdate();
        }
    }

    private void updateProfile(ProfileBean p) throws SQLException {
        String sql = "UPDATE Profile SET name=?, programme=?, email=?, hobbies=?, introduction=? WHERE studentID=?";
        try (Connection c = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, p.getName()); ps.setString(2, p.getProgramme());
            ps.setString(3, p.getEmail()); ps.setString(4, p.getHobbies());
            ps.setString(5, p.getIntroduction()); ps.setString(6, p.getStudentID());
            ps.executeUpdate();
        }
    }

    private List<ProfileBean> getAllProfiles() throws SQLException {
        List<ProfileBean> list = new ArrayList<>();
        try (Connection c = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
             Statement s = c.createStatement(); ResultSet rs = s.executeQuery("SELECT * FROM Profile")) {
            while (rs.next()) { list.add(mapRow(rs)); }
        }
        return list;
    }

    private List<ProfileBean> searchProfiles(String q) throws SQLException {
        List<ProfileBean> list = new ArrayList<>();
        String sql = "SELECT * FROM Profile WHERE LOWER(studentID) LIKE ? OR LOWER(name) LIKE ?";
        try (Connection c = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, "%"+q.toLowerCase()+"%"); ps.setString(2, "%"+q.toLowerCase()+"%");
            try (ResultSet rs = ps.executeQuery()) { while (rs.next()) { list.add(mapRow(rs)); } }
        }
        return list;
    }

    private ProfileBean getProfileById(String id) throws SQLException {
        try (Connection c = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
             PreparedStatement ps = c.prepareStatement("SELECT * FROM Profile WHERE studentID=?")) {
            ps.setString(1, id);
            try (ResultSet rs = ps.executeQuery()) { if (rs.next()) return mapRow(rs); }
        }
        return null;
    }

    private ProfileBean mapRow(ResultSet rs) throws SQLException {
        ProfileBean p = new ProfileBean();
        p.setStudentID(rs.getString(1)); p.setName(rs.getString(2));
        p.setProgramme(rs.getString(3)); p.setEmail(rs.getString(4));
        p.setHobbies(rs.getString(5)); p.setIntroduction(rs.getString(6));
        return p;
    }
}