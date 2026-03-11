import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/addDoctor")
public class AddDoctorServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws IOException {

        String name = req.getParameter("name");
        String specialization = req.getParameter("specialization");
        String availability = req.getParameter("availability");

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO doctors(name,specialization,availability) VALUES(?,?,?)"
            );
            ps.setString(1, name);
            ps.setString(2, specialization);
            ps.setString(3, availability);
            ps.executeUpdate();

            res.sendRedirect("dashboard.html");
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
