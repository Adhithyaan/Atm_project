package AtmDao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import Atmbean.UserBean;

public class UserDao {

	public static Connection getConnection(){  
	    Connection con=null;  
	    try{  
	        Class.forName("com.mysql.cj.jdbc.Driver");  
	        con=DriverManager.getConnection("jdbc:mysql://localhost:3306/atmsimulate","root","root");  
	    }catch(Exception e){System.out.println(e);}  
	    return con;  
	}  
	public boolean pinvalidate(UserBean user) {

	    boolean status = false;

	    try {
	        Connection con = getConnection();

	        PreparedStatement ps = con.prepareStatement(
	            "SELECT id, name, accno, pin, balance FROM userdata WHERE accno = ? AND pin = ?"
	        );

	        ps.setInt(1, user.getAccno());
	        ps.setInt(2, user.getPin());

	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            status = true;

	           
	            user.setId(rs.getInt("id"));
	            user.setName(rs.getString("name"));
	            user.setAccno(rs.getInt("accno"));
	            user.setPin(rs.getInt("pin"));
	            user.setBalance(rs.getDouble("balance"));
	        }

	        con.close();
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return status;
	}
	
	
	
	public int updateBalance(int accno, int pin, double bal) {
         int rows =0;
	    try (Connection con = getConnection();
	         PreparedStatement ps = con.prepareStatement(
	             "UPDATE userdata SET balance = ? WHERE accno = ? AND pin = ?"
	         )) {

	        ps.setDouble(1, bal);
	        ps.setInt(2, accno);
	        ps.setInt(3, pin);

	         rows = ps.executeUpdate();
	        
	        

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return rows;
	}
	
	


	

	
	
	
	


	
}
