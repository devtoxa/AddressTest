<%@page import="org.json.JSONObject"%>
<%@page import="org.json.JSONArray"%>
<%@page import="com.addr.Address"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.addr.AddressDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	request.setCharacterEncoding("utf-8");

	String field = request.getParameter("field");
	String word = request.getParameter("word");
	AddressDAO dao = AddressDAO.getInstance();
	ArrayList<Address> arr = dao.searchList(field, word);
	JSONArray jsonArray = new JSONArray();
	JSONObject countObj = new JSONObject();
	countObj.put("count",arr.size());
	for (Address ad:arr){
		JSONObject obj = new JSONObject();
		obj.put("num",ad.getNum());
		obj.put("name", ad.getName());
		obj.put("addr", ad.getAddr());
		obj.put("tel", ad.getTel());
		obj.put("zipcode", ad.getZipcode());
		jsonArray.put(obj);
	}
	JSONObject mainObj = new JSONObject();
	mainObj.put("jarrObj", arr);
	mainObj.put("countObj",countObj);
	
	out.println(mainObj.toString());
%>