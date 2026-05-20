package com.zumba.dao;

import com.zumba.model.Batch;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BatchDAO {

    // CREATE
    public boolean addBatch(Batch b) throws SQLException {
        String sql = "INSERT INTO batch (bid, batch_name, timing) VALUES (?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, b.getBid());
            ps.setString(2, b.getBatchName());
            ps.setString(3, b.getTiming());
            return ps.executeUpdate() > 0;
        }
    }

    // READ ALL
    public List<Batch> getAllBatches() throws SQLException {
        List<Batch> list = new ArrayList<>();
        String sql = "SELECT * FROM batch";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                list.add(new Batch(
                    rs.getInt("bid"),
                    rs.getString("batch_name"),
                    rs.getString("timing")
                ));
            }
        }
        return list;
    }

    // READ ONE
    public Batch getBatchById(int bid) throws SQLException {
        String sql = "SELECT * FROM batch WHERE bid = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, bid);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Batch(
                        rs.getInt("bid"),
                        rs.getString("batch_name"),
                        rs.getString("timing")
                    );
                }
            }
        }
        return null;
    }

    // UPDATE
    public boolean updateBatch(Batch b) throws SQLException {
        String sql = "UPDATE batch SET batch_name=?, timing=? WHERE bid=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, b.getBatchName());
            ps.setString(2, b.getTiming());
            ps.setInt(3, b.getBid());
            return ps.executeUpdate() > 0;
        }
    }

    // DELETE
    public boolean deleteBatch(int bid) throws SQLException {
        String sql = "DELETE FROM batch WHERE bid=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, bid);
            return ps.executeUpdate() > 0;
        }
    }
}
