namespace QuebecLaw.LongueuilCharter.Provisions042To082

/-- C-11.3, s. 33. -/
def executiveCommitteeContractBelowThreshold (projectedExpenditure statutoryThreshold : Nat) : Prop :=
  projectedExpenditure < statutoryThreshold

/-- C-11.3, s. 34. -/
def councilDelegationBylawGate
    (actWithinCouncilJurisdiction internalBylawDelegates statutoryNondelegablePower : Prop) : Prop :=
  actWithinCouncilJurisdiction ∧ internalBylawDelegates ∧ ¬ statutoryNondelegablePower

/-- C-11.3, s. 35. -/
def executiveSubdelegationGate
    (delegateIsCityOfficerOrEmployee executiveBylawProvides directStatutoryExecutivePower delegatedCityPower permittedByCityBylaws : Prop) : Prop :=
  delegateIsCityOfficerOrEmployee ∧
    executiveBylawProvides ∧ (directStatutoryExecutivePower ∨ (delegatedCityPower ∧ permittedByCityBylaws))

/-- C-11.3, s. 36. -/
def executiveDelegationVoteSatisfied (supportingVotes councilMemberVotes : Nat) : Prop :=
  0 < councilMemberVotes ∧
    supportingVotes ≤ councilMemberVotes ∧ 2 * councilMemberVotes ≤ 3 * supportingVotes

/-- C-11.3, s. 38. -/
def electoralBoroughRepresentationSatisfied (councillorsResult scheduleBRequirement : Nat) : Prop :=
  councillorsResult = scheduleBRequirement

/-- C-11.3, s. 42. -/
def cityEmployerDespiteBoroughAssignment (cityOfficerOrEmployee : Prop) : Prop :=
  cityOfficerOrEmployee

/-- C-11.3, s. 43. -/
def boroughAssignmentAuthority (cityAssignedOfficerOrEmployee : Prop) : Prop :=
  cityAssignedOfficerOrEmployee

/-- C-11.3, s. 44. -/
def eligibleBoroughStaffPriorityRequired
    (staffingOrRecall qualifiesForReassignmentOrSelection alreadyInBorough : Prop) : Prop :=
  staffingOrRecall ∧ qualifiesForReassignmentOrSelection ∧ alreadyInBorough

/-- C-11.3, s. 45. -/
def boroughMemorandumRequired
    (collectiveAgreementSigned listedTopicWithinStatutoryLimits : Prop) : Prop :=
  collectiveAgreementSigned ∧ listedTopicWithinStatutoryLimits

/-- C-11.3, s. 54.1. -/
def artsCouncilEstablishedByBylaw (cityCouncilEstablishmentBylaw : Prop) : Prop :=
  cityCouncilEstablishmentBylaw

/-- C-11.3, s. 54.2. -/
def artsGrantRecommendationWithinFunds
    (selectedEligibleRecipientOrEvent recommendedPayment amountWithinAvailableFunds : Prop) : Prop :=
  selectedEligibleRecipientOrEvent ∧ recommendedPayment ∧ amountWithinAvailableFunds

/-- C-11.3, s. 54.3. -/
def artsCouncilBylawContentsSatisfied
    (membershipAndQualifications termAndAppointmentRules managementAndOperationRules meetingProcedures : Prop) : Prop :=
  membershipAndQualifications ∧
    termAndAppointmentRules ∧ managementAndOperationRules ∧ meetingProcedures

/-- C-11.3, s. 54.4. -/
def artsMemberCitizenshipAndDomicileSatisfied
    (canadianCitizen domiciledWithinCityTerritory : Prop) : Prop :=
  canadianCitizen ∧ domiciledWithinCityTerritory

/-- C-11.3, s. 54.5. -/
def artsCouncilExpenseReimbursementAllowed
    (expenseAuthorized incurredInExerciseOfFunctions : Prop) : Prop :=
  expenseAuthorized ∧ incurredInExerciseOfFunctions

/-- C-11.3, s. 54.6. -/
def artsTreasurerByOffice (isCityTreasurer isDesignatedAssistant : Prop) : Prop :=
  isCityTreasurer ∨ isDesignatedAssistant

/-- C-11.3, s. 54.7. -/
def artsCouncilAuditTimely (daysAfterYearEnd : Nat) (cityAuditorReportsToCity : Prop) : Prop :=
  daysAfterYearEnd ≤ 120 ∧ cityAuditorReportsToCity

/-- C-11.3, s. 54.8. -/
def specialArtsFundCustodySatisfied (fundInArtsCouncilTreasurerCustody : Prop) : Prop :=
  fundInArtsCouncilTreasurerCustody

/-- C-11.3, s. 54.9. -/
def artsCouncilQualifyingFundReceipt
    (giftLegacyOrGrant cityBudgetVote unusedAnnualAllocation : Prop) : Prop :=
  giftLegacyOrGrant ∨ cityBudgetVote ∨ unusedAnnualAllocation

/-- C-11.3, s. 54.10. -/
def artsCouncilFundUseAllowed (recommendedGrant administrativeCost : Prop) : Prop :=
  recommendedGrant ∨ administrativeCost

/-- C-11.3, s. 54.11. -/
def artsCouncilExtensionGate
    (portionWithinFiftyKilometres optInResolutionTransmitted resolutionInForce : Prop) : Prop :=
  portionWithinFiftyKilometres ∧ optInResolutionTransmitted ∧ resolutionInForce

/-- C-11.3, s. 54.12. -/
def participatingMunicipalityContributionTermsSatisfied
    (amountFixed conditionsFixed timeFixed : Prop) : Prop :=
  amountFixed ∧ conditionsFixed ∧ timeFixed

/-- C-11.3, s. 54.13. -/
def participatingMunicipalityContributionRequired
    (artsCouncilHasJurisdiction annualContributionFixed : Prop) : Prop :=
  artsCouncilHasJurisdiction ∧ annualContributionFixed

/-- C-11.3, s. 54.14. -/
def artsDivisionTerritoryExtended (forArtsDivision coveredUnderSection54point11 : Prop) : Prop :=
  forArtsDivision ∧ coveredUnderSection54point11

/-- C-11.3, s. 54.15. -/
def publicParticipationOfficeName : String :=
  "Office de participation publique de Longueuil"

/-- C-11.3, s. 54.16. -/
def officePresidentAppointmentVoteSatisfied
    (competentInPublicConsultation : Prop) (supportingVotes votesCast : Nat) : Prop :=
  competentInPublicConsultation ∧
    0 < votesCast ∧ supportingVotes ≤ votesCast ∧ 2 * votesCast ≤ 3 * supportingVotes

/-- C-11.3, s. 54.17. -/
def additionalCommissionerAppointmentGate
    (presidentRequests specialConsultationCompetence : Prop) (supportingVotes votesCast : Nat) : Prop :=
  presidentRequests ∧
    specialConsultationCompetence ∧ 0 < votesCast ∧ supportingVotes ≤ votesCast ∧ 2 * votesCast ≤ 3 * supportingVotes

/-- C-11.3, s. 54.17.1. -/
def officeEthicsCodeDutySatisfied (officeAdoptedCommissionerCode cityCouncilApproved : Prop) : Prop :=
  officeAdoptedCommissionerCode ∧ cityCouncilApproved

/-- C-11.3, s. 54.18. -/
def officeRoleDisqualified
    (cityOrBoroughCouncilMember cityOfficerOrEmployee roleIsCommissioner : Prop) : Prop :=
  cityOrBoroughCouncilMember ∨ (cityOfficerOrEmployee ∧ roleIsCommissioner)

end QuebecLaw.LongueuilCharter.Provisions042To082
