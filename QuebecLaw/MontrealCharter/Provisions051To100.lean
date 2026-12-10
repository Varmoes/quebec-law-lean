namespace QuebecLaw.MontrealCharter.Provisions051To100

/-- C-11.4, s. 39. -/
def boroughDistrictDivisionRequired (boroughCouncillors : Nat) : Prop :=
  2 ≤ boroughCouncillors

/-- C-11.4, s. 39.1. -/
def historicalElectoralReportDeadlineSatisfied
    (historicalScopeVerified filedByDefaultOrGovernmentDate : Prop) : Prop :=
  historicalScopeVerified ∧ filedByDefaultOrGovernmentDate

/-- C-11.4, s. 41.1. -/
def undividedBoroughDeemedElectoralDistrict
    (notDividedForCityCouncillorElection specifiedElectionsActPurpose : Prop) : Prop :=
  notDividedForCityCouncillorElection ∧ specifiedElectionsActPurpose

/-- C-11.4, s. 43. -/
def boroughCouncillorCompensationDutySatisfied
    (boroughCouncilFixedRemunerationAndAllowance conformsToRemunerationAct : Prop) : Prop :=
  boroughCouncilFixedRemunerationAndAllowance ∧ conformsToRemunerationAct

/-- C-11.4, s. 44. -/
def boroughCouncillorTreatedAsCityMember
    (boroughCouncillor electedMunicipalOfficerPensionPurpose : Prop) : Prop :=
  boroughCouncillor ∧ electedMunicipalOfficerPensionPurpose

/-- C-11.4, s. 45. -/
def cityIsEmployerOfOfficerOrEmployee (cityOfficerOrEmployee : Prop) : Prop :=
  cityOfficerOrEmployee

/-- C-11.4, s. 46. -/
def cityEmploymentRulemakingAvailable
    (cityCouncilRule hiresOrDismissesOfficersOrEmployees : Prop) : Prop :=
  cityCouncilRule ∧ hiresOrDismissesOfficersOrEmployees

/-- C-11.4, s. 47. -/
def boroughEmploymentDecisionGate
    (workConnectedToBoroughPowers consistentWithCityRules : Prop) : Prop :=
  workConnectedToBoroughPowers ∧ consistentWithCityRules

/-- C-11.4, s. 48. -/
def ordinaryBoroughDirectorAppointmentSatisfied
    (outsideVilleMarie boroughCouncilAppoints selectionCommitteeRecommends cityDirectorGeneralOnCommittee : Prop) : Prop :=
  outsideVilleMarie ∧
    boroughCouncilAppoints ∧ selectionCommitteeRecommends ∧ cityDirectorGeneralOnCommittee

/-- C-11.4, s. 49. -/
def boroughMayOrganizeDepartment (boroughCouncilActsOnBoroughDepartments : Prop) : Prop :=
  boroughCouncilActsOnBoroughDepartments

/-- C-11.4, s. 49.1. -/
def boroughStaffingPriorityRequired (alreadyInBorough meetsCityAndAgreementCriteria : Prop) : Prop :=
  alreadyInBorough ∧ meetsCityAndAgreementCriteria

/-- C-11.4, s. 49.2. -/
def boroughNegotiationResponsibilityApplies (clauseConcernsEnumeratedBoroughMatter : Prop) : Prop :=
  clauseConcernsEnumeratedBoroughMatter

/-- C-11.4, s. 49.3. -/
def boroughNegotiationMayBegin (cityAndAssociationAgreedOnOtherMatters : Prop) : Prop :=
  cityAndAssociationAgreedOnOtherMatters

/-- C-11.4, s. 50. -/
def industrialActionProhibitedForBoroughMatter
    (strikeOrLockout concernsSection49point2Matter : Prop) : Prop :=
  strikeOrLockout ∧ concernsSection49point2Matter

/-- C-11.4, s. 51. -/
def boroughClauseAlsoBindsCity (negotiatedAndAgreedByBoroughAndCertifiedAssociation : Prop) : Prop :=
  negotiatedAndAgreedByBoroughAndCertifiedAssociation

/-- C-11.4, s. 52. -/
def boroughAgreementFilingDuty (agreementOnSection49point2Matter : Prop) : Prop :=
  agreementOnSection49point2Matter

/-- C-11.4, s. 53. -/
def mediatorArbitratorAppointmentRequestAvailable
    (disagreementOnSection49point2Matter requestByParty : Prop) : Prop :=
  disagreementOnSection49point2Matter ∧ requestByParty

/-- C-11.4, s. 54. -/
def mediationOpportunitySatisfied
    (partiesRefuseMeeting meetingHeld offeredOpportunityForObservations : Prop) : Prop :=
  (partiesRefuseMeeting → offeredOpportunityForObservations) ∧
    (¬ partiesRefuseMeeting → meetingHeld)

/-- C-11.4, s. 55. -/
def mediatorArbitratorRulingRequestAvailable
    (disagreementSubsists partyRequests : Prop) (daysSinceAppointment : Nat) : Prop :=
  disagreementSubsists ∧ partyRequests ∧ 60 ≤ daysSinceAppointment

/-- C-11.4, s. 56. -/
def mediatorArbitratorReviewBarApplies
    (reviewOrProvisionalRemedyAgainstAppointedMediator questionOfJurisdiction : Prop) : Prop :=
  reviewOrProvisionalRemedyAgainstAppointedMediator ∧ ¬ questionOfJurisdiction

/-- C-11.4, s. 56.1. -/
def boroughClauseRevisionAvailable
    (boroughAndCertifiedAssociationAgree changesSection49point2Clause : Prop) : Prop :=
  boroughAndCertifiedAssociationAgree ∧ changesSection49point2Clause

/-- C-11.4, s. 57. -/
def boroughClauseOrRulingWithoutEffect
    (boroughClauseOrRuling altersCityClauseOnNonBoroughMatter : Prop) : Prop :=
  boroughClauseOrRuling ∧ altersCityClauseOnNonBoroughMatter

/-- C-11.4, s. 57.1. -/
def cityDirectorGeneralAuthorityOverBoroughStaff
    (boroughConnectedStaff carryingOutCityCouncilOrExecutiveFunction carryingOutStrategicOperation : Prop) : Prop :=
  boroughConnectedStaff ∧
    (carryingOutCityCouncilOrExecutiveFunction ∨ carryingOutStrategicOperation)

/-- C-11.4, s. 57.1.1. -/
def inspectorGeneralAppointmentVoteSatisfied
    (mayorRecommended regularCouncilActs : Prop) (supportingVotes memberVotes : Nat) : Prop :=
  mayorRecommended ∧
    regularCouncilActs ∧ 0 < memberVotes ∧ supportingVotes ≤ memberVotes ∧ 2 * memberVotes ≤ 3 * supportingVotes

/-- C-11.4, s. 57.1.2. -/
def inspectorGeneralMinimumQualifications
    (coveredProfessionalMembership noPastOrCurrentDiscipline noListedEmploymentRelatedConviction : Prop) (membershipYears : Nat) : Prop :=
  coveredProfessionalMembership ∧
    noPastOrCurrentDiscipline ∧ noListedEmploymentRelatedConviction ∧ 10 ≤ membershipYears

/-- C-11.4, s. 57.1.3. -/
def inspectorGeneralRecentCouncilMemberDisqualified
    (isCouncilMember wasCouncilMember : Prop) (monthsSinceTermEnd : Nat) : Prop :=
  isCouncilMember ∨ (wasCouncilMember ∧ monthsSinceTermEnd < 12)

/-- C-11.4, s. 57.1.4. -/
def inspectorGeneralOrdinaryTermYears : Nat :=
  5

/-- C-11.4, s. 57.1.5. -/
def inspectorGeneralServiceCommitmentSatisfied (exclusive fullTime : Prop) : Prop :=
  exclusive ∧ fullTime

/-- C-11.4, s. 57.1.6. -/
def inspectorGeneralInterimDesignationSatisfied
    (unableToActOrVacant qualified designatedByNextSitting : Prop) (daysDesignated : Nat) : Prop :=
  unableToActOrVacant ∧ qualified ∧ designatedByNextSitting ∧ daysDesignated ≤ 180

/-- C-11.4, s. 57.1.7. -/
def inspectorGeneralReportingIndependenceSatisfied
    (noDirectorGeneralAuthority directlyReportsToCouncil : Prop) : Prop :=
  noDirectorGeneralAuthority ∧ directlyReportsToCouncil

/-- C-11.4, s. 57.1.8. -/
def inspectorGeneralContractOversightScope
    (cityOrCoveredPerson contractingOrContractPerformance : Prop) : Prop :=
  cityOrCoveredPerson ∧ contractingOrContractPerformance

/-- C-11.4, s. 57.1.9. -/
def inspectorGeneralRecordsMayBeExamined
    (withinDuties relevantToMandate sourceWithinStatutoryList : Prop) : Prop :=
  withinDuties ∧ relevantToMandate ∧ sourceWithinStatutoryList

/-- C-11.4, s. 57.1.10. -/
def inspectorGeneralContractInterventionAvailable
    (coveredProcessOrContract unmetRequirement falseProcessInformation inspectorFindsSeriousEnough : Prop) : Prop :=
  coveredProcessOrContract ∧
    (unmetRequirement ∨ falseProcessInformation) ∧ inspectorFindsSeriousEnough

/-- C-11.4, s. 57.1.11. -/
def inspectorGeneralSuspensionContinues
    (daysAfterClerkOrSecretaryReceives : Nat) (reversed : Prop) : Prop :=
  daysAfterClerkOrSecretaryReceives < 91 ∧ ¬ reversed

/-- C-11.4, s. 57.1.12. -/
def coveredPersonReversalRecommendationTimely
    (daysAfterReceipt : Nat) (sentToCompetentCouncil reasoned : Prop) : Prop :=
  daysAfterReceipt ≤ 15 ∧ sentToCompetentCouncil ∧ reasoned

/-- C-11.4, s. 57.1.12.1. -/
def inspectorGeneralExcludedFromContractingActFunctions
    (functionUnderContractingActTitleIV : Prop) : Prop :=
  functionUnderContractingActTitleIV

/-- C-11.4, s. 57.1.13. -/
def informationMayBeCommunicatedToInspectorGeneral
    (relevantToMandate containsHealthInformation otherStatutoryException lawyerOrNotaryClientSecrecyBlocks : Prop) : Prop :=
  relevantToMandate ∧
    ¬ containsHealthInformation ∧ ¬ otherStatutoryException ∧ ¬ lawyerOrNotaryClientSecrecyBlocks

/-- C-11.4, s. 57.1.14. -/
def inspectorGeneralIdentityReleaseAllowed
    (withinMandate cityPoliceRecipient antiCorruptionCommissionerRecipient : Prop) : Prop :=
  withinMandate ∧ (cityPoliceRecipient ∨ antiCorruptionCommissionerRecipient)

/-- C-11.4, s. 57.1.15. -/
def inspectorGeneralReprisalFineInDollars (naturalPerson subsequentOffence : Bool) : Nat × Nat :=
  let factor := if subsequentOffence then 2 else 1; if naturalPerson then (factor * 5000, factor * 30000) else (factor * 15000, factor * 250000)

/-- C-11.4, s. 57.1.16. -/
def inspectorGeneralObstructionFineInDollars (naturalPerson subsequentOffence : Bool) : Nat × Nat :=
  let factor := if subsequentOffence then 2 else 1; if naturalPerson then (factor * 5000, factor * 30000) else (factor * 15000, factor * 100000)

/-- C-11.4, s. 57.1.17. -/
def inspectorGeneralRelatedOffenceParticipation
    (helpsOrInduces offenceUnder57point1point15Or16 : Prop) : Prop :=
  helpsOrInduces ∧ offenceUnder57point1point15Or16

/-- C-11.4, s. 57.1.18. -/
def inspectorGeneralAntiCorruptionDisclosureDuty
    (inspectorBelievesStatutoryWrongdoingMayHaveOccurred : Prop) : Prop :=
  inspectorBelievesStatutoryWrongdoingMayHaveOccurred

/-- C-11.4, s. 57.1.19. -/
def inspectorGeneralAssistantDesignationGate
    (fromPersonnel inWriting qualificationAndDisqualificationChecksSatisfied : Prop) (termYears : Nat) : Prop :=
  fromPersonnel ∧ inWriting ∧ qualificationAndDisqualificationChecksSatisfied ∧ termYears ≤ 5

/-- C-11.4, s. 57.1.20. -/
def inspectorGeneralReportConflictDisclosureRequired
    (potentialConflictBetweenPersonalInterestAndOfficialDuties : Prop) : Prop :=
  potentialConflictBetweenPersonalInterestAndOfficialDuties

/-- C-11.4, s. 57.1.21. -/
def inspectorGeneralAppropriationMeetsMinimum
    (appropriation otherOperatingAppropriations : Nat) : Prop :=
  11 * otherOperatingAppropriations ≤ 10000 * appropriation

/-- C-11.4, s. 57.1.22. -/
def inspectorGeneralResourceManagementDuty
    (cityPolicyOrStandard coversResourcesAssignedToMandate : Prop) : Prop :=
  cityPolicyOrStandard ∧ coversResourcesAssignedToMandate

/-- C-11.4, s. 57.1.23. -/
def inspectorGeneralAnnualReportDeliverySatisfied
    (sentByMarch31 sentClerk sentMayor sentAntiCorruptionCommissioner sentAmp : Prop) : Prop :=
  sentByMarch31 ∧ sentClerk ∧ sentMayor ∧ sentAntiCorruptionCommissioner ∧ sentAmp

end QuebecLaw.MontrealCharter.Provisions051To100
