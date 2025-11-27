package Servlet;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import dao.CountryDAO;

@WebServlet("/GetStates")   // FIXED
public class GetStates extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public GetStates() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String stateIdParam = request.getParameter("id");

        try {
            int countryId = Integer.parseInt(stateIdParam);

            CountryDAO db = new CountryDAO();
            ResultSet rs = db.getCitiesByCountryId(countryId);

            while (rs.next()) {
                out.println("<option value='" + rs.getString("state_name") + "'>");
                out.println(rs.getString("state_name"));
                out.println("</option>");
            }

        } catch (Exception e) {
            out.println("Error: " + e.getMessage());
        }
    }
}
