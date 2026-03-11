<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>


<!DOCTYPE html>
<html>
<head>
    <title>View Appointments</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="dashboard">
    <h2>Appointments List</h2>

    <table border="1" cellpadding="10" cellspacing="0" width="100%">
        <tr>
            <th>ID</th>
            <th>Patient Name</th>
            <th>Doctor Name</th>
            <th>Specialization</th>
            <th>Date</th>
        </tr>

        <%
            Connection con = DBConnection.getConnection();
            Statement st = con.createStatement();

            ResultSet rs = st.executeQuery(
                "SELECT a.appointment_id, p.name AS patient_name, d.name AS doctor_name, " +
                "d.specialization, a.appointment_date " +
                "FROM appointments a " +
                "JOIN patients p ON a.patient_id = p.patient_id " +
                "JOIN doctors d ON a.doctor_id = d.doctor_id"
            );

            while(rs.next()){
        %>
        <tr>
            <td><%= rs.getInt("appointment_id") %></td>
            <td><%= rs.getString("patient_name") %></td>
            <td><%= rs.getString("doctor_name") %></td>
            <td><%= rs.getString("specialization") %></td>
            <td><%= rs.getDate("appointment_date") %></td>
        </tr>
        <% } %>
    </table>

    <br>
    <a href="dashboard.html">Back</a>
</div>

</body>
</html>
