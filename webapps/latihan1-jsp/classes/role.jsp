<%!
public class RoleObject {
    public int kode;
    public String nama;
}

public class Role {
    private java.sql.Connection con;

    public Role(java.sql.Connection con) {
        this.con = con;
    }

    public java.util.List<RoleObject> list() throws Exception {
        java.util.List<RoleObject> result = new java.util.ArrayList<>();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM role");
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            RoleObject o = new RoleObject();
            o.kode = rs.getInt("kode");
            o.nama = rs.getString("nama");
            result.add(o);
        }
        rs.close();
        ps.close();
        return result;
    }

    public void insert(RoleObject r) throws Exception {
        PreparedStatement ps = con.prepareStatement("INSERT INTO role (kode, nama) VALUES (?, ?)");
        ps.setInt(1, r.kode);
        ps.setString(2, r.nama);
        ps.executeUpdate();
        ps.close();
    }

    public void update(RoleObject r) throws Exception {
        PreparedStatement ps = con.prepareStatement("UPDATE role SET nama=? WHERE kode=?");
        ps.setString(1, r.nama);
        ps.setInt(2, r.kode);
        ps.executeUpdate();
        ps.close();
    }

    public RoleObject get(int kode) throws Exception {
        RoleObject o = new RoleObject();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM role WHERE kode=?");
        ps.setInt(1, kode);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            o.kode = rs.getInt("kode");
            o.nama = rs.getString("nama");
        }
        rs.close();
        ps.close();
        return o;
    }

    public void delete(int kode) throws Exception {
        PreparedStatement ps = con.prepareStatement("DELETE FROM role WHERE kode=?");
        ps.setInt(1, kode);
        ps.executeUpdate();
        ps.close();
    }
}
%>