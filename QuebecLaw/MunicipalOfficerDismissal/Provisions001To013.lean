namespace QuebecLaw.MunicipalOfficerDismissal.Provisions001To013

/-- The instrument-level archive identifies repeal effective 18 December 1992. -/
def historicalScope (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) : Prop :=
  verifiedApplicableVersion ∧ dateYYYYMMDD < 19921218

/-- D-6, s. 1. -/
def defaultMunicipalityDefinition
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (incorporatedCity : Prop) (populationAtLastFederalCensus : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (incorporatedCity ∧ 50000 < populationAtLastFederalCensus)

/-- D-6, s. 2. -/
def dismissalOrderConformity (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (coveredCouncilDismissal conformsToAct : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (coveredCouncilDismissal → conformsToAct)

/-- D-6, s. 3. -/
def designationApplicationPrerequisites (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (councilResolution properRecipient : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (councilResolution ∧ properRecipient)

/-- D-6, s. 4. -/
def applicationConsiderationPrerequisite (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (preciseAllegationsInResolution : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (preciseAllegationsInResolution)

/-- D-6, s. 5. -/
def judgeDesignationRequired (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (properApplication : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (properApplication)

/-- D-6, s. 6. -/
def inquiryPriorNotice (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (municipalityNotifiedOfDate officerNotifiedOfDate : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (municipalityNotifiedOfDate ∧ officerNotifiedOfDate)

/-- D-6, s. 7. -/
def inquiryMayAppointStaff (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (clerkOrStenographer inquiryPurpose : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (clerkOrStenographer ∧ inquiryPurpose)

/-- D-6, s. 8. -/
def inquiryRecordTransmission
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (clerkReport clerkEvidenceNotes clerkFiledDocuments ministerReportCopy ministerEvidenceNotesCopy : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (clerkReport ∧
    clerkEvidenceNotes ∧ clerkFiledDocuments ∧ ministerReportCopy ∧ ministerEvidenceNotesCopy)

/-- D-6, s. 9. -/
def dismissalVoteGate (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (reportReceived : Prop) (votesInFavour allCouncilMembers : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (reportReceived ∧
    0 < allCouncilMembers ∧ votesInFavour ≤ allCouncilMembers ∧ 3 * allCouncilMembers ≤ 4 * votesInFavour)

/-- D-6, s. 10. -/
def municipalityBearsInquiryExpenses (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (municipalityApplied inquiryExpense : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (municipalityApplied ∧ inquiryExpense)

/-- D-6, s. 11. -/
def voluntaryCoverageBylawGate
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (qualifyingSmallCityOrTown commissionApproved governmentApproved : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (qualifyingSmallCityOrTown ∧ commissionApproved ∧ governmentApproved)

/-- D-6, s. 12. -/
def employmentJurisdictionReallocated
    (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (coveredMunicipalEmploymentJurisdiction assignedToBodyOtherThanProvincialCourtJudge : Prop) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (coveredMunicipalEmploymentJurisdiction ∧ assignedToBodyOtherThanProvincialCourtJudge)

/-- D-6, s. 13. -/
def archivedNotwithstandingClauseNames (verifiedApplicableVersion : Prop) (dateYYYYMMDD : Nat) (charterSection : Nat) : Prop :=
  historicalScope verifiedApplicableVersion dateYYYYMMDD ∧ (charterSection = 2 ∨ (7 ≤ charterSection ∧ charterSection ≤ 15))

end QuebecLaw.MunicipalOfficerDismissal.Provisions001To013
