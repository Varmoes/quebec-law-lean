namespace QuebecLaw.MiningInstitute.Provisions001To037

/-- Independently verified applicability of the archived version to the facts. -/
structure Edition where
  applies : Prop

/-- I-13.1.2, s. 1. Establishes Institut national des mines. -/
def nationalMiningInstituteEstablished (edition : Edition)  : Prop :=
  edition.applies ∧ (True)

/-- I-13.1.2, s. 2. Institute is a legal person. -/
def instituteHasLegalPersonality (edition : Edition)  : Prop :=
  edition.applies ∧ (True)

/-- I-13.1.2, s. 3. Acts in own name bind the institute alone. -/
def ownNameActBindsOnlyInstitute (edition : Edition) (actingInOwnName : Prop) : Prop :=
  edition.applies ∧ (actingInOwnName)

/-- I-13.1.2, s. 4. Gazette notice required for head office location or change. -/
def headOfficeNoticePublicationRequired (edition : Edition) (locationDeterminedOrChanged : Prop) : Prop :=
  edition.applies ∧ (locationDeterminedOrChanged)

/-- I-13.1.2, s. 5. Government mining education support is the statutory mission. -/
def miningEducationMissionScope (edition : Edition) (supportsGovernmentMiningEducationResponsibilities : Prop) : Prop :=
  edition.applies ∧ (supportsGovernmentMiningEducationResponsibilities)

/-- I-13.1.2, s. 6. Institute may commission mission-related studies and research. -/
def instituteMayCommissionRelevantStudies (edition : Edition) (studiesOrResearchRequiredForMission : Prop) : Prop :=
  edition.applies ∧ (studiesOrResearchRequiredForMission)

/-- I-13.1.2, s. 7. Opinion ordinarily includes recommendations on qualifying request. -/
def opinionRecommendationsDutySatisfied (edition : Edition) (coveredRequest recommendationsIncluded naturePrecludesRecommendations : Prop) : Prop :=
  edition.applies ∧ (coveredRequest ∧ (recommendationsIncluded ∨ naturePrecludesRecommendations))

/-- I-13.1.2, s. 8. Ministerial approval following consultation for annual activity plan. -/
def annualActivityPlanApprovalGate (edition : Edition) (ministerApproved consultedHigherEducationMinister : Prop) : Prop :=
  edition.applies ∧ (ministerApproved ∧ consultedHigherEducationMinister)

/-- I-13.1.2, s. 9. Strategic plan required under A-6.01 requirements. -/
def strategicPlanDutySatisfied (edition : Edition) (strategicPlanAdopted meetsPublicAdministrationActRequirements : Prop) : Prop :=
  edition.applies ∧ (strategicPlanAdopted ∧ meetsPublicAdministrationActRequirements)

/-- I-13.1.2, s. 10. Institute supplies requested activity information to named Ministers. -/
def activityInformationMustBeSupplied (edition : Edition) (requestedByOneOfTheNamedMinisters concernsActivities : Prop) : Prop :=
  edition.applies ∧ (requestedByOneOfTheNamedMinisters ∧ concernsActivities)

/-- I-13.1.2, s. 11. Board size and regional and finance representation within government appointees. -/
def boardNumericalCompositionSatisfied (edition : Edition) (totalDirectors governmentAppointees fromQualifyingRegions withFinancialExpertise : Nat) : Prop :=
  edition.applies ∧ (totalDirectors = 18 ∧ governmentAppointees = 14 ∧ 8 ≤ fromQualifyingRegions ∧ 1 ≤ withFinancialExpertise)

/-- I-13.1.2, s. 12. Five-year chair or chief executive cap and three-year cap for other government appointments. -/
def appointmentTermWithinInitialCap (edition : Edition) (chairOrChiefExecutive : Bool) (years : Nat) : Prop :=
  edition.applies ∧ (years ≤ (if chairOrChiefExecutive then 5 else 3))

/-- I-13.1.2, s. 13. Director remains in office after term until replacement or reappointment. -/
def directorHoldoverApplies (edition : Edition) (termExpired replacedOrReappointed : Prop) : Prop :=
  edition.applies ∧ (termExpired ∧ ¬ replacedOrReappointed)

/-- I-13.1.2, s. 14. Chair presides and ensures proper operation. -/
def chairMeetingResponsibilitiesSatisfied (edition : Edition) (presidesOverBoardMeeting overseesProperOperation : Prop) : Prop :=
  edition.applies ∧ (presidesOverBoardMeeting ∧ overseesProperOperation)

/-- I-13.1.2, s. 15. Board-designated member acts as chair during chair’s absence or incapacity. -/
def viceChairActsAsChair (edition : Edition) (boardDesignatedFromAmongMembers chairAbsentOrUnableToAct : Prop) : Prop :=
  edition.applies ∧ (boardDesignatedFromAmongMembers ∧ chairAbsentOrUnableToAct)

/-- I-13.1.2, s. 16. Full-time executive manages within institute’s by-laws and policies. -/
def chiefExecutiveOfficeRequirementsSatisfied (edition : Edition) (fullTime managesWithinBylawsAndPolicies : Prop) : Prop :=
  edition.applies ∧ (fullTime ∧ managesWithinBylawsAndPolicies)

/-- I-13.1.2, s. 17. Four meetings annually and quorum of a majority of members. -/
def minimumBoardMeetingsAndQuorumSatisfied (edition : Edition) (annualMeetings memberCount membersPresent : Nat) : Prop :=
  edition.applies ∧ (4 ≤ annualMeetings ∧ memberCount < 2 * membersPresent)

/-- I-13.1.2, s. 18. Other directors ordinarily unpaid, with government-specified exceptions. -/
def otherDirectorRemunerationPermitted (edition : Edition) (coveredOtherDirector governmentProvidedCase conditionsAndLimitsSatisfied : Prop) : Prop :=
  edition.applies ∧ (coveredOtherDirector ∧ governmentProvidedCase ∧ conditionsAndLimitsSatisfied)

/-- I-13.1.2, s. 19. Personnel appointments follow staffing plan by-law. -/
def personnelAppointmentFollowsStaffingPlan (edition : Edition) (appointmentUnderStaffingPlanEstablishedByBylaw : Prop) : Prop :=
  edition.applies ∧ (appointmentUnderStaffingPlanEstablishedByBylaw)

/-- I-13.1.2, s. 20. Public Service Act ethical and professional standards extend to institute personnel. -/
def personnelEthicsStandardsApply (edition : Edition) (institutePersonnel : Prop) : Prop :=
  edition.applies ∧ (institutePersonnel)

/-- I-13.1.2, s. 21. Internal management by-laws may establish committees. -/
def committeeGovernanceMayBeSetByBylaw (edition : Edition) (bylawEstablishesCommitteeForInternalManagement : Prop) : Prop :=
  edition.applies ∧ (bylawEstablishesCommitteeForInternalManagement)

/-- I-13.1.2, s. 22. Fiscal year ends March 31. -/
def fiscalYearEndMatches (edition : Edition) (month day : Nat) : Prop :=
  edition.applies ∧ (month = 3 ∧ day = 31)

/-- I-13.1.2, s. 23. Government may guarantee obligations on its conditions. -/
def governmentGuaranteeAvailable (edition : Edition) (obligationContractedByInstitute governmentConditionsMet : Prop) : Prop :=
  edition.applies ∧ (obligationContractedByInstitute ∧ governmentConditionsMet)

/-- I-13.1.2, s. 24. Institute retains surplus subject to government decision. -/
def instituteSurplusRetentionApplies (edition : Edition) (isSurplus governmentDecidedOtherwise : Prop) : Prop :=
  edition.applies ∧ (isSurplus ∧ ¬ governmentDecidedOtherwise)

/-- I-13.1.2, s. 25. Borrowing cap with conditional government authorization exception. -/
def borrowingCeilingSatisfied (edition : Edition) (outstandingAfterLoan governmentCeiling : Nat) (authorizationAndConditionsMet : Prop) : Prop :=
  edition.applies ∧ (outstandingAfterLoan ≤ governmentCeiling ∨ authorizationAndConditionsMet)

/-- I-13.1.2, s. 26. Binding deed or document requires qualifying signature. -/
def ordinaryDocumentSignatureGate (edition : Edition) (signedByChair signedByChiefExecutive signedByPersonnelWithinBylawAuthority : Prop) : Prop :=
  edition.applies ∧ (signedByChair ∨ signedByChiefExecutive ∨ signedByPersonnelWithinBylawAuthority)

/-- I-13.1.2, s. 27. Approved and properly certified board minutes are authentic. -/
def boardMinutesAuthenticitySatisfied (edition : Edition) (approvedByBoard certifiedByChairOrAuthorizedPerson : Prop) : Prop :=
  edition.applies ∧ (approvedByBoard ∧ certifiedByChairOrAuthorizedPerson)

/-- I-13.1.2, s. 28. Statements and prior-year report filed with an appropriate Minister by July 31. -/
def annualFinancialAndActivitySubmissionSatisfied (edition : Edition) (filedByJuly31 appropriateMinisterReceived bothStatementsAndPriorYearReport : Prop) : Prop :=
  edition.applies ∧ (filedByJuly31 ∧ appropriateMinisterReceived ∧ bothStatementsAndPriorYearReport)

/-- I-13.1.2, s. 29. Thirty-day tabling period from receipt or resumption. -/
def annualReportTablingDeadlineSatisfied (edition : Edition) (sittingUponReceipt : Bool) (daysSinceReceipt daysSinceResumption : Nat) : Prop :=
  edition.applies ∧ (if sittingUponReceipt then daysSinceReceipt ≤ 30 else daysSinceResumption ≤ 30)

/-- I-13.1.2, s. 30. Annual Auditor General audit and accompanying audit report. -/
def annualAuditAndReportDutySatisfied (edition : Edition) (auditorGeneralAuditedYear auditReportAccompaniedStatementsAndActivityReport : Prop) : Prop :=
  edition.applies ∧ (auditorGeneralAuditedYear ∧ auditReportAccompaniedStatementsAndActivityReport)

/-- I-13.1.2, s. 35. Historical June 28, 2017 implementation report deadline and consultation. -/
def implementationReportOrdinarySubmissionSatisfied (edition : Edition) (governmentReceivedReport priorHigherEducationConsultation : Prop) (dateYYYYMMDD : Nat) : Prop :=
  edition.applies ∧ (governmentReceivedReport ∧ priorHigherEducationConsultation ∧ dateYYYYMMDD ≤ 20170628)

/-- I-13.1.2, s. 36. Names the Minister responsible for administration. -/
def educationMinisterAdministersInstituteAct (edition : Edition) (ministerOfEducationRecreationAndSports : Prop) : Prop :=
  edition.applies ∧ (ministerOfEducationRecreationAndSports)

end QuebecLaw.MiningInstitute.Provisions001To037
