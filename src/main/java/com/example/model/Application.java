package com.example.model;

import javax.persistence.*;

@Entity
@Table(name = "applications")
public class Application {

@Id
@GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "app_seq_gen")
@SequenceGenerator(name = "app_seq_gen", sequenceName = "app_seq", allocationSize = 1)
private Long id;


    @Column(name = "job_id", nullable = false)
    private Long jobId;

    @Column(name = "applicant_email", nullable = false)
    private String applicantEmail;

    @Column(name = "applicant_name")
    private String applicantName;

    @Column(name = "resume", length = 4000)
    private String resume;

    @Column(name = "status")
    private String status = "Pending";

    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public Long getJobId() { return jobId; }
    public void setJobId(Long jobId) { this.jobId = jobId; }

    public String getApplicantEmail() { return applicantEmail; }
    public void setApplicantEmail(String applicantEmail) { this.applicantEmail = applicantEmail; }

    public String getApplicantName() { return applicantName; }
    public void setApplicantName(String applicantName) { this.applicantName = applicantName; }

    public String getResume() { return resume; }
    public void setResume(String resume) { this.resume = resume; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
