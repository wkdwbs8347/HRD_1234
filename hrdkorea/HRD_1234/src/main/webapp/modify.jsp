<%@page import="dto.Member"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<% 
	Member member = (Member) request.getAttribute("member");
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
		text-align: left;
		width: 350px;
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

<script>
		const validation = function(form) {
			form.custname.value = form.custname.value.trim();
			form.phone.value = form.phone.value.trim();
			form.address.value = form.address.value.trim();
			form.grade.value = form.grade.value.trim();
			form.city.value = form.city.value.trim();
			
			
			if (!form.custname.value.length) {
				alert('회원성명이 입력되지 않았습니다.');
				form.custname.focus();
				return false;
			}
			if (!form.phone.value.length) {
				alert('회원전화가 입력되지 않았습니다.');
				form.phone.focus();
				return false;
			}
			if (!form.address.value.length) {
				alert('회원주소가 입력되지 않았습니다.');
				form.address.focus();
				return false;
			}
			if (!form.grade.value.length) {
				alert('고객등급이 입력되지 않았습니다.');
				form.grade.focus();
				return false;
			}
			if (!form.city.value.length) {
				alert('도시코드가 입력되지 않았습니다.');
				form.city.focus();
				return false;
			}
			alert('회원정보 수정이 완료 되었습니다!');
			return true;
		}
</script>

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
		<h2>홈쇼핑 회원 정보 수정</h2>
		<form action="/HRD_1234/doModify" onsubmit="return validation(this);">
			<table>
				<tr>
					<th>회원번호</th>
					<td><input type="text" class="w100" name="custno" value="<%= member.getCustno() %>" readonly/></td>
				</tr>
				<tr>
					<th>회원성명</th>
					<td><input type="text" class="w100" name="custname" value="<%= member.getCustname() %>"/></td>
				</tr>
				<tr>
					<th>회원전화</th>
					<td><input type="text" class="w150" name="phone" value="<%= member.getPhone() %>"/></td>
				</tr>
				<tr>
					<th>회원주소</th>
					<td><input type="text" class="w200" name="address" value="<%= member.getAddress() %>"/></td>
				</tr>
				<tr>
					<th>가입일자</th>
					<td><input type="text" class="w100" name="joindate" value="<%= member.getJoindate() %>" readonly/></td>
				</tr>
				<tr>
					<th>고객등급[A:VIP, B:일반, C:직원]</th>
					<td><input type="text" class="w100" name="grade" value="<%= member.getGrade() %>"/></td>
				</tr>
				<tr>
					<th>도시코드</th>
					<td><input type="text" name="city" value="<%= member.getCity() %>"/></td>
				</tr>
				<tr>
					<td colspan="2" style="text-align: center;">
						<button>수정</button>
						<button type="button" onclick="location.href='/HRD_1234/memberList'">조회</button>
					</td>
				</tr>
			</table>
		</form>
	</section>
	<footer>
		&copy;저작권 어쩌구 저쩌구
	</footer>
</body>
</html>