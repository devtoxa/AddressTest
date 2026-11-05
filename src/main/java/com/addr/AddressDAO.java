package com.addr;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

import javax.naming.Context;
import javax.naming.InitialContext;
import javax.sql.DataSource;

public class AddressDAO {
	private static AddressDAO instance;

	public static AddressDAO getInstance() {
		if (instance == null) {
			instance = new AddressDAO();
		}
		return instance;
	}

	// JNDI
	private Connection getConnection() throws Exception {
		Context initCtx = new InitialContext();
		Context envCtx = (Context) initCtx.lookup("java:comp/env");
		DataSource ds = (DataSource) envCtx.lookup("jdbc/jsp");
		return ds.getConnection();
	}

	public int addressInsert(Address address) {
		Connection con = null;
		PreparedStatement ps = null;
		int result = -1;
		try {
			con = getConnection();
			String sql = "insert into address(num, name, addr, zipcode, tel) values(address_seq.nextval,?, ?, ?, ?)";
			ps = con.prepareStatement(sql);
			ps.setString(1, address.getName());
			ps.setString(2, address.getAddr());
			ps.setString(3, address.getZipcode());
			ps.setString(4, address.getTel());
			result = ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
		closeConnection(null, null, ps, con);
		return result;
	}

	private void closeConnection(ResultSet rs, Statement st, PreparedStatement ps, Connection con) {
		try {
			if (rs != null) {
				rs.close();
			}
			if (st != null) {
				st.close();
			}
			if (ps != null) {
				ps.close();
			}
			if (con != null) {
				con.close();
			}
		} catch (SQLException e) {
			throw new RuntimeException(e);
		}
	}

	public ArrayList<ZipCode> zipcodeRead(String dong) {
		Connection con = null;
		Statement st = null;
		ResultSet rs = null;
		ArrayList<ZipCode> zarr = new ArrayList<>();
		try {
			con = getConnection();
			st = con.createStatement();

			String sql = "select * from zipcode where dong like '%" + dong + "%'";
			rs = st.executeQuery(sql);
			while (rs.next()) {
				ZipCode zipCode = new ZipCode();
				zipCode.setZipcode(rs.getString("zipcode"));
				zipCode.setSido(rs.getString("sido"));
				zipCode.setGugun(rs.getString("gugun"));
				zipCode.setDong(rs.getString("dong"));
				zipCode.setBunji(rs.getString("bunji"));
				zipCode.setSeq(rs.getInt("seq"));
				zarr.add(zipCode);
				System.out.println(zarr.size());
			}
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			closeConnection(rs, st, null, con);
		}
		return zarr;
	}

	public int addressDelete(int num) {
		Connection con = null;
		PreparedStatement ps= null;
		int result = -1;
		try {
			con = getConnection();
			String sql = "delete from address where num = ?";
			ps= con.prepareStatement(sql);
			ps.setInt(1, num);
			result = ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			closeConnection(null, null, ps, con);
		}
		return result;

	}

	public int addressUpdate(Address ad) {
		// Connection, Statement , PreparedStatement
		Connection con = null;
		PreparedStatement ps = null;
		int result = -1;
		try {
			con = getConnection();
			String sql = "update address set name =?, addr=?, tel=?, zipcode=? where num=?";
			ps = con.prepareStatement(sql);
			ps.setString(1, ad.getName());
			ps.setString(2, ad.getAddr());
			ps.setString(3, ad.getTel());
			ps.setString(4, ad.getZipcode());
			ps.setInt(5, ad.getNum());
			result = ps.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			closeConnection(null, null, ps, con);
		}
		return result;
	}

	public int addressCount(String field, String word) {
		Connection con = null;
		Statement st = null;
		ResultSet rs = null;
		int count = -1;
		String sql = null;
		try {
			con = getConnection();
			if (word.equals("")) {
				sql = "select count(*) from address";
			} else {
				sql = "select count(*) from address where " + field + " like '%" + word + "%'";

			}
			st = con.createStatement();
			rs = st.executeQuery(sql);

			if (rs.next()) {
				count = rs.getInt(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			closeConnection(rs, st, null, con);
		}
		return count;
	}
	public int searchCount(String field, String word) {
		Connection con = null;
		Statement st = null;
		ResultSet rs = null;
		int count = -1;
		String sql = null;
		try {
			con = getConnection();
			if (word.equals("")) {
				sql = "select count(*) from address";
			} else {
				sql = "select count(*) from address where " + field + " like '%" + word + "%'";

			}
			st = con.createStatement();
			rs = st.executeQuery(sql);

			if (rs.next()) {
				count = rs.getInt(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			closeConnection(rs, st, null, con);
		}
		return count;
	}
	public Address addressView(int num) {
		Connection con = null;
		Statement st = null;
		ResultSet rs = null;

		Address addr = null;
		try {
			con = getConnection();
			String sql = "select * from address where num =" + num;
			st = con.createStatement();

			rs = st.executeQuery(sql);

			if (rs.next()) {
				addr = new Address();
				addr.setAddr(rs.getString("addr"));
				addr.setName(rs.getString("name"));
				addr.setNum(rs.getInt("num"));
				addr.setTel(rs.getString("tel"));
				addr.setZipcode(rs.getString("zipcode"));
			}
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			closeConnection(rs, st, null, con);
			// con, st, rs close()
		}
		return addr;
	}

	public ArrayList<Address> addressList(String field, String word) {
		Connection con = null;
		Statement st = null;
		ResultSet rs = null;
		ArrayList<Address> arr = new ArrayList<>();
		try {
			con = getConnection();
			String sql = null;
			if (word.equals("")) {
				sql = "select * from address";
			} else {
				sql = "select * from address where " + field + " like '%" + word + "%'";
			}
			st = con.createStatement();
			rs = st.executeQuery(sql);
			while (rs.next()) {
				Address addr = new Address();
				addr.setAddr(rs.getString("addr"));
				addr.setName(rs.getString("name"));
				addr.setNum(rs.getInt("num"));
				addr.setTel(rs.getString("tel"));
				addr.setZipcode(rs.getString("zipcode"));
				arr.add(addr);
			}
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			closeConnection(rs, st, null, con);
			// con, st, rs close()
		}
		return arr;
	}
	public ArrayList<Address> addressList() {
		Connection con = null;
		Statement st = null;
		ResultSet rs = null;
		ArrayList<Address> arr = new ArrayList<>();
		try {
			con = getConnection();
			String sql = null;
				sql = "select * from address";
			st = con.createStatement();
			rs = st.executeQuery(sql);
			while (rs.next()) {
				Address addr = new Address();
				addr.setAddr(rs.getString("addr"));
				addr.setName(rs.getString("name"));
				addr.setNum(rs.getInt("num"));
				addr.setTel(rs.getString("tel"));
				addr.setZipcode(rs.getString("zipcode"));
				arr.add(addr);
			}
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			closeConnection(rs, st, null, con);
			// con, st, rs close()
		}
		return arr;
	}
	public ArrayList<Address> searchList(String field, String word) {
		Connection con = null;
		Statement st = null;
		ResultSet rs = null;
		ArrayList<Address> arr = new ArrayList<>();
		try {
			con = getConnection();
			String sql = null;
			if (word.equals("")) {
				sql = "select * from address";
			} else {
				sql = "select * from address where " + field + " like '%" + word + "%'";
			}
			st = con.createStatement();
			rs = st.executeQuery(sql);
			while (rs.next()) {
				Address addr = new Address();
				addr.setAddr(rs.getString("addr"));
				addr.setName(rs.getString("name"));
				addr.setNum(rs.getInt("num"));
				addr.setTel(rs.getString("tel"));
				addr.setZipcode(rs.getString("zipcode"));
				arr.add(addr);
			}
		} catch (Exception e) {
			e.printStackTrace();
		} finally {
			closeConnection(rs, st, null, con);
			// con, st, rs close()
		}
		return arr;
	}
}
