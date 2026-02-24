<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
	}
	
	h2 {
		margin: 0;
		text-align: center;
		padding: 10px 0;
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
		<h2>쇼핑몰회원관리 프로그램</h2>
		<p>쇼핑몰 회원정보와 회원매출정보 데이터베이스를 구축하고 회원관리 프로그램을 작성하는 프로그램이다.</p>
		<p>프로그램 작성순서</p>
		<p>1.회원정보 테이블을 생성한다.</p>
		<p>2.매출정보 테이블을  생성한다.</p>
		<p>3.회원정보,매출정보 테이블에 제시된 문제지와 참조데이터를 추가 생성한다.</p>
		<p>4.회원정보 입력 화면프로그램을 작성한다.</p>
		<p>5.회원정보 조회 프로그램을 작성한다.</p>
		<p>6.회원매출정보 조회 프로그램을 작성한다.</p>
	</section>
	<footer>
		&copy;저작권 어쩌구 저쩌구
	</footer>
</body>
</html>