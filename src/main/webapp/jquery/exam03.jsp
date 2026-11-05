<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Insert title here</title>
        <script src="https://code.jquery.com/jquery-4.0.0.min.js"></script>
    </head>
    <body>
        <button id="b1">결과1</button>
        <button id="b2">결과2</button>
        <button id="b3">결과3</button>
        <button id="b4">결과4</button>
        <div id="result"></div>
        <script>
            $("#b1").click(function(){
                $.get("test.txt", function (resp, status) {
                    let str = "데이터 : " + resp + "상태 :" + status;
                    $("#result").text(str);
                })
            })  //b1
            
            $("#b2").click(function(){
                $.get("test.txt", function (resp) {
                    const d = JSON.parse(resp);
                    alert(d.length);
                    let str = "";
                    for (let i = 0; i < d.length; i++) {
                        console.log("picture:" + d[i].picture);
                        str += d[i].irum+"<br>";
                        str += d[i].memberNumber+"<br>";
                    }
                    console.log(str);
                    $("#result").html(str);
                })
                
            }) //b2
            
            $("#b3").click(function(){
            	let str = "";
            	$.getJSON("test.txt",function(resp){
            		$.each(resp , function(key,val){
            			str += "회원번호 : "+val. memberNumber+"<br>"
            			str += "이름 : "+val. irum+"<br>"
            			str += "사진 : "+val. picture+"<br><br>"
            		})
            		$("#result").html(str)
            	})
            }) //b3
            $("#b4").click(function(){
            	$.ajax({
            		type:"get",
            		url : "test.txt",
            		success : function(resp){
            			let str = "";
            			const d = JSON.parse(resp);
            			$.each(d, function(key, val){
            				str += "번호 : "+val. memberNumber+"<br>"
            				str += "성명 : "+val. irum+"<br>"
            				str += "그림 : "+val. picture+"<br><br>"
            			})
            			$("#result").html(str)
            		}
            	})
            })
            
        </script>
    </body>
</html>