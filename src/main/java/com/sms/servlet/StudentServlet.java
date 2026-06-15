package com.sms.servlet;

import com.sms.dao.StudentDAO;
import com.sms.model.Student;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/students")
public class StudentServlet extends HttpServlet {

    private final StudentDAO dao = new StudentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null) {
            action = "list";
        }

        try {
            switch (action) {
                case "new"    -> showForm(req, resp, null);
                case "edit"   -> showForm(req, resp, dao.findById(getId(req)));
                case "delete" -> {
                    dao.delete(getId(req));
                    resp.sendRedirect("students");
                }
                default       -> listStudents(req, resp);
            }
        } catch (SQLException e) {
            throw new ServletException("Database error", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Student s = new Student();
        String idParam = req.getParameter("id");
        if (idParam != null && !idParam.isBlank()) {
            s.setId(Integer.parseInt(idParam));
        }
        s.setName(req.getParameter("name"));
        s.setEmail(req.getParameter("email"));
        s.setCourse(req.getParameter("course"));
        s.setAge(Integer.parseInt(req.getParameter("age")));

        try {
            if (s.getId() == 0) {
                dao.insert(s);
            } else {
                dao.update(s);
            }
        } catch (SQLException e) {
            throw new ServletException("Database error", e);
        }
        resp.sendRedirect("students");
    }

    private void listStudents(HttpServletRequest req, HttpServletResponse resp)
            throws SQLException, ServletException, IOException {
        List<Student> students = dao.findAll();
        req.setAttribute("students", students);
        req.getRequestDispatcher("/WEB-INF/views/student-list.jsp").forward(req, resp);
    }

    private void showForm(HttpServletRequest req, HttpServletResponse resp, Student student)
            throws ServletException, IOException {
        req.setAttribute("student", student);
        req.getRequestDispatcher("/WEB-INF/views/student-form.jsp").forward(req, resp);
    }

    private int getId(HttpServletRequest req) {
        return Integer.parseInt(req.getParameter("id"));
    }
}
