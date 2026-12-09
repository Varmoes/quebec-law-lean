namespace QuebecLaw.ProfessionalCode.HistoricalPsychologistGovernance

/-- Independently verify the historical archive and the replacement cutoff 2019-01-24. -/
structure VerifiedHistoricalApplicability where
  relevantDate : Nat
  archivedVersionApplies : Prop
  versionEvidence : archivedVersionApplies
  verifiedSavingsApplies : Prop
  temporalEvidence : relevantDate < 20190124 ∨ verifiedSavingsApplies

/-- Section 1. Written annual meeting notice with logistics, agenda and required information to each member at least 30 days before. -/
def annualMeetingNoticeComplies
    (_ : VerifiedHistoricalApplicability) (written secretarySent
    deliveredToEachProfessionalAddressOrEmail logisticsAgendaAndOtherRequiredInformation : Prop)
    (advanceDays : Nat) : Prop :=
  written ∧ secretarySent ∧ deliveredToEachProfessionalAddressOrEmail ∧
    logisticsAgendaAndOtherRequiredInformation ∧ 30 ≤ advanceDays

/-- Section 2. General meeting quorum of 50 members. -/
def generalMeetingQuorum
    (_ : VerifiedHistoricalApplicability) (membersPresent : Nat) : Prop :=
  50 ≤ membersPresent

/-- Section 3. Attendance allowance for eligible directors, with board-set value including preparation time and possible variation by duration and attendance modality. -/
def attendanceAllowanceAvailable
    (_ : VerifiedHistoricalApplicability) (electedDirector notPresident
    attendedBoardOrBoardCommitteeOrQualifyingTraining : Prop) : Prop :=
  electedDirector ∧ notPresident ∧ attendedBoardOrBoardCommitteeOrQualifyingTraining

/-- Section 4. Compensation for substitution or assigned work at the rate and to the extent fixed by the board. -/
def vicePresidentCompensationAvailable
    (_ : VerifiedHistoricalApplicability) (substitutingForUnavailablePresident
    performsAssignedMandateAsVicePresident boardDeterminedExtentAndHourlyRate : Prop) : Prop :=
  (substitutingForUnavailablePresident ∨ performsAssignedMandateAsVicePresident) ∧
    boardDeterminedExtentAndHourlyRate

/-- Section 5. Annual compensation, employee-equivalent benefits and expected work fixed by board. -/
def presidentCompensationComplies
    (_ : VerifiedHistoricalApplicability) (annualPaySetByBoard sameBenefitsAsSalariedEmployees
    boardDeterminesExpectedWork : Prop) : Prop :=
  annualPaySetByBoard ∧ sameBenefitsAsSalariedEmployees ∧ boardDeterminesExpectedWork

/-- Section 6. Reasonable housing allowance on documentary proof of president's domicile outside the metropolitan community. -/
def housingAllowanceAvailable
    (_ : VerifiedHistoricalApplicability)
    (presidentDomiciledOutsideMontrealMetropolitanCommunity supportingDocuments
    reasonableAmountSetByBoard : Prop) : Prop :=
  presidentDomiciledOutsideMontrealMetropolitanCommunity ∧ supportingDocuments ∧
    reasonableAmountSetByBoard

/-- Section 7. Ordinary entitlement after defeat or non-candidacy at term end. Exceptional resignation and amount factors modeled separately. -/
def departureAllowanceRequired
    (_ : VerifiedHistoricalApplicability) (defeatedInElection endOfTerm
    didNotRunInFollowingElection : Prop) : Prop :=
  defeatedInElection ∨ (endOfTerm ∧ didNotRunInFollowingElection)

/-- Section 8. Order headquarters within the Communauté métropolitaine de Montréal. -/
def headOfficeLocationComplies
    (_ : VerifiedHistoricalApplicability) (withinMontrealMetropolitanCommunity : Prop) : Prop :=
  withinMontrealMetropolitanCommunity

/-- Section 9. Replacement of C-26, r. 209 by this historical regulation. -/
def formerGovernanceRegulationReplaced
    (_ : VerifiedHistoricalApplicability) (isChapterC26Regulation209 : Prop) : Prop :=
  isChapterC26Regulation209

/-- Section 7. The Board has discretion to grant departure pay on exceptional midterm resignation. -/
def exceptionalDepartureAllowanceAvailable (_ : VerifiedHistoricalApplicability)
    (resignedDuringTerm seriousFamilyReasons significantHealthIssueAffectsPresidentOrFamily
     boardConsidersExceptional : Prop) : Prop :=
  resignedDuringTerm ∧ (seriousFamilyReasons ∨ significantHealthIssueAffectsPresidentOrFamily) ∧
    boardConsidersExceptional

/-- Section 7. The Board considers the consecutive months served and reasons for departure. -/
def departureAllowanceAssessmentComplies (_ : VerifiedHistoricalApplicability)
    (consecutiveServiceMonthsConsidered departureReasonsConsidered : Prop) : Prop :=
  consecutiveServiceMonthsConsidered ∧ departureReasonsConsidered

end QuebecLaw.ProfessionalCode.HistoricalPsychologistGovernance
