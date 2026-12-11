package com.cybercrime.dao;

import com.cybercrime.DBConnection;
import com.cybercrime.model.Case;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CaseDAO {

  // 1. Add New Case
  public boolean addCase(Case cyberCase) throws SQLException {

    String sql = "INSERT INTO cases "
        + "(case_title, description, crime_type, status, reported_by) "
        + "VALUES (?, ?, ?, ?, ?)";

    try (Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql)) {

      ps.setString(1, cyberCase.getCaseTitle());
      ps.setString(2, cyberCase.getDescription());
      ps.setString(3, cyberCase.getCrimeType());
      ps.setString(4, cyberCase.getStatus());
      ps.setInt(5, cyberCase.getReportedBy());

      return ps.executeUpdate() > 0;
    }
  }

  // 2. Get All Cases
  public List<Case> getAllCases() throws SQLException {

    List<Case> caseList = new ArrayList<>();

    String sql = "SELECT * FROM cases ORDER BY created_at DESC";

    try (Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery()) {

      while (rs.next()) {

        Case cyberCase = new Case();

        cyberCase.setCaseId(rs.getInt("case_id"));
        cyberCase.setCaseTitle(rs.getString("case_title"));
        cyberCase.setDescription(rs.getString("description"));
        cyberCase.setCrimeType(rs.getString("crime_type"));
        cyberCase.setStatus(rs.getString("status"));
        cyberCase.setReportedBy(rs.getInt("reported_by"));
        cyberCase.setCreatedAt(rs.getTimestamp("created_at"));

        caseList.add(cyberCase);
      }
    }

    return caseList;
  }

  // Get cases reported by a specific user
  public List<Case> getCasesByUserId(int userId) throws SQLException {

    List<Case> caseList = new ArrayList<>();

    String sql = "SELECT * FROM cases WHERE reported_by = ? ORDER BY created_at DESC";

    try (Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql)) {

      ps.setInt(1, userId);

      try (ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {

          Case cyberCase = new Case();

          cyberCase.setCaseId(rs.getInt("case_id"));
          cyberCase.setCaseTitle(rs.getString("case_title"));
          cyberCase.setDescription(rs.getString("description"));
          cyberCase.setCrimeType(rs.getString("crime_type"));
          cyberCase.setStatus(rs.getString("status"));
          cyberCase.setReportedBy(rs.getInt("reported_by"));
          cyberCase.setCreatedAt(rs.getTimestamp("created_at"));

          caseList.add(cyberCase);
        }
      }
    }

    return caseList;
  }

  // 3. Get Case By ID
  public Case getCaseById(int caseId) throws SQLException {

    String sql = "SELECT * FROM cases WHERE case_id = ?";

    try (Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql)) {

      ps.setInt(1, caseId);

      try (ResultSet rs = ps.executeQuery()) {

        if (rs.next()) {

          Case cyberCase = new Case();

          cyberCase.setCaseId(rs.getInt("case_id"));
          cyberCase.setCaseTitle(rs.getString("case_title"));
          cyberCase.setDescription(rs.getString("description"));
          cyberCase.setCrimeType(rs.getString("crime_type"));
          cyberCase.setStatus(rs.getString("status"));
          cyberCase.setReportedBy(rs.getInt("reported_by"));
          cyberCase.setCreatedAt(rs.getTimestamp("created_at"));

          return cyberCase;
        }
      }
    }

    return null;
  }

  // 4. Update Case
  public boolean updateCase(Case cyberCase) throws SQLException {

    String sql = "UPDATE cases SET case_title = ?, "
        + "description = ?, crime_type = ?, status = ? "
        + "WHERE case_id = ?";

    try (Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql)) {

      ps.setString(1, cyberCase.getCaseTitle());
      ps.setString(2, cyberCase.getDescription());
      ps.setString(3, cyberCase.getCrimeType());
      ps.setString(4, cyberCase.getStatus());
      ps.setInt(5, cyberCase.getCaseId());

      return ps.executeUpdate() > 0;
    }
  }

  // 5. Delete Case
  public boolean deleteCase(int caseId) throws SQLException {

    String sql = "DELETE FROM cases WHERE case_id = ?";

    try (Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql)) {

      ps.setInt(1, caseId);

      return ps.executeUpdate() > 0;
    }
  }
}