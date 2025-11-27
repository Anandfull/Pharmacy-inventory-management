package dao;

import java.sql.*;

public class StateDAO {

    // INSERT NEW STATE
    public void addState(String stateName, String countryName) {
        String sql = "INSERT INTO states(state_name, country_id) VALUES(?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setString(1, stateName);
            pst.setString(2, countryName);

            pst.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // SHOW ALL STATES
    public ResultSet getAllStates() throws Exception {
        Connection con = DBConnection.getConnection();
        Statement st = con.createStatement();
        return st.executeQuery("SELECT * FROM states");
    }

    // OPTIONAL: COUNT STATES
    public int getTotalStates() {
        int total = 0;
        String sql = "SELECT COUNT(*) AS total FROM states";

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
