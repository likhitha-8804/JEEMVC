package com.Model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;
import java.util.Vector;


public class DAO {
	public static Connection mycon() {
		Connection con=null;
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			String url="jdbc:mysql://localhost:3306/ksrm";
			String user="root";
			String pass="root";
			
			con=DriverManager.getConnection(url,user,pass);
		}catch (Exception e) {
			e.printStackTrace();
			
		}
		return con;
		
	}
	public static int insert(Data d )  {
		int res=0;
		
		
		try {
			Connection con=DAO.mycon();
			String sql="insert into jeemvc2 values(?,?,?,?,?,?)";
			PreparedStatement pst=con.prepareStatement(sql);
			pst.setInt(1,d.getUserId());
			pst.setString(2,d.getPassword());
			pst.setString(3, d.getFulname());
			pst.setString(4, d.getEmail());
			pst.setLong(5, d.getPhoneNo());
			pst.setString(6, d.getGender());
			res=pst.executeUpdate();
			
		}catch (Exception e) {
			e.printStackTrace();
			
		}
		return res;
	}
		 public static List validate(Data d) {
			List li=new Vector();
			Connection con=DAO.mycon();
			try {
				String sql1 ="select userid,password from jeemvc2 where userid=?";
				PreparedStatement pst=con.prepareStatement(sql1);
				pst.setInt(1,d.getUserId());
				
				ResultSet rs=pst.executeQuery();
				while(rs.next()) {
					li.add(rs.getInt("userid"));
					li.add(rs.getString("password"));
				}
			
			}catch (Exception e) {
				e.printStackTrace(); }
			 
			return li;
		 }
			
			public static List fetch(Data d) {
				List li=new Vector();
			
				try {
					Connection con=DAO.mycon();
					String sql1="select * from jeemvc2 where userid=?";
					PreparedStatement pst=con.prepareStatement(sql1);
					pst.setInt(1, d.getUserId());
					ResultSet rs=pst.executeQuery();
					Data d2=new Data();
					while(rs.next()) {
						d2.setUserId(rs.getInt("userid"));
						d2.setPassword(rs.getString("password"));
						d2.setFulname(rs.getString("fullname"));
						d2.setEmail(rs.getString("email"));
						d2.setPhoneNo(rs.getLong("phoneno"));
						d2.setGender(rs.getString("gender"));
						li.add(d2);
						
						
					
					}
				
			} catch(Exception e) {
				e.printStackTrace();
				
			}
            return li;
		 
	}
    public static int update(Data d) {
    	int res=0;
    	try {
    		Connection con=DAO.mycon();
    		String sql1="update jeemvc2 set password=?,fullname=?,email=?,phoneno=?,gender=?"
    				+ "where userid=?";
    		PreparedStatement pst=con.prepareStatement(sql1);
    		
			pst.setString(1,d.getPassword());
			pst.setString(2, d.getFulname());
			pst.setString(3, d.getEmail());
			pst.setLong(4, d.getPhoneNo());
			pst.setString(5, d.getGender());
			pst.setInt(6,d.getUserId());
			res=pst.executeUpdate();
    	} catch (Exception e) {
    		e.printStackTrace();
    	}
		return res;
    	
    }
    public static int delete(Data d) {
    	int res=0;
    	try {
    		Connection con=DAO.mycon();
    		String sql1="delete from jeemvc2 where userid=?";
    		PreparedStatement pst=con.prepareStatement(sql1);
    		pst.setInt(1, d.getUserId());
    		res=pst.executeUpdate();
    	}catch(Exception e) {
    		e.printStackTrace();
    	}
		
    	 return res;
    }
    

}
