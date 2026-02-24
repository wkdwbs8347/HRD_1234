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

@WebServlet("/join")
public class JoinServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/HRD_1234","root","1234");
			Statement stmt = con.createStatement();
			
			String sql = "SELECT custno, NOW() as 'joindate' FROM member_tbl_02 ORDER BY custno DESC limit 1;";
			
			ResultSet rs = stmt.executeQuery(sql);
			
			
			while(rs.next()) {
				int custNo = rs.getInt("custno");
				String joinDate = rs.getString("joindate");
				
				request.setAttribute("custNo", custNo);
				request.setAttribute("joinDate", joinDate);
			}
			
			stmt.close();
			con.close();
			rs.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		request.getRequestDispatcher("/join.jsp").forward(request, response);
		
	}

}
