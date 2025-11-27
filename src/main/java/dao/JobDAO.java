package dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.Types;

public class JobDAO {

	public int addJob(int companyId, String postedByEmployer, String jobTitle, String jobDescription, String category,
			String type, String arrangement, String experienceLevel, int cityId, Double minSalary, Double maxSalary,
			int minExperienceYear, int maxExperienceYear, Date applicationDeadline, int vacanciesCount,
			boolean isActive, int countryId, int stateId) {

		String sql = "INSERT INTO job_posts ("
				+ "company_id, posted_by_employer, job_title, job_description, category, type, arrangement, "
				+ "experience_level, city_id, min_salary, max_salary, min_experience_years, max_experience_years, "
				+ "application_deadline, vacancies_count, is_active, country_id, state_id"
				+ ") VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, companyId);
			ps.setString(2, postedByEmployer);
			ps.setString(3, jobTitle);
			ps.setString(4, jobDescription);
			ps.setString(5, category);
			ps.setString(6, type);
			ps.setString(7, arrangement);
			ps.setString(8, experienceLevel);
			ps.setInt(9, cityId);

			// Min Salary
			if (minSalary != null) {
				ps.setDouble(10, minSalary);
			} else {
				ps.setNull(10, Types.DOUBLE);
			}

			// Max Salary
			if (maxSalary != null) {
				ps.setDouble(11, maxSalary);
			} else {
				ps.setNull(11, Types.DOUBLE);
			}

			ps.setInt(12, minExperienceYear);
			ps.setInt(13, maxExperienceYear);

			if (applicationDeadline != null) {
				ps.setDate(14, applicationDeadline);
			} else {
				ps.setNull(14, Types.DATE);
			}

			ps.setInt(15, vacanciesCount);
			ps.setBoolean(16, isActive);
			ps.setInt(17, countryId);
			ps.setInt(18, stateId);

			return ps.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
			return 0;
		}

	}
//	public ResultSet getallJobs() throws Exception {
//		Connection con = DBConnection.getConnection();
//		Statement st = con.createStatement();
//		return st.executeQuery("SELECT * FROM job_posts");
//	}
	   public ResultSet getallJobs() throws Exception {
	        Connection con = DBConnection.getConnection();
	        String sql = "SELECT * FROM job_posts ORDER BY created_at DESC"; 
	        PreparedStatement ps = con.prepareStatement(sql);
	        return ps.executeQuery();
	    }
    public int getTotalJob() {
        int total = 0;
        String sql = "SELECT COUNT(*) AS total FROM job_posts";

        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            if (rs.next()) total = rs.getInt("total");

        } catch (Exception e) {
            e.printStackTrace();
        }
        return total;
    }
}
