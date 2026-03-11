
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>



<!DOCTYPE html>
<html>
<head>
    <title>Book Appointment</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="container">
    <h2>Book Appointment</h2>

    <form action="bookAppointment" method="post">

        <!-- Patient Dropdown -->
        <label>Select Patient</label>
        <select name="patientId" required>
            <%
                Connection con = DBConnection.getConnection();
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery("SELECT patient_id, name FROM patients");
                while(rs.next()){
            %>
                <option value="<%= rs.getInt("patient_id") %>">
                    <%= rs.getString("name") %>
                </option>
            <% } %>
        </select>

        <!-- Doctor Dropdown -->
        <label>Select Doctor</label>
        <select name="doctorId" required>
            <%
                rs = st.executeQuery("SELECT doctor_id, name, specialization FROM doctors");
                while(rs.next()){
            %>
                <option value="<%= rs.getInt("doctor_id") %>">
                    Dr. <%= rs.getString("name") %> - <%= rs.getString("specialization") %>
                </option>
            <% } %>
        </select>

        <label>Appointment Date</label>
        <input type="date" name="date" required>

        <button type="submit">Book Appointment</button>
    </form>

    <a href="dashboard.html">Back</a>
</div>

</body>
</html>
