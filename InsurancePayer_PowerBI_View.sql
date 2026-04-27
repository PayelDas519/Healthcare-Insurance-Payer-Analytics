CREATE OR ALTER VIEW vw_ClaimSummary AS
SELECT 
    c.ClaimID,
    m.MemberID,
    m.FirstName + ' ' + m.LastName AS MemberName,
    m.Gender,
    m.DOB,
    m.PlanType,
    p.ProviderName,
    cs.Status AS ClaimStatus,
    dc.Description AS DiagnosisDescription,
    pc.Description AS ProcedureDescription,
    c.AmountBilled,
    c.AmountPaid,
    c.ClaimDate
FROM Claims c
JOIN Members m ON c.MemberID = m.MemberID
JOIN Providers p ON c.ProviderID = p.ProviderID
JOIN Claim_Status cs ON c.StatusID = cs.StatusID
JOIN Diagnosis_Codes dc ON c.DiagnosisCode = dc.DiagnosisCode
JOIN Procedure_Codes pc ON c.ProcedureCode = pc.ProcedureCode;

SELECT COUNT(*)as columns FROM vw_ClaimSummary;