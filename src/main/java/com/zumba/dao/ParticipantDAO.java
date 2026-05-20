package com.zumba.dao;

import com.zumba.model.Participant;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ParticipantDAO {

    // CREATE
    public boolean addParticipant(Participant p) throws SQLException {
        String sql = "INSERT INTO participant (pid, name, phone, email, bid) VALUES (?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, p.getPid());
            ps.setString(2, p.getName());
            ps.setString(3, p.getPhone());
            ps.setString(4, p.getEmail());
            ps.setInt(5, p.getBid());
            return ps.executeUpdate() > 0;
        }
    }

    // READ ALL
    public List<Participant> getAllParticipants() throws SQLException {
        List<Participant> list = new ArrayList<>();
        String sql = "SELECT * FROM participant";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                list.add(new Participant(
                    rs.getInt("pid"),
                    rs.getString("name"),
                    rs.getString("phone"),
                    rs.getString("email"),
                    rs.getInt("bid")
                ));
            }
        }
        return list;
    }

    // READ ONE
    public Participant getParticipantById(int pid) throws SQLException {
        String sql = "SELECT * FROM participant WHERE pid=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, pid);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Participant(
                        rs.getInt("pid"),
                        rs.getString("name"),
                        rs.getString("phone"),
                        rs.getString("email"),
                        rs.getInt("bid")
                    );
                }
            }
        }
        return null;
    }

    // UPDATE
    public boolean updateParticipant(Participant p) throws SQLException {
        String sql = "UPDATE participant SET name=?, phone=?, email=?, bid=? WHERE pid=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, p.getName());
            ps.setString(2, p.getPhone());
            ps.setString(3, p.getEmail());
            ps.setInt(4, p.getBid());
            ps.setInt(5, p.getPid());
            return ps.executeUpdate() > 0;
        }
    }

    // DELETE
    public boolean deleteParticipant(int pid) throws SQLException {
        String sql = "DELETE FROM participant WHERE pid=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, pid);
            return ps.executeUpdate() > 0;
        }
    }
}
