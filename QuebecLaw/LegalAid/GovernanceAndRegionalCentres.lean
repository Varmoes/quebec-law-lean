namespace QuebecLaw.LegalAid.GovernanceAndRegionalCentres

/-- Section 11. Establishment of Commission des services juridiques. -/
def commissionEstablished (bodyIdentifiedAsCommissionDesServicesJuridiques : Prop) : Prop :=
  bodyIdentifiedAsCommissionDesServicesJuridiques

/-- Section 12. Commission composition and advisory members. -/
def commissionCompositionComplies (governmentAppointedAfterConsultation qualifyingGroups chairAndViceChairAmongAppointees deputiesAdvisoryAndNonvoting : Prop) (appointedMembers : Nat) : Prop :=
  governmentAppointedAfterConsultation ∧ qualifyingGroups ∧ chairAndViceChairAmongAppointees ∧ deputiesAdvisoryAndNonvoting ∧ appointedMembers = 12

/-- Section 13. Leadership qualifications and term limits. -/
def leadershipAppointmentsComply (chairAdvocateOrJudge viceChairAdvocate termNotReduced : Prop) (chairYears viceChairYears : Nat) : Prop :=
  chairAdvocateOrJudge ∧ viceChairAdvocate ∧ termNotReduced ∧ chairYears ≤ 10 ∧ viceChairYears ≤ 10

/-- Section 14. Commission member holdover. -/
def commissionMemberHoldsOver (termExpired replacedOrReappointed : Prop) : Prop :=
  termExpired ∧ ¬ replacedOrReappointed

/-- Section 15. Appointment for an unexpired term. -/
def ordinaryMemberVacancyTermComplies (notChairOrViceChair : Prop) (replacementTerm remainingTerm : Nat) : Prop :=
  notChairOrViceChair → replacementTerm = remainingTerm

/-- Section 16. Allowances and salaries. -/
def remunerationComplies (governmentFixedAllowancesAndSalaries chairAndViceChairSalariesNotReduced : Prop) : Prop :=
  governmentFixedAllowancesAndSalaries ∧ chairAndViceChairSalariesNotReduced

/-- Section 17. Full-time service. -/
def leadershipWorksFullTime (chairFullTime viceChairFullTime : Prop) : Prop :=
  chairFullTime ∧ viceChairFullTime

/-- Section 18. Substitution for absent or incapacitated chair. -/
def viceChairSubstitutionRequired (chairAbsentOrUnable : Prop) : Prop :=
  chairAbsentOrUnable

/-- Section 19. Status as legal person. -/
def commissionHasLegalPersonality (isCommissionDesServicesJuridiques : Prop) : Prop :=
  isCommissionDesServicesJuridiques

/-- Section 20. Seven-member quorum. -/
def commissionQuorumMet (chairOrViceChairPresent : Prop) (eligibleMembersPresent : Nat) : Prop :=
  chairOrViceChairPresent ∧ 7 ≤ eligibleMembersPresent

/-- Section 21. Head office transfer and effective publication. -/
def headOfficeTransferEffective (otherMunicipality governmentApproved gazetteNoticePublished : Prop) : Prop :=
  otherMunicipality ∧ governmentApproved ∧ gazetteNoticePublished

/-- Section 22. Free continuous telephone legal assistance. -/
def telephoneAdviceDutyApplies (criminalOrPenalMatter arrestedOrInCustody requestsLawyerAssistance : Prop) : Prop :=
  criminalOrPenalMatter ∧ arrestedOrInCustody ∧ requestsLawyerAssistance

/-- Section 22.1. Periodic bulletin and distribution. -/
def bulletinDutiesComply (periodic bulletinCoversApplicationLaw distributedToRequiredRecipients accessibleToDeterminedExtent : Prop) : Prop :=
  periodic ∧ bulletinCoversApplicationLaw ∧ distributedToRequiredRecipients ∧ accessibleToDeterminedExtent

/-- Section 23. Commission staff appointment and pay. -/
def employeeAppointmentComplies (employeeNeeded appointmentAndPayMatchRegulatoryStandards : Prop) : Prop :=
  employeeNeeded ∧ appointmentAndPayMatchRegulatoryStandards

/-- Section 23.1. Public Service Act s. 24 applies with modifications. -/
def publicServiceSection24Applies (advocateOrNotary employedFullTimeByCommission : Prop) : Prop :=
  advocateOrNotary ∧ employedFullTimeByCommission

/-- Section 23.2. Authority to bind Commission. -/
def documentBindsCommission (signedByChairSecretaryOrEmployee withinRegulatoryAuthority employedAdvocateOrNotarySigned forProfessionalDutiesOnRecipientBehalf : Prop) : Prop :=
  (signedByChairSecretaryOrEmployee ∧ withinRegulatoryAuthority) ∨ (employedAdvocateOrNotarySigned ∧ forProfessionalDutiesOnRecipientBehalf)

/-- Section 24. Grounds for temporary management. -/
def temporaryAssumptionMayOccur (investigationFoundDeficit investigationFoundExcessCommitments seriousDefault boardMalfeasanceBreachOfTrustOrMisconduct : Prop) : Prop :=
  investigationFoundDeficit ∨ investigationFoundExcessCommitments ∨ seriousDefault ∨ boardMalfeasanceBreachOfTrustOrMisconduct

/-- Section 25. Notice and opportunity to be heard. -/
def temporaryManagementHearingComplies (noticeGiven promptOpportunityToBeHeard : Prop) (daysAfterNoticeReceipt : Nat) : Prop :=
  noticeGiven ∧ promptOpportunityToBeHeard ∧ daysAfterNoticeReceipt ≤ 30

/-- Section 26. Duration of temporary management. -/
def temporaryManagementContinues (situationRemedied agreedTimelyCorrectionMeasures : Prop) : Prop :=
  ¬ (situationRemedied ∨ agreedTimelyCorrectionMeasures)

/-- Section 27. Suspension and exercise of centre powers. -/
def temporaryManagementPowersComply (temporaryManagementInEffect boardPowersSuspended commissionExercisesThroughAppointedAdministrator : Prop) : Prop :=
  temporaryManagementInEffect → boardPowersSuspended ∧ commissionExercisesThroughAppointedAdministrator

/-- Section 28. Commission inquiry powers and immunity. -/
def centreInvestigationPowerApplies (commissionDesignated managementOrOperationMatter imprisonmentOrdered : Prop) : Prop :=
  commissionDesignated ∧ managementOrOperationMatter ∧ ¬ imprisonmentOrdered

/-- Section 29. Regional delivery of legal aid. -/
def regionalServiceStructureComplies (centresEstablishedByCommission coversDeterminedRegions administrativeAndJudicialDivisionsConsidered : Prop) : Prop :=
  centresEstablishedByCommission ∧ coversDeterminedRegions ∧ administrativeAndJudicialDivisionsConsidered

/-- Section 30. Regional centre name. -/
def regionalCentreNameComplies (includesCommunityLegalCentre indicatesRegion : Prop) : Prop :=
  includesCommunityLegalCentre ∧ indicatesRegion

/-- Section 31. Regional centre powers and legal personality. -/
def regionalCentrePowerWithinScope (withinMandate regulatoryStandardsMet legalPersonPowerOrSpecialStatutoryPower : Prop) : Prop :=
  withinMandate ∧ regulatoryStandardsMet ∧ legalPersonPowerOrSpecialStatutoryPower

/-- Section 32. Cap on regional advisory committee. -/
def advisoryCommitteeSizeComplies (committeeMembers : Nat) : Prop :=
  committeeMembers ≤ 12

/-- Section 32.1. Information programs of centres. -/
def legalAidInformationProgramComplies (developedAndImplemented withCommission informsEligiblePersonsOfRightsAndDuties : Prop) : Prop :=
  developedAndImplemented ∧ withCommission ∧ informsEligiblePersonsOfRightsAndDuties

/-- Section 33. Integration and compliance of local centre. -/
def localIntegrationDutyComplies (commissionCertifiedLocalCentre integratedRegionServices complianceOverseen : Prop) : Prop :=
  commissionCertifiedLocalCentre → integratedRegionServices ∧ complianceOverseen

/-- Section 34. Ban on partisan activity. -/
def partisanActivityProhibited (activityFavoursPoliticalCandidateOrParty : Prop) : Prop :=
  activityFavoursPoliticalCandidateOrParty

/-- Section 35. Regional board composition and minimum groups. -/
def regionalBoardCompositionComplies (commissionAppoints directorGeneralAdvisoryOnly distinctRequiredMemberGroups : Prop) (appointedMembers legalMembers regionResidents : Nat) : Prop :=
  commissionAppoints ∧ directorGeneralAdvisoryOnly ∧ distinctRequiredMemberGroups ∧ appointedMembers = 12 ∧ 4 ≤ legalMembers ∧ 4 ≤ regionResidents

/-- Section 36. No salary and meeting-expense indemnity. -/
def regionalBoardRemunerationComplies (noSalary expensesIndemnifiedOnlyAsRegulated : Prop) : Prop :=
  noSalary ∧ expensesIndemnifiedOnlyAsRegulated

/-- Section 37. Regional board holdover. -/
def regionalBoardMemberHoldsOver (termExpired reappointedOrReplaced : Prop) : Prop :=
  termExpired ∧ ¬ reappointedOrReplaced

/-- Section 38. Appointment for remainder of regional board term. -/
def regionalVacancyTermComplies (replacementTerm remainingTerm : Nat) : Prop :=
  replacementTerm = remainingTerm

end QuebecLaw.LegalAid.GovernanceAndRegionalCentres
