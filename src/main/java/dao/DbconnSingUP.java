package dao;

import java.sql.*;

public class DbconnSingUP {

    private Connection cn;

    private PreparedStatement pstCheckEmail;
    private PreparedStatement pstInsertUser;
    private PreparedStatement pstInsertProfile;

    public DbconnSingUP() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");

        cn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/jobportaldb",
                "root",
                "root"
        );

        // Prepare statements
        pstCheckEmail = cn.prepareStatement(
                "SELECT user_id FROM users WHERE email = ?"
        );

        pstInsertUser = cn.prepareStatement(
                "INSERT INTO users(email, password_hash, user_type, created_at) VALUES (?, ?, ?, NOW())",
                Statement.RETURN_GENERATED_KEYS
        );

        pstInsertProfile = cn.prepareStatement(
                "INSERT INTO user_profiles(user_id, first_name, last_name, phone, date_of_birth, gender) VALUES (?, ?, ?, ?, ?, ?)"
        );
    }

    // -------------------------------
    // CHECK IF EMAIL EXISTS
    // -------------------------------
    public boolean isEmailExists(String email) throws Exception {
        pstCheckEmail.setString(1, email);
        ResultSet rs = pstCheckEmail.executeQuery();
        return rs.next();
    }


    // -------------------------------
    // INSERT USER IN USERS TABLE
    // RETURNS GENERATED user_id
    // -------------------------------
    public int insertUser(String email, String password, String userType) throws Exception {

        pstInsertUser.setString(1, email);
        pstInsertUser.setString(2, password); // IMPORTANT: hash in production
        pstInsertUser.setString(3, userType);

        pstInsertUser.executeUpdate();

        ResultSet rs = pstInsertUser.getGeneratedKeys();
        if (rs.next()) {
            return rs.getInt(1); // return new user_id
        }

        return -1; // fail
    }


    // -------------------------------
    // INSERT PROFILE IN user_profiles TABLE
    // -------------------------------
    public int insertUserProfile(int userId, String firstName, String lastName,
                                 String phone, String dob, String gender) throws Exception {

        pstInsertProfile.setInt(1, userId);
        pstInsertProfile.setString(2, firstName);
        pstInsertProfile.setString(3, lastName);
        pstInsertProfile.setString(4, phone);
        pstInsertProfile.setString(5, dob);
        pstInsertProfile.setString(6, gender);

        return pstInsertProfile.executeUpdate();
    }


    // -------------------------------
    // COMPLETE USER REGISTRATION (TRANSACTION)
    // -------------------------------
    public boolean registerUser(String email, String password, String userType,
                                String firstName, String lastName, String phone,
                                String dob, String gender) throws Exception {

        if (isEmailExists(email)) {
            return false; // Email already used
        }

        try {
            cn.setAutoCommit(false);

            // Insert into users table
            int userId = insertUser(email, password, userType);

            if (userId <= 0) {
                cn.rollback();
                return false;
            }

            // Insert profile
            int profileResult = insertUserProfile(userId, firstName, lastName, phone, dob, gender);

            if (profileResult > 0) {
                cn.commit();
                return true;
            }

            cn.rollback();
            return false;

        } catch (Exception e) {
            cn.rollback();
            throw e;
        } finally {
            cn.setAutoCommit(true);
        }
    }


    // -------------------------------
    // CLOSE CONNECTIONS
    // -------------------------------
    public void close() {
        try {
            if (pstCheckEmail != null) pstCheckEmail.close();
            if (pstInsertUser != null) pstInsertUser.close();
            if (pstInsertProfile != null) pstInsertProfile.close();
            if (cn != null) cn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
