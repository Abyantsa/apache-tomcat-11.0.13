<%!
public class ProdiObject {
    public int kode;
    public String nama;
    public int kode_jenjang;
}

public class Prodi {
    private java.sql.Connection con;

    public Prodi(java.sql.Connection con) {
        this.con = con;
    }

    public java.util.List<ProdiObject> list() throws Exception {
        java.util.List<ProdiObject> result = new java.util.ArrayList<>();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM prodi");
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            ProdiObject o = new ProdiObject();
            o.kode = rs.getInt("kode");
            o.nama = rs.getString("nama");
            o.kode_jenjang = rs.getInt("kode_jenjang");
            result.add(o);
        }
        rs.close();
        ps.close();
        return result;
    }

    public void insert(ProdiObject p) throws Exception {
        PreparedStatement ps = con.prepareStatement("INSERT INTO prodi (kode, nama, kode_jenjang) VALUES (?, ?, ?)");
        ps.setInt(1, p.kode);
        ps.setString(2, p.nama);
        ps.setInt(3, p.kode_jenjang);
        ps.executeUpdate();
        ps.close();
    }

    public void update(ProdiObject p) throws Exception {
        PreparedStatement ps = con.prepareStatement("UPDATE prodi SET nama=?, kode_jenjang=? WHERE kode=?");
        ps.setString(1, p.nama);
        ps.setInt(2, p.kode_jenjang);
        ps.setInt(3, p.kode);
        ps.executeUpdate();
        ps.close();
    }

    public ProdiObject get(int kode) throws Exception {
        ProdiObject o = new ProdiObject();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM prodi WHERE kode=?");
        ps.setInt(1, kode);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            o.kode = rs.getInt("kode");
            o.nama = rs.getString("nama");
            o.kode_jenjang = rs.getInt("kode_jenjang");
        }
        rs.close();
        ps.close();
        return o;
    }

    public void delete(int kode) throws Exception {
        PreparedStatement psDelMhs = con.prepareStatement("DELETE FROM mahasiswa WHERE kode_prodi=?");
        psDelMhs.setInt(1, kode);
        psDelMhs.executeUpdate();
        psDelMhs.close();

        PreparedStatement ps = con.prepareStatement("DELETE FROM prodi WHERE kode=?");
        ps.setInt(1, kode);
        ps.executeUpdate();
        ps.close();
    }
}
%>