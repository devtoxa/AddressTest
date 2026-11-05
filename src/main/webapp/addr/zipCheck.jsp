<%@page import="com.addr.ZipCode"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.addr.AddressDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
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
			
			a:link, a:hover, a:visited {
				text-decoration : none;
				color:#000;
			}
		</style>
		<%
			request.setCharacterEncoding("utf-8");
		%>
		<script>
			$(document).ready(function(){
				$("#send").click(function(){
					sendIt();
				})  //send
				$("#dong").keydown(function(e){
					console.log(e.key)
					if(e.key == 'Enter') {
						sendIt();
					}
				})
				const sendIt = function(){
					if($("#dong").val()  == "" ){
						alert("동이름을 입력하세요")
						return false;
					}
					
					$.getJSON("zipProcess.jsp", {"dong" : $("#dong").val() },
					function (resp){
						console.log(resp);
						let str ="";
						$.each(resp, function(key, val){
							str +="<tr>"
							str +="<td>"+val.zipcode+"</td>"
							str +="<td>"+val.sido+"</td>"
							str +="<td>"+val.gugun+"</td>"
							str +="<td>"+val.dong+"</td>"
							str +="<td>"+val.bunji+"</td>"
							str +="</tr>"
						}) //each
						$("#result").html(str);
					})
					
				}
				$("#result").on("click","tr",function(){
					console.log($("td:eq(1)" , this).text());
		    		let address = $("td:eq(1)" , this).text()+"  " +
									    		$("td:eq(2)" , this).text()+"  " +
									    		$("td:eq(3)" , this).text()+"  " +
									    		$("td:eq(4)" , this).text()
		    		$(opener.document).find("#zipcode").val($("td:eq(0)" , this).text());
		    		$(opener.document).find("#addr").val(address);
		    		self.close();
				});
			});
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
									[ 우편번호 찾기 ]
								</div>
								<div style="display:inline-block;position:absolute;right:0;top:0;">
									_&nbsp;&nbsp;□&nbsp;&nbsp;X&nbsp;
								</div>
							</div>
						</th>
					</tr>
					<tr>
						<td colspan="5">동이름 입력 :
							<input type="text" name="dong" id="dong">
							<input type="button" value="검색" id="send">
						</td>
					</tr>
					</thead>
				<tbody style="border:1px solid rgb(240,240,240)" id="result">
					
				</tbody>
			</table>
		</div>

	</body>
</html>