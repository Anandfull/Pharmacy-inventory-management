package dao;

import java.sql.*;

public class CityDAO {

    // INSERT NEW CITY
    public void addCity(String cityName, String countryName) {
        String sql = "INSERT INTO cities(city_name, country_id) VALUES(?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setString(1, cityName);
            pst.setString(2, countryName);

            pst.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // SHOW ALL CITIES
    public ResultSet getAllCities() throws Exception {
        Connection con = DBConnection.getConnection();
        Statement st = con.createStatement();
        return st.executeQuery("SELECT * FROM cities");
    }

    // OPTIONAL: COUNT TOTAL CITIES
    public int getTotalCities() {
        int total = 0;
        String sql = "SELECT COUNT(*) AS total FROM cities";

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
