<%!
public class UserObject {
    public String username;
    public String password;
    public int kode_role;
}

public class UserLogin {
    public String username;
    public String password;
}

public class User {
    private java.sql.Connection con;

    public User(java.sql.Connection con) {
        this.con = con;
    }

    private String md5(String s) throws Exception {
        if (s == null) s = "";
        java.security.MessageDigest md = java.security.MessageDigest.getInstance("MD5");
        md.update(s.getBytes());
        byte[] digest = md.digest();
        StringBuilder sb = new StringBuilder();
        for (byte b : digest) {
            sb.append(String.format("%02x", b & 0xff));
        }
        return sb.toString();
    }

    public boolean login(UserLogin u) throws Exception {
        PreparedStatement ps = con.prepareStatement("SELECT * FROM user WHERE username=? AND password=?");
        ps.setString(1, u.username);
        ps.setString(2, md5(u.password));
        ResultSet rs = ps.executeQuery();
        boolean result = rs.next();
        rs.close();
        ps.close();
        return result;
    }

    public java.util.List<UserObject> list() throws Exception {
        java.util.List<UserObject> result = new java.util.ArrayList<>();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM user");
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            UserObject o = new UserObject();
            o.username = rs.getString("username");
            o.password = rs.getString("password");
            o.kode_role = rs.getInt("kode_role");
            result.add(o);
        }
        rs.close();
        ps.close();
        return result;
    }

    public java.util.List<UserObject> listByKodeRole(int kode_role) throws Exception {
        java.util.List<UserObject> result = new java.util.ArrayList<>();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM user WHERE kode_role=?");
        ps.setInt(1, kode_role);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            UserObject o = new UserObject();
            o.username = rs.getString("username");
            o.password = rs.getString("password");
            o.kode_role = rs.getInt("kode_role");
            result.add(o);
        }
        rs.close();
        ps.close();
        return result;
    }

    public void insert(UserObject o) throws Exception {
        PreparedStatement ps = con.prepareStatement("INSERT INTO user (username, password, kode_role) VALUES (?, ?, ?)");
        ps.setString(1, o.username);
        ps.setString(2, md5(o.password));
        ps.setInt(3, o.kode_role);
        ps.executeUpdate();
        ps.close();
    }

    public void updatePassword(String username, String password) throws Exception {
        PreparedStatement ps = con.prepareStatement("UPDATE user SET password=? WHERE username=?");
        ps.setString(1, md5(password));
        ps.setString(2, username);
        ps.executeUpdate();
        ps.close();
    }

    public void updateKodeRole(String username, int kode_role) throws Exception {
        PreparedStatement ps = con.prepareStatement("UPDATE user SET kode_role=? WHERE username=?");
        ps.setInt(1, kode_role);
        ps.setString(2, username);
        ps.executeUpdate();
        ps.close();
    }

    public UserObject get(String username) throws Exception {
        UserObject o = new UserObject();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM user WHERE username=?");
        ps.setString(1, username);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            o.username = rs.getString("username");
            o.password = rs.getString("password");
            o.kode_role = rs.getInt("kode_role");
        }
        rs.close();
        ps.close();
        return o;
    }

    public void delete(String username) throws Exception {
        PreparedStatement psDelMhs = con.prepareStatement("DELETE FROM mahasiswa WHERE username=?");
        psDelMhs.setString(1, username);
        psDelMhs.executeUpdate();
        psDelMhs.close();

        PreparedStatement ps = con.prepareStatement("DELETE FROM user WHERE username=?");
        ps.setString(1, username);
        ps.executeUpdate();
        ps.close();
    }
}
%>