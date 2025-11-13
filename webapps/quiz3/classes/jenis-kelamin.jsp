<%!
public class JenisKelaminObject {
    public int kode;
    public String nama;
}

public class JenisKelamin {
    private java.sql.Connection con;

    public JenisKelamin(java.sql.Connection con) {
        this.con = con;
    }

    public java.util.List<JenisKelaminObject> list() throws Exception {
        java.util.List<JenisKelaminObject> result = new java.util.ArrayList<>();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM jenis_kelamin");
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            JenisKelaminObject o = new JenisKelaminObject();
            o.kode = rs.getInt("kode");
            o.nama = rs.getString("nama");
            result.add(o);
        }
        rs.close();
        ps.close();
        return result;
    }

    public void insert(JenisKelaminObject j) throws Exception {
        PreparedStatement ps = con.prepareStatement("INSERT INTO jenis_kelamin (kode, nama) VALUES (?, ?)");
        ps.setInt(1, j.kode);
        ps.setString(2, j.nama);
        ps.executeUpdate();
        ps.close();
    }

    public void update(JenisKelaminObject j) throws Exception {
        PreparedStatement ps = con.prepareStatement("UPDATE jenis_kelamin SET nama=? WHERE kode=?");
        ps.setString(1, j.nama);
        ps.setInt(2, j.kode);
        ps.executeUpdate();
        ps.close();
    }

    public JenisKelaminObject get(int kode) throws Exception {
        JenisKelaminObject o = new JenisKelaminObject();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM jenis_kelamin WHERE kode=?");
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
        PreparedStatement ps = con.prepareStatement("DELETE FROM jenis_kelamin WHERE kode=?");
        ps.setInt(1, kode);
        ps.executeUpdate();
        ps.close();
    }
}
%>