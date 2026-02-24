package hrd_1234;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dto.Member;

@WebServlet("/salesList")
public class SalesListServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/HRD_1234","root","1234");
			Statement stmt = con.createStatement();
			
			
			String sql = "SELECT m.custno, m.custname, m.grade, SUM(mn.price) AS 'sales'";
			sql += " FROM member_tbl_02 AS m";
			sql += " INNER JOIN money_tbl_02 AS mn";
			sql += " ON m.custno = mn.custno";
			sql += " GROUP BY m.custno";
			sql += " ORDER BY SUM(mn.price) DESC";
			
			ResultSet rs = stmt.executeQuery(sql);
			
			
			List<Map<String, Object>> salesListMap = new ArrayList<>(); 
			
			while(rs.next()) {
				Map<String, Object> map = new HashMap<>();
				map.put("custno", rs.getInt("custno"));
				map.put("custname", rs.getString("custname"));
				map.put("grade", rs.getString("grade"));
				map.put("sales", rs.getInt("sales"));
				salesListMap.add(map);
			}
			request.setAttribute("salesListMap", salesListMap);
			
			stmt.close();
			con.close();
			rs.close();
		} catch (Exception e) {
			e.printStackTrace();
		}
		
		request.getRequestDispatcher("/salesList.jsp").forward(request, response);
		
	}

}
