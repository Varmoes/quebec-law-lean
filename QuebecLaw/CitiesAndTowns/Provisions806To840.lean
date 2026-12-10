namespace QuebecLaw.CitiesAndTowns.Provisions806To840

/-- C-19, s. 468.6. -/
def OperatingCosts468_6 (consumptionCriterionApplies proportionalToActualConsumption withinApplicableCapacity alternateMethodInAgreement : Prop) : Prop :=
  (consumptionCriterionApplies ∧
    proportionalToActualConsumption ∧ withinApplicableCapacity) ∨ (¬ consumptionCriterionApplies ∧ alternateMethodInAgreement)

/-- C-19, s. 468.7. -/
def OperatingMode468_7 (partySuppliesServices municipalityDelegatesJurisdiction delegationIncludesBylawsOrTaxes intermunicipalManagement : Prop) : Prop :=
  partySuppliesServices ∨ (municipalityDelegatesJurisdiction ∧
    ¬ delegationIncludesBylawsOrTaxes) ∨ intermunicipalManagement

/-- C-19, s. 468.8. -/
def ImplementationCommittee468_8 (supplyOrDelegation agreementCreatesCommittee : Prop) : Prop :=
  supplyOrDelegation ∧ agreementCreatesCommittee

def SpendingAuthorization468_8 (authorizedByRelevantMunicipalCouncil : Prop) : Prop :=
  authorizedByRelevantMunicipalCouncil

/-- C-19, s. 468.9. -/
def DelegatedPowers468_9 (jurisdictionDelegatedByAgreementParty necessaryToCarryOutAgreement : Prop) : Prop :=
  jurisdictionDelegatedByAgreementParty ∧ necessaryToCarryOutAgreement

/-- C-19, s. 468.10. -/
def BoardAgreementTerms468_10 (section468_3Particulars nameStated quebecHeadOfficeStated directorVoteAllocationsStated : Prop) : Prop :=
  section468_3Particulars ∧ nameStated ∧ quebecHeadOfficeStated ∧ directorVoteAllocationsStated

/-- C-19, s. 468.11. -/
def BoardOrderInForce468_11 (noticeOfIssuancePublishedInGazette : Prop) : Prop :=
  noticeOfIssuancePublishedInGazette

/-- C-19, s. 468.12. -/
def ManagementBoardLegalPerson468_12 (isIntermunicipalManagementBoard : Prop) : Prop :=
  isIntermunicipalManagementBoard

/-- C-19, s. 468.13. -/
def BoardFunction468_13 (carriesOutObjectOfAgreement : Prop) : Prop :=
  carriesOutObjectOfAgreement

/-- C-19, s. 468.14. -/
def RevenueUse468_14 (forPerformanceOfObligationsAndCarryingOutObject : Prop) : Prop :=
  forPerformanceOfObligationsAndCarryingOutObject

/-- C-19, s. 468.14.1. -/
def GeneralFundReimbursement468_14_1 (capitalExpenseFromFund benefitsOnlySomeMunicipalities bylawDetailsAmountExpenseAndShares : Prop) (repaymentTerm usefulLife : Nat) : Prop :=
  capitalExpenseFromFund ∧
    benefitsOnlySomeMunicipalities ∧ bylawDetailsAmountExpenseAndShares ∧ repaymentTerm ≤ usefulLife

/-- C-19, s. 468.14.2. -/
def AliquotShare468_14_2 (perAgreementAllocation repaysFunds : Prop) (compensationCents equivalentCapitalMarketInterestCents : Nat) : Prop :=
  perAgreementAllocation ∧ repaysFunds ∧ compensationCents = equivalentCapitalMarketInterestCents

/-- C-19, s. 468.14.3. -/
def MunicipalApproval468_14_3 (expressApproval authenticatedCopyReceived secondRegularSittingReached noDecisionBySecondRegularSitting : Prop) : Prop :=
  expressApproval ∨ (authenticatedCopyReceived ∧
    secondRegularSittingReached ∧ noDecisionBySecondRegularSitting)

/-- C-19, s. 468.14.4. -/
def RatepayerRequest468_14_4 (requestByConcernedRatepayer sentToMinister : Prop) (daysAfterPublication : Nat) : Prop :=
  requestByConcernedRatepayer ∧ sentToMinister ∧ daysAfterPublication ≤ 30

/-- C-19, s. 468.14.5. -/
def MinisterialNotice468_14_5 (boardInformed voterApprovalRequired eachBenefitingMunicipalityInformed : Prop) : Prop :=
  boardInformed ∧ (voterApprovalRequired → eachBenefitingMunicipalityInformed)

/-- C-19, s. 468.15. -/
def TerritorialJurisdiction468_15 (inTerritoryOfMunicipalityPartyToAgreement : Prop) : Prop :=
  inTerritoryOfMunicipalityPartyToAgreement

/-- C-19, s. 468.16. -/
def MunicipalDelegate468_16 (fromParticipatingMunicipalCouncil selectedByMunicipality countsSetInAgreementAndOrder : Prop) : Prop :=
  fromParticipatingMunicipalCouncil ∧ selectedByMunicipality ∧ countsSetInAgreementAndOrder

/-- C-19, s. 468.17. -/
def FirstMeetingChair468_17 (chairChosenFromBoardAtFirstMeeting : Prop) (daysAfterOrderCommencement : Nat) : Prop :=
  chairChosenFromBoardAtFirstMeeting ∧ daysAfterOrderCommencement ≤ 60

/-- C-19, s. 468.18. -/
def FirstMeetingOfficers468_18 (secretaryAppointed treasurerAppointed combinedSecretaryTreasurerAppointed : Prop) : Prop :=
  (secretaryAppointed ∧ treasurerAppointed) ∨ combinedSecretaryTreasurerAppointed

/-- C-19, s. 468.19. -/
def Quorum468_19 (present totalMembers : Nat) : Prop :=
  totalMembers < 2 * present ∧ present ≤ totalMembers

/-- C-19, s. 468.20. -/
def DecisionCarries468_20 (votesFor votesAgainst : Nat) : Prop :=
  votesAgainst < votesFor

/-- C-19, s. 468.21. -/
def MustVote468_21 (isChair disqualifyingInterest ethicsRuleCouldBeBreached : Prop) : Prop :=
  ¬ isChair ∧ ¬ disqualifyingInterest ∧ ¬ ethicsRuleCouldBeBreached

/-- C-19, s. 468.23. -/
def ContinuesAfterTerm468_23 (reElectedAtFollowingElection oathTakenOnTime : Prop) : Prop :=
  reElectedAtFollowingElection ∧ oathTakenOnTime

/-- C-19, s. 468.24. -/
def ResignationEffective468_24 (writtenResignationDeliveredToSecretary : Prop) : Prop :=
  writtenResignationDeliveredToSecretary

/-- C-19, s. 468.25. -/
def VacancyFilledOnTime468_25 (daysAfterVacancy : Nat) : Prop :=
  daysAfterVacancy ≤ 30

/-- C-19, s. 468.26. -/
def RemunerationRegime468_26 (bylawRemuneration expenseAllowance reimbursement : Prop) : Prop :=
  bylawRemuneration ∨ expenseAllowance ∨ reimbursement

/-- C-19, s. 468.27. -/
def StaffAppointment468_27 (boardDeemsAdvisable necessaryForOperation : Prop) : Prop :=
  boardDeemsAdvisable ∧ necessaryForOperation

/-- C-19, s. 468.27.1. -/
def EthicsCode468_27_1 (boardAdoptedCode appliesToOfficersAndEmployees : Prop) : Prop :=
  boardAdoptedCode ∧ appliesToOfficersAndEmployees

/-- C-19, s. 468.28. -/
def SpecialMeetingRequest468_28 (writtenToSecretary subjectStated requestedByChair : Prop) (requestingMembers totalMembers : Nat) : Prop :=
  writtenToSecretary ∧
    subjectStated ∧ (requestedByChair ∨ (0 < totalMembers ∧ totalMembers ≤ 3 * requestingMembers ∧ requestingMembers ≤ totalMembers))

def MeetingNotice468_28 (issuedBySecretary notifiedAsPrescribedByBoardResolution
    subjectStated : Prop) : Prop :=
  issuedBySecretary ∧ notifiedAsPrescribedByBoardResolution ∧ subjectStated

/-- C-19, s. 468.28.1. -/
def RemoteParticipation468_28_1 (realTimeMutualSightAndSound participantInQuebecOrBorderingProvince budgetDrawingMeeting safetyReason healthReasonWithCertificate significantPersistentDisabilityBarrier pregnancyOrBirthOrAdoption : Prop) : Prop :=
  realTimeMutualSightAndSound ∧
    participantInQuebecOrBorderingProvince ∧ (¬ budgetDrawingMeeting ∨ safetyReason ∨ healthReasonWithCertificate ∨ significantPersistentDisabilityBarrier ∨ pregnancyOrBirthOrAdoption)

def MustRecordMeeting468_28_1 (participatingRemotely totalMembers : Nat) : Prop :=
  totalMembers < 2 * participatingRemotely ∧ participatingRemotely ≤ totalMembers

/-- C-19, s. 468.29. -/
def InternalBylaw468_29 (concernsInternalManagement : Prop) : Prop :=
  concernsInternalManagement

/-- C-19, s. 468.29.1. -/
def HeadOfficeChange468_29_1 (boardResolution destinationInQuebec : Prop) : Prop :=
  boardResolution ∧ destinationInQuebec

/-- C-19, s. 468.30. -/
def EvidenceOfContents468_30 (minutesDrawnBySecretaryAndApproved copyOrExtractCertifiedByAuthorizedOfficer : Prop) : Prop :=
  minutesDrawnBySecretaryAndApproved ∨ copyOrExtractCertifiedByAuthorizedOfficer

/-- C-19, s. 468.31. -/
def ContractDocumentAccessMayBeRefused468_31 (coveredSection33Contract reasonUnderAccessAct28Or29 : Prop) : Prop :=
  coveredSection33Contract ∧ reasonUnderAccessAct28Or29

/-- C-19, s. 468.32. -/
def ExtraTerritorialImmovableAcquisition468_32 (drinkingWaterWastewaterOrAirport eligibleImmovableOutsideTerritory byAgreementOrExpropriation : Prop) (distanceKilometres : Nat) : Prop :=
  drinkingWaterWastewaterOrAirport ∧
    eligibleImmovableOutsideTerritory ∧ byAgreementOrExpropriation ∧ distanceKilometres ≤ 50

end QuebecLaw.CitiesAndTowns.Provisions806To840
