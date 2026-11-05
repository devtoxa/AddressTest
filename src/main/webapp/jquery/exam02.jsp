<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>Insert title here</title>
		<script src="https://code.jquery.com/jquery-4.0.0.min.js"></script>
		<script>
			$(document).ready(function(){
				$("#getBtn").click(function(){
					$.get(
					"process.jsp",
					{
						"id" : $("#id").val(),
						"pwd":$("#pwd").val()
					},
					function(resp){
						alert(resp);
						$("#result").html(resp);
					}
					)
				});
				$("#ajaxBtn").click(function(){
					$.ajax({
						type : "get",
						url : "process.jsp",
						data : {
							id : $("#id").val(),
							pwd : $("#pwd").val(),
							method : "get"
						},
						success : function(resp){
							$("#result").html(resp)
						},
						error : function(e){
							alert(e+"error")
						}
					})}); //ajax
					
			});
			
				
			</script>
		</head>
		<body>
			<form>
				id : <input type="text" name="id" id="id"><br>
				pwd : <input type="password" name="pwd" id="pwd"><br>
				<button type="button" id="getBtn">전송</button>
				<button type="button" id="ajaxBtn">ajax전송</button>
				<hr>
				<div id="result">

				</div>
			</form>

		</body>
	</html>