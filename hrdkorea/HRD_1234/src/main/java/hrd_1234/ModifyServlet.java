package hrd_1234;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dto.Member;

@WebServlet("/modify")
public class ModifyServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/HRD_1234","root","1234");
			Statement stmt = con.createStatement();
			
			String custNo = request.getParameter("custno");
			
			String sql = "SELECT * FROM member_tbl_02";
			sql += String.format(" WHERE custno = %s", custNo);
			
			ResultSet rs = stmt.executeQuery(sql);
			
			
			while(rs.next()) {
				Member member = new Member(rs.getInt("custno"),rs.getString("custname"),rs.getString("phone"),rs.getString("address"),rs.getString("joindate"),rs.getString("grade"),rs.getString("city"));
				request.setAttribute("member", member);
			}
			
			stmt.close();
			con.close();
			rs.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		request.getRequestDispatcher("/modify.jsp").forward(request, response);
		
	}

}
