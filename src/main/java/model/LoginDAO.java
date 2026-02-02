package model;

public class LoginDAO {
	
	private String userid;
	private String userpw;
	
	// DB로 부터 가져온 아이디 비번이 있다고 가정 
	final String _userid="myuser";
	final String _password="12345";
	
	// 로그인시 
	public boolean checkUser() {
		
		if(userid.isEmpty() || userpw.isEmpty()) {
			System.out.println("전부 입력해 주시길 바랍니다.");
			return false;
		}
		else if(userid.equals(_userid) && userpw.equals(_password)) {
			return true;
		}
		else {
			System.out.println("아이디 혹은 비밀번호가 일치하지 않습니다.");
			return false;
		}
	}
	
	
	public String getUserid() {
		return userid;
	}
	public void setUserid(String userid) {
		this.userid = userid;
	}
	public String getUserpw() {
		return userpw;
	}
	public void setUserpw(String userpw) {
		this.userpw = userpw;
	}
	
	

}
