package dao;

import java.sql.*;

public class CountryDAO {

	// INSERT NEW COUNTRY
	public void addCountry(String countryName, String countryCode) {
		String sql = "INSERT INTO countries(country_name, country_code) VALUES(?,?)";

		try (Connection con = DBConnection.getConnection(); PreparedStatement pst = con.prepareStatement(sql)) {

			pst.setString(1, countryName);
			pst.setString(2, countryCode);

			pst.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}
	}

	// SHOW ALL COUNTRIES
	public ResultSet getAllCountries() throws Exception {
		Connection con = DBConnection.getConnection();
		Statement st = con.createStatement();
		return st.executeQuery("SELECT * FROM countries");
	}

	// OPTIONAL: COUNT COUNTRIES
	public int getTotalCountries() {
		int total = 0;
		String sql = "SELECT COUNT(*) AS total FROM countries";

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

	public ResultSet getCitiesByCountryId(int countryId) throws Exception {
		Connection con = DBConnection.getConnection();
		String sql = "SELECT state_name,state_id FROM state WHERE countries_id = ?";
		PreparedStatement ps = con.prepareStatement(sql);
		ps.setInt(1, countryId);
		return ps.executeQuery();
	}

	public ResultSet getCitiesByStateId(int stateId) throws Exception {
		Connection con = DBConnection.getConnection();
		PreparedStatement ps = con.prepareStatement("SELECT  city_name,city_id FROM cities WHERE state_id = ?");
		ps.setInt(1, stateId);
		return ps.executeQuery();
	}
	public String getCityNameById(int cityId) throws Exception {
	    String cityName = null;

	    Connection con = DBConnection.getConnection();
	    PreparedStatement ps = con.prepareStatement(
	        "SELECT city_name FROM cities WHERE city_id = ?"
	    );
	    ps.setInt(1, cityId);

	    ResultSet rs = ps.executeQuery();

	    if (rs.next()) {
	        cityName = rs.getString("city_name");
	    }

	    rs.close();
	    ps.close();
	    con.close();

	    return cityName;   // returns null if not found
	}
	public String getCountryNameById(int country) throws Exception {
	    String stateName = null;

	    Connection con = DBConnection.getConnection();
	    String sql = "SELECT country_name FROM countries WHERE country_id = ?";
	    PreparedStatement ps = con.prepareStatement(sql);
	    ps.setInt(1, country);

	    ResultSet rs = ps.executeQuery();

	    if (rs.next()) {
	        stateName = rs.getString("state_name");
	    }

	    rs.close();
	    ps.close();
	    con.close();

	    return stateName; 
	}
	public String getCompnayNameById(int country) throws Exception {
	    String stateName = null;

	    Connection con = DBConnection.getConnection();
	    String sql = "SELECT company_name FROM companies WHERE company_id = ?";
	    PreparedStatement ps = con.prepareStatement(sql);
	    ps.setInt(1, country);

	    ResultSet rs = ps.executeQuery();

	    if (rs.next()) {
	        stateName = rs.getString("company_name");
	    }

	    rs.close();
	    ps.close();
	    con.close();

	    return stateName; 
	}
    public ResultSet getCompanyById(int companyId) throws Exception {
        Connection con = DBConnection.getConnection();
        String sql = "SELECT * FROM companies WHERE company_id = ?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, companyId);
        return ps.executeQuery();
    }
    public ResultSet getjobByid(int jobid) throws Exception {
        Connection con = DBConnection.getConnection();
        String sql = "SELECT * FROM job_posts WHERE job_id = ?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, jobid);
        return ps.executeQuery();
    }
 

    public ResultSet getAllCompanies() throws Exception {
        Connection con = DBConnection.getConnection();
        Statement st = con.createStatement();
        return st.executeQuery("SELECT * FROM companies ORDER BY company_name");
    }
    public static String createGmailWithSplit(String fullName) {

        // remove extra spaces and split by space
        String[] parts = fullName.trim().toLowerCase().split("\\s+");

        String gmail;

        if (parts.length == 1) {
            // only first name
            gmail = parts[0] + "@gmail.com";
        } else {
            // first + last
            gmail = parts[0] + "." + parts[parts.length - 1] + "@gmail.com";
        }

        return gmail;
    }
	public int getTotalCompany() {
		int total = 0;
		String sql = "SELECT COUNT(*) AS total FROM companies";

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
	 public int getTotalCompanyindust() {
			int total = 0;
			String sql = "SELECT COUNT(*) AS industry  FROM companies";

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
	   public ResultSet getAllIndustries() throws Exception {
	        Connection con = DBConnection.getConnection();
	        String allindust = "SELECT DISTINCT industry FROM companies WHERE industry IS NOT NULL ORDER BY industry";
	        Statement st = con.createStatement();
	        return st.executeQuery(allindust);
	    }

	   public ResultSet getAllCountry() throws Exception {
	        Connection con = DBConnection.getConnection();
	        Statement st = con.createStatement();
	        return st.executeQuery("SELECT * FROM  countries");
	    }
	   public ResultSet getAllcountyrs() throws Exception {
	        Connection con = DBConnection.getConnection();
	        String allindust = "SELECT DISTINCT headquarters_country FROM companies WHERE headquarters_country IS NOT NULL ORDER BY headquarters_country"
	        		;
	        Statement st = con.createStatement();
	        return st.executeQuery(allindust);
	    }
	   
   
}
