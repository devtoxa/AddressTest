<%@page import="java.util.ArrayList"%>
<%@page import="com.addr.Address"%>
<%@page import="com.addr.AddressDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%
	request.setCharacterEncoding("utf-8");

	AddressDAO dao = AddressDAO.getInstance();
	ArrayList<Address> arr = dao.addressList();
%>
<!DOCTYPE html>
<html lang="en">
	<head>
		<meta charset="UTF-8">
		<meta name="viewport" content="width=device-width, initial-scale=1">
		<title>Bootstrap Example</title>
		<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet">
		<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"></script>
		<script src="https://code.jquery.com/jquery-4.0.0.min.js"></script>
		<style>
        	@import url('https://fonts.googleapis.com/css2?family=Do+Hyeon&family=Gowun+Dodum&display=swap');
        	body {
				font-family:'Gowun Dodum';        		
        	}
        	button{
        		border:1px solid black;
        	}
        	input[type="text"] {
        		border:1px solid black;
        		outline-style: none;
        	}
        	
        </style>
        <script>
			$(document).ready(function(){
				const search = function(){
					$.ajax({
						type : "get",
						url : "searchProcess.jsp",
						data : {
							 "field" : $("#field").val(),
							 "word" : $("#word").val()
						},
						success:function(resp){
							const d = JSON.parse(resp);
							let str ="";
							$.each(d.jarrObj, function(key, val){
								str += "<tr>"
								
								str += "<td>"
								str+= val.num;
								str += "</td>"
								str += "<td>"
								str+= '<a href="detail.jsp?num='+val.num+'">'+val.name+'</a>';
								str += "</td>"
								str += "<td>"
								str+= val.zipcode;
								str += "</td>"
								str += "<td>"
								str+= val.addr;
								str += "</td>"
								str += "<td>"
								str+= val.tel;
								str += "</td>"								
								str += "</tr>"
							})
							$("table tbody").html(str);
							$("#cnt").text(d.countObj.count);
						},
						error : function(e){
							alert("error : " + e)
						}
					})  //ajax
				}
				$("#searchBtn").click(function(){
					search();
				}) //searchBtn
				search();
			})  //document
		</script>
	</head>
	<body>
		<div class="container mt-3">
			<table class="table table-hover">
			
				<thead>
					<tr>
						<th colspan="5" style="background-color:rgb(240,240,240);height:40px;position:relative;">
							<div style="width:100%;height:100%;position:relative;">
								<div style="display:inline-block;position:absolute;left:0;top:0;">
									<span style="color:rgb(240,40,40)">●</span>
									<span style="color:rgb(240,150,0)">●</span>
									<span style="color:rgb(20,240,20)">●</span>
								</div>
								<div style="display:inline-block;position:absolute;left:100px;top:0;">
									[ 전체 리스트 <span id="cnt"></span>]
								</div>
								<div style="display:inline-block;position:absolute;right:0;top:0;">
									_&nbsp;&nbsp;□&nbsp;&nbsp;X&nbsp;
								</div>
							</div>
						</th>
					</tr>
					<tr style="border:1px solid rgb(240,240,240)">
						<th>번호</th>
						<th>이름</th>
						<th>주소</th>
						<th>우편번호</th>
						<th>전화번호</th>
					</tr>
				</thead>
				<tbody style="border:1px solid rgb(240,240,240)">
					<%
						for (Address ad : arr) {
					%>
					<tr>
						<td><%=ad.getNum()%></td>
						<td><a href="detail.jsp?num=<%=ad.getNum()%>"><%=ad.getName()%></a></td>
						<td><%=ad.getAddr()%></td>
						<td><%=ad.getZipcode()%></td>
						<td><%=ad.getTel()%></td>
					</tr>
					<%
						}
					%>
				</tbody> 
			</table>
			<div style="text-align:right">
				<form id="sfrm">
			<!-- 
				<form action="list.jsp" id="sfrm">
			 -->
				<select name="field" id="field">
					<option value="name">이름</option>
					<option value="tel">전화번호</option>
				</select>
				<input type="text" name="word" id="word" value="">
				<input type="button" value="검색"  id="searchBtn"/>
	       		<button type="button" onclick="location.href='list.jsp'">전체 리스트</button>
	       		<button type="button" onclick="location.href='insert.jsp'">추가하기</button>
			</form>
			</div>
		</div>
	</body>
</html>