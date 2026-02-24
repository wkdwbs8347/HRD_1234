<%@page import="java.util.Map"%>
<%@page import="java.util.ArrayList"%>
<%@page import="dto.Member"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
	List<Map<String,Object>> salesListMap = (List<Map<String,Object>>) request.getAttribute("salesListMap");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
	body {
		margin: 0;
		padding: 0;
	}
	
	a {
		color: inherit;
		text-decoration: none;
	}
	
	h1 , footer {
		margin: 0;
		background-color: rgb(34, 44, 185);
		padding: 10px;
		text-align: center;
		color: white;
	}
	
	nav {
		display: flex;
		background-color: rgb(60, 85, 211);
		color: white;
	}
	
	nav > div {
		padding: 5px 20px;
	}
	
	#home {
		margin-left: 10px;
	}
	
	section {
		background-color: rgb(184, 195, 255);
		height: 600px;
		text-align: center;
	}
	
	h2 {
		margin: 0;
		text-align: center;
		padding: 20px 0;
	}
	
	table {
		margin: 0 auto;
	}
	
	table, th, td {
		border: 1px solid rgb(110, 110, 110);
		border-collapse: collapse;
	}
	
	td {
		text-align: center;
	}
	
	
	.w100 {
		width: 100px;
	}
	
	.w150 {
		width: 150px;
	}
	
	.w200 {
		width: 200px;
	}
	
	.w250 {
		width: 250px;
	}
	
	.w300 {
		width: 300px;
	}
	
	
</style>
</head>
<body>
	<header>
		<h1>쇼핑몰 회원관리 ver1.0</h1>
	</header>
	<nav>
		<div><a href="/HRD_1234/join">회원등록</a></div>
		<div><a href="/HRD_1234/memberList">회원목록조회/수정</a></div>
		<div><a href="/HRD_1234/salesList">회원매출조회</a></div>
		<div id="home"><a href="/HRD_1234/home">홈으로</a></div>
	</nav>
	<section>
		<h2>회원매출조회</h2>
			<table>
				<tr>
					<th>회원번호</th>
					<th>회원성명</th>
					<th>고객등급</th>
					<th>매출</th>
				</tr>
				<% for(Map<String,Object> salesMap : salesListMap) { %>
				<tr>
					<td class="w100"><%= (int) salesMap.get("custno") %></td>
					<td class="w100"><%= (String) salesMap.get("custname") %></td>
					<td class="w150"><%= "A".equals((String) salesMap.get("grade")) ? "VIP" :
										"B".equals((String) salesMap.get("grade")) ? "일반" : "직원"
						%></td>
					<td class="w150"><%= (int) salesMap.get("sales") %></td>
				</tr>
				<% } %>
			</table>
	</section>
	<footer>
		&copy;저작권 어쩌구 저쩌구
	</footer>
</body>
</html>