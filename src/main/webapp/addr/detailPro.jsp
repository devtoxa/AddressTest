<%@page import="org.json.JSONObject"%>
<%@page import="org.json.JSONArray"%>
<%@page import="com.addr.Address"%>
<%@page import="com.addr.AddressDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%
    request.setCharacterEncoding("utf-8");
	AddressDAO dao =AddressDAO.getInstance();
    int num = Integer.parseInt(request.getParameter("num"));
    Address ad =dao.addressView(num);
%>
<%
JSONObject obj = new JSONObject();
obj.put("num",ad.getNum());
obj.put("name", ad.getName());
obj.put("addr", ad.getAddr());
obj.put("tel", ad.getTel());
out.println(obj.toString());
%>