package hrd_1234;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/doModify")
public class DoModifyServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/HRD_1234","root","1234");
			Statement stmt = con.createStatement();
			
			
			String custNo = request.getParameter("custno");
			String custName = request.getParameter("custname");
			String phone = request.getParameter("phone");
			String address = request.getParameter("address");
			String joinDate = request.getParameter("joindate");
			String grade = request.getParameter("grade");
			String city = request.getParameter("city");
			
			String sql = "UPDATE member_tbl_02";
			sql += String.format(" SET custname = '%s'", custName);
			sql += String.format(" , phone = '%s'", phone);
			sql += String.format(" , address = '%s'", address);
			sql += String.format(" , joinDate = '%s'", joinDate);
			sql += String.format(" , grade = '%s'", grade);
			sql += String.format(" , city = '%s'", city);
			sql += String.format(" WHERE custno = %s", custNo);
			
			stmt.executeUpdate(sql);
			
			
			stmt.close();
			con.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		response.getWriter().append("<script>location.replace('/HRD_1234/home');</script>");
		
	}

}
