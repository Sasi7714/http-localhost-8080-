import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.annotation.WebServlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/addPatient")
public class AddPatientServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        String name = req.getParameter("name");
        int age = Integer.parseInt(req.getParameter("age"));
        String gender = req.getParameter("gender");
        String contact = req.getParameter("contact");

        try {
            Connection con = DBConnection.getConnection();
            if (con == null) {
                res.getWriter().println("DB Connection Failed");
                return;
            }

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO patients(name, age, gender, contact) VALUES (?,?,?,?)"
            );
            ps.setString(1, name);
            ps.setInt(2, age);
            ps.setString(3, gender);
            ps.setString(4, contact);

            ps.executeUpdate();
            res.sendRedirect("dashboard.html");

        } catch (Exception e) {
            e.printStackTrace();
            res.getWriter().println("ERROR: " + e.getMessage());
        }
    }
}
