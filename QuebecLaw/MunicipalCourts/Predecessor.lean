namespace QuebecLaw.MunicipalCourts.Predecessor

/-- Verify the historical version’s applicability to the event independently. -/
structure HistoricalContext where
  verifiedApplicableVersion : Prop

/-- Section 1. Default clerk appointment by resolution. -/
def clerkAppointment (history : HistoricalContext)
    (courtEstablishedInCityOrTown otherLegalProvisionControls appointedByCouncilResolution : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (courtEstablishedInCityOrTown ∧ ¬ otherLegalProvisionControls ∧ appointedByCouncilResolution)

/-- Section 2. Threshold and geography for by-law submitting territory to another court. -/
def jurisdictionBylaw (history : HistoricalContext)
    (approvedByCouncilMajority sharesJudicialDistrictInWholeOrPart withinTwentyFiveKilometres : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (approvedByCouncilMajority ∧ (sharesJudicialDistrictInWholeOrPart ∨ withinTwentyFiveKilometres))

/-- Section 3. Required terms in submission by-law. -/
def bylawConditions (history : HistoricalContext)
    (containsTermsOfSubmission : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (containsTermsOfSubmission)

/-- Section 4. Concurring by-law of receiving municipality. -/
def receivingMunicipalityBylaw (history : HistoricalContext)
    (receivingCouncilAgrees receivingCouncilAdoptsBylaw : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (receivingCouncilAgrees → receivingCouncilAdoptsBylaw)

/-- Section 5. Certified by-law copies and petition. -/
def governmentSubmission (history : HistoricalContext)
    (certifiedCopiesSent approvalAndProclamationRequested : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (certifiedCopiesSent ∧ approvalAndProclamationRequested)

/-- Section 6. Government information demand and duty to supply. -/
def requestedInformation (history : HistoricalContext)
    (requiredByGovernmentForAdvisability municipalOfficersSupplyInformation : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (requiredByGovernmentForAdvisability → municipalOfficersSupplyInformation)

/-- Section 7. Discretionary approval, proclamation and minimum lead time. -/
def submissionProclamation (history : HistoricalContext)
    (daysFromProclamationToEffect : Nat)
    (governmentApproves proclamationIssued : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (governmentApproves ∧ proclamationIssued ∧ 30 ≤ daysFromProclamationToEffect)

/-- Section 7.1. Revocation by-law using French majority wording. -/
def revocationBylaw (history : HistoricalContext)
    (affirmativeCouncilMajority revokesSubmissionOrConcurringBylaw : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (affirmativeCouncilMajority ∧ revokesSubmissionOrConcurringBylaw)

/-- Section 7.2. Transmit revocation by-law with petition. -/
def revocationSubmission (history : HistoricalContext)
    (certifiedCopySentToGovernmentAndOtherMunicipality petitionForApprovalAndProclamation : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (certifiedCopySentToGovernmentAndOtherMunicipality ∧ petitionForApprovalAndProclamation)

/-- Section 7.3. Discretionary approval, proclamation and waiting period. -/
def revocationProclamation (history : HistoricalContext)
    (daysFromProclamationToEffect : Nat)
    (governmentApproves proclamationIssued : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (governmentApproves ∧ proclamationIssued ∧ 30 ≤ daysFromProclamationToEffect)

/-- Section 9. Different appeal thresholds for taxes and municipal contract interpretation. -/
def appealGate (history : HistoricalContext)
    (disputedCents : Nat)
    (finalMunicipalDecision municipalOrSchoolTaxOrAssessment municipalContractInterpretation : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (finalMunicipalDecision ∧ ((municipalOrSchoolTaxOrAssessment ∧ 50000 < disputedCents) ∨ (municipalContractInterpretation ∧ 50000 ≤ disputedCents)))

/-- Section 10. Inscription and service within 30 days of the decision. -/
def appealInstitution (history : HistoricalContext)
    (daysUntilInscription daysUntilClerkService : Nat) : Prop :=
  history.verifiedApplicableVersion ∧ (daysUntilInscription ≤ 30 ∧ daysUntilClerkService ≤ 30)

/-- Section 11. Required transmission of appeal materials. -/
def appealRecordForwarding (history : HistoricalContext)
    (recordJudgmentCopyAndInscriptionSentToCourtOfAppeal : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (recordJudgmentCopyAndInscriptionSentToCourtOfAppeal)

/-- Section 12. Complete recorded evidence forms part of appeal record. -/
def appealEvidenceRecord (history : HistoricalContext)
    (evidenceRecordedInFullUnderCourtDirection formsPartOfRecord : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (evidenceRecordedInFullUnderCourtDirection → formsPartOfRecord)

/-- Section 13. Detailed complaint and written pleading pathways. -/
def appealSpecialPleading (history : HistoricalContext)
    (summaryAssessmentOverchargeComplaintDisputed complainantMayFileDetailedComplaint startedByWrit : Prop)
    (defendantMayPleadSpecificallyInWriting : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ ((summaryAssessmentOverchargeComplaintDisputed → complainantMayFileDetailedComplaint) ∧ (startedByWrit → defendantMayPleadSpecificallyInWriting))

/-- Section 14. Division’s appeal rule overrides contrary special statute. -/
def specialStatuteConflict (history : HistoricalContext)
    (appealWithinDivision contrarySpecialStatute : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (appealWithinDivision ∧ contrarySpecialStatute)

/-- Section 15. Evocation route for civil cases affecting future rights. -/
def futureRightsEvocation (history : HistoricalContext)
    (civilMunicipalJudgmentAffectsFutureRights defendantSeeksTransferToSuperiorCourtSameDistrict : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (civilMunicipalJudgmentAffectsFutureRights ∧ defendantSeeksTransferToSuperiorCourtSameDistrict)

/-- Section 16. Municipal judge’s historical recorder role. -/
def municipalRecorderRole (history : HistoricalContext)
    (municipalJudgeInQuebec jurisdictionAssignedToRecorderByFederalLaw : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (municipalJudgeInQuebec ∧ jurisdictionAssignedToRecorderByFederalLaw)

/-- Repeal Schedule. Repeal schedule’s target and trigger. -/
def predecessorRevisedStatutesRepeal (history : HistoricalContext)
    (chapter24OfRevisedStatutes1964AsOfDecemberThirtyFirst1977 c72CameIntoForce : Prop) : Prop :=
  history.verifiedApplicableVersion ∧ (chapter24OfRevisedStatutes1964AsOfDecemberThirtyFirst1977 ∧ c72CameIntoForce)

end QuebecLaw.MunicipalCourts.Predecessor
