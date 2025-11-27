package dao;

import java.sql.*;

public class EducationDegreeDAO {

    // INSERT NEW EDUCATION DEGREE
    public void addEducationDegree(String degreeName, String degreeLevel) {
        String sql = "INSERT INTO education_degrees(degree_name, degree_level) VALUES(?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setString(1, degreeName);
            pst.setString(2, degreeLevel);

            pst.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // SHOW ALL EDUCATION DEGREES
    public ResultSet getAllEducationDegrees() throws Exception {
        Connection con = DBConnection.getConnection();
        Statement st = con.createStatement();
        return st.executeQuery("SELECT * FROM education_degrees");
    }

    // OPTIONAL: COUNT TOTAL DEGREES
    public int getTotalDegrees() {
        int total = 0;
        String sql = "SELECT COUNT(*) AS total FROM education_degrees";

        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            if (rs.next()) {
                total = rs.getInt("total");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return total;
    }
}
