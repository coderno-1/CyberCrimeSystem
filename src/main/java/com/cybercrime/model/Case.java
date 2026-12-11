package com.cybercrime.model;

import java.sql.Timestamp;

public class Case {

    // Private data members
    private int caseId;
    private String caseTitle;
    private String description;
    private String crimeType;
    private String status;
    private int reportedBy;
    private Timestamp createdAt;

    // Default Constructor
    public Case() {
    }

    // Parameterized Constructor
    public Case(int caseId, String caseTitle, String description,
                String crimeType, String status,
                int reportedBy, Timestamp createdAt) {

        this.caseId = caseId;
        this.caseTitle = caseTitle;
        this.description = description;
        this.crimeType = crimeType;
        this.status = status;
        this.reportedBy = reportedBy;
        this.createdAt = createdAt;
    }

    // Getters and Setters

    public int getCaseId() {
        return caseId;
    }

    public void setCaseId(int caseId) {
        this.caseId = caseId;
    }

    public String getCaseTitle() {
        return caseTitle;
    }

    public void setCaseTitle(String caseTitle) {
        this.caseTitle = caseTitle;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getCrimeType() {
        return crimeType;
    }

    public void setCrimeType(String crimeType) {
        this.crimeType = crimeType;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public int getReportedBy() {
        return reportedBy;
    }

    public void setReportedBy(int reportedBy) {
        this.reportedBy = reportedBy;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}