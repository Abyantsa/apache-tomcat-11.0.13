<%!
public class MahasiswaObject {
    public String nim;
    public String nama;
    public int kode_jenis_kelamin;
    public int kode_prodi;
    public String username;

    public String[] header() {
        return new String[]{"nim", "nama", "kode_jenis_kelamin", "kode_prodi", "username"};
    }
}

public class MahasiswaImportError {
    public int baris;
    public String nim;
    public String message;
}

public class Mahasiswa {
    private java.sql.Connection con;

    public Mahasiswa(java.sql.Connection con) {
        this.con = con;
    }

    public java.util.List<MahasiswaObject> list() throws Exception {
        java.util.List<MahasiswaObject> result = new java.util.ArrayList<>();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM mahasiswa");
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            MahasiswaObject o = new MahasiswaObject();
            o.nim = rs.getString("nim");
            o.nama = rs.getString("nama");
            o.kode_jenis_kelamin = rs.getInt("kode_jenis_kelamin");
            o.kode_prodi = rs.getInt("kode_prodi");
            o.username = rs.getString("username");
            result.add(o);
        }
        rs.close();
        ps.close();
        return result;
    }

    public void insert(MahasiswaObject o) throws Exception {
        PreparedStatement ps = con.prepareStatement("INSERT INTO mahasiswa (nim, nama, kode_jenis_kelamin, kode_prodi, username) VALUES (?, ?, ?, ?, ?)");
        ps.setString(1, o.nim);
        ps.setString(2, o.nama);
        ps.setInt(3, o.kode_jenis_kelamin);
        ps.setInt(4, o.kode_prodi);
        ps.setString(5, o.username);
        ps.executeUpdate();
        ps.close();
    }

    public void update(MahasiswaObject o) throws Exception {
        PreparedStatement ps = con.prepareStatement("UPDATE mahasiswa SET nama=?, kode_jenis_kelamin=?, kode_prodi=?, username=? WHERE nim=?");
        ps.setString(1, o.nama);
        ps.setInt(2, o.kode_jenis_kelamin);
        ps.setInt(3, o.kode_prodi);
        ps.setString(4, o.username);
        ps.setString(5, o.nim);
        ps.executeUpdate();
        ps.close();
    }

    public MahasiswaObject get(String nim) throws Exception {
        MahasiswaObject o = new MahasiswaObject();
        PreparedStatement ps = con.prepareStatement("SELECT * FROM mahasiswa WHERE nim=?");
        ps.setString(1, nim);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            o.nim = rs.getString("nim");
            o.nama = rs.getString("nama");
            o.kode_jenis_kelamin = rs.getInt("kode_jenis_kelamin");
            o.kode_prodi = rs.getInt("kode_prodi");
            o.username = rs.getString("username");
        }
        rs.close();
        ps.close();
        return o;
    }

    public void delete(String nim) throws Exception {
        PreparedStatement ps = con.prepareStatement("DELETE FROM mahasiswa WHERE nim=?");
        ps.setString(1, nim);
        ps.executeUpdate();
        ps.close();
    }

    public void upsert(MahasiswaObject o) throws Exception {
        PreparedStatement ps = con.prepareStatement("SELECT nim FROM mahasiswa WHERE nim=?");
        ps.setString(1, o.nim);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            rs.close();
            ps.close();
            update(o);
        } else {
            rs.close();
            ps.close();
            insert(o);
        }
    }
}
%>