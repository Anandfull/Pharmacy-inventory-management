package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CompanyDAO {

    // INSERT NEW COMPANY → returns rows affected (int)
    public int addCompany(String companyName, String companyLogoUrl, String websiteUrl,
                          String companyDescription, String industry, int employeeCount,
                          int foundedYear, String headquartersCity, String headquartersCountry,
                          boolean isVerified) {

        String sql = "INSERT INTO companies(company_name, company_logo_url, website_url, " +
                "company_description, industry, employee_count, founded_year, " +
                "headquarters_city, headquarters_country, is_verified) " +
                "VALUES(?,?,?,?,?,?,?,?,?,?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setString(1, companyName);
            pst.setString(2, companyLogoUrl);
            pst.setString(3, websiteUrl);
            pst.setString(4, companyDescription);
            pst.setString(5, industry);
            pst.setInt(6, employeeCount);
            pst.setInt(7, foundedYear);
            pst.setString(8, headquartersCity);
            pst.setString(9, headquartersCountry);
            pst.setBoolean(10, isVerified);

            return pst.executeUpdate(); // Return number of rows inserted

        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }

    // SHOW ALL COMPANIES
    public ResultSet getAllCompanies() throws Exception {
        Connection con = DBConnection.getConnection();
        Statement st = con.createStatement();
        return st.executeQuery("SELECT * FROM companies ORDER BY company_name");
    }

    // GET COMPANY BY ID


    // GET VERIFIED COMPANIES ONLY
    public ResultSet getVerifiedCompanies() throws Exception {
        Connection con = DBConnection.getConnection();
        String sql = "SELECT * FROM companies WHERE is_verified = true ORDER BY company_name";
        PreparedStatement ps = con.prepareStatement(sql);
        return ps.executeQuery();
    }

    // UPDATE COMPANY
    public boolean updateCompany(int companyId, String companyName, String companyLogoUrl,
                                 String websiteUrl, String companyDescription, String industry,
                                 int employeeCount, int foundedYear, String headquartersCity,
                                 String headquartersCountry, boolean isVerified) {

        String sql = "UPDATE companies SET company_name=?, company_logo_url=?, website_url=?, " +
                "company_description=?, industry=?, employee_count=?, founded_year=?, " +
                "headquarters_city=?, headquarters_country=?, is_verified=? " +
                "WHERE company_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setString(1, companyName);
            pst.setString(2, companyLogoUrl);
            pst.setString(3, websiteUrl);
            pst.setString(4, companyDescription);
            pst.setString(5, industry);
            pst.setInt(6, employeeCount);
            pst.setInt(7, foundedYear);
            pst.setString(8, headquartersCity);
            pst.setString(9, headquartersCountry);
            pst.setBoolean(10, isVerified);
            pst.setInt(11, companyId);

            return pst.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // DELETE COMPANY
    public boolean deleteCompany(int companyId) {
        String sql = "DELETE FROM companies WHERE company_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(sql)) {

            pst.setInt(1, companyId);
            return pst.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // COUNT TOTAL COMPANIES
    public int getTotalCompanies() {
        int total = 0;
        String sql = "SELECT COUNT(*) AS total FROM companies";

        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            if (rs.next()) total = rs.getInt("total");

        } catch (Exception e) {
            e.printStackTrace();
        }
        return total;
    }

    // COUNT VERIFIED COMPANIES
    public int getVerifiedCompaniesCount() {
        int total = 0;
        String sql = "SELECT COUNT(*) AS total FROM companies WHERE is_verified = true";

        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            if (rs.next()) total = rs.getInt("total");

        } catch (Exception e) {
            e.printStackTrace();
        }
        return total;
    }

    // GET COMPANIES BY INDUSTRY
    public ResultSet getCompaniesByIndustry(String industry) throws Exception {
        Connection con = DBConnection.getConnection();
        String sql = "SELECT * FROM companies WHERE industry = ? ORDER BY company_name";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, industry);
        return ps.executeQuery();
    }

    // SEARCH COMPANIES BY NAME
    public ResultSet searchCompaniesByName(String searchTerm) throws Exception {
        Connection con = DBConnection.getConnection();
        String sql = "SELECT * FROM companies WHERE company_name LIKE ? ORDER BY company_name";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, "%" + searchTerm + "%");
        return ps.executeQuery();
    }

    // GET ALL INDUSTRIES (for dropdown)
 
   
}
