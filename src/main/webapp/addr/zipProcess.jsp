<%@page import="org.json.JSONArray"%>
<%@page import="org.json.JSONObject"%>
<%@page import="com.addr.ZipCode"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.addr.AddressDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
	request.setCharacterEncoding("utf-8");
	String dong = request.getParameter("dong");
	System.out.println(dong);
	AddressDAO dao = AddressDAO.getInstance();
	ArrayList<ZipCode> zarr = dao.zipcodeRead(dong);
	// java zarr ==> json
	
	JSONArray jsonArray = new JSONArray();
	for (ZipCode z:zarr){
		JSONObject obj = new JSONObject();
		obj.put("zipcode",z.getZipcode());
		obj.put("sido",z.getSido());
		obj.put("gugun",z.getGugun());
		obj.put("dong",z.getDong());
		obj.put("bunji",z.getBunji());
		jsonArray.put(obj);
	}
	System.out.println(jsonArray.toString());
	out.println(jsonArray.toString());
%>