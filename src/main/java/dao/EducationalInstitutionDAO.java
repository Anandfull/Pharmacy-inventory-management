package dao;

import java.sql.*;

public class EducationalInstitutionDAO {

    // INSERT NEW EDUCATIONAL INSTITUTION
    public void addInstitution(String institutionName, String institutionType,
                               int countryId,String websiteUrl, int stateId, int cityId
                               ) {

        String sql = "INSERT INTO educational_institutions " +
                     "(institution_name, institution_type, country_id,website_url, state_id, city_id) " +
                     "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setString(1, institutionName);
            pst.setString(2, institutionType);
            pst.setInt(3, countryId);
            pst.setString(4, websiteUrl);
            pst.setInt(5, stateId);
            pst.setInt(6, cityId);

            pst.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // SHOW ALL INSTITUTIONS
    public ResultSet getAllInstitutions() throws Exception {
        Connection con = DBConnection.getConnection();
        Statement st = con.createStatement();
        return st.executeQuery("SELECT * FROM educational_institutions");
    }

    // OPTIONAL: COUNT TOTAL INSTITUTES
    public int getTotalInstitutions() {
        int total = 0;
        String sql = "SELECT COUNT(*) AS total FROM educational_institutions";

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
