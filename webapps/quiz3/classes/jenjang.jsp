<%!
public class JenjangObject {
    public int kode;
    public String nama;
}

public class Jenjang {
    private java.sql.Connection con;

    public Jenjang(java.sql.Connection con) {
        this.con = con;
    }

    public java.util.List<JenjangObject> list() throws Exception {
        java.util.List<JenjangObject> result = new java.util.ArrayList<>();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM jenjang");
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            JenjangObject o = new JenjangObject();
            o.kode = rs.getInt("kode");
            o.nama = rs.getString("nama");
            result.add(o);
        }
        rs.close();
        ps.close();
        return result;
    }

    public void insert(JenjangObject o) throws Exception {
        PreparedStatement ps = con.prepareStatement("INSERT INTO jenjang (kode, nama) VALUES (?, ?)");
        ps.setInt(1, o.kode);
        ps.setString(2, o.nama);
        ps.executeUpdate();
        ps.close();
    }

    public void update(JenjangObject o) throws Exception {
        PreparedStatement ps = con.prepareStatement("UPDATE jenjang SET nama=? WHERE kode=?");
        ps.setString(1, o.nama);
        ps.setInt(2, o.kode);
        ps.executeUpdate();
        ps.close();
    }

    public JenjangObject get(int kode) throws Exception {
        JenjangObject o = new JenjangObject();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM jenjang WHERE kode=?");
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
        PreparedStatement ps = con.prepareStatement("DELETE FROM jenjang WHERE kode=?");
        ps.setInt(1, kode);
        ps.executeUpdate();
        ps.close();
    }
}
%>