/-! Partial I-13.2.2 model of premiums and cooperative-group resolution. -/
namespace QuebecLaw.DepositProtection.PremiumsAndResolution

def cooperativeGroupPremiumTreatmentAvailable (regulationAuthorizes qualifyingMemberOrFederation :
    Prop) : Prop :=
  regulationAuthorizes ∧ qualifyingMemberOrFederation

inductive MitigationAction where
  | advanceOrDebtGuarantee | acquireAssets | depositOrDepositGuarantee | mergerOrAcquisitionLossGuarantee
  | equivalentPlanAgreement (ministerAuthorized sharedGuaranteeAndEquivalentPlan : Prop)
  | createQuebecLiquidationVehicle | acquireIssuedSecurity | seekCourtOrderedSaleOrMerger

def MitigationAction.allowed : MitigationAction → Prop
  | .equivalentPlanAgreement authorization requirements => authorization ∧ requirements
  | _ => True

def liquidationOrReceivershipAvailable (revokedAuthorizationForLiquidation
    currentlyAuthorizedForReceivership : Prop) : Prop :=
  revokedAuthorizationForLiquidation ∨ currentlyAuthorizedForReceivership

inductive ResolutionBoardFunction where
  | approvePlan | orderImplementation | orderClosure | authorizeUnplannedOperation | other

def ResolutionBoardFunction.authorized : ResolutionBoardFunction → Prop
  | .other => False
  | _ => True

structure BoardGovernance where
  deputyFinanceMinisterAndAuthorityCeoExOfficio : Prop
  thirdMemberAppointedByMinisterAndRemuneratedByAuthorityOnGovernmentTerms : Prop
  thirdMemberSubjectToE61Sections32Through32Point2 : Prop
  adoptedOperatingRules : Prop
  requestedServicesAndEquipmentProvidedWithoutCharge : Prop

def BoardGovernance.compliant (facts : BoardGovernance) : Prop :=
  facts.deputyFinanceMinisterAndAuthorityCeoExOfficio ∧
    facts.thirdMemberAppointedByMinisterAndRemuneratedByAuthorityOnGovernmentTerms ∧
    facts.thirdMemberSubjectToE61Sections32Through32Point2 ∧ facts.adoptedOperatingRules ∧
    facts.requestedServicesAndEquipmentProvidedWithoutCharge

def boardUpdateOrInformationRequestAvailable (updateRequested informationConsideredNecessary :
    Prop) : Prop :=
  updateRequested ∨ informationConsideredNecessary

def statutoryFinalityTextApplies (orderOfResolutionBoard : Prop) : Prop :=
  orderOfResolutionBoard

def transposedReceivershipPowerAvailable (paragraph : Nat)
    (terminatesCoveredFinancialContract : Prop) : Prop :=
  1 ≤ paragraph ∧ paragraph ≤ 9 ∧ ¬ (paragraph = 4 ∧ terminatesCoveredFinancialContract)

inductive RestrictedResolutionMeasure where
  | commenceCivilAdministrativeOrArbitration | takePreliminaryMeasure
  | continueCoveredProceeding | continueCreditorPreliminaryMeasure | executeJudgmentOrEquivalent
  | other

def RestrictedResolutionMeasure.covered : RestrictedResolutionMeasure → Prop
  | .other => False
  | _ => True

def memberSetOffWithinLimit (claim counterfactualEntitlement : Nat) : Prop :=
  claim ≤ counterfactualEntitlement

inductive ProtectedResolutionGround where
  | insolvencyOrFinancialDeterioration
  | preResolutionDefault (monetaryUnremediedDuringFirstSixtyDays : Prop)
  | implementationOrder | resolutionOperation | conversionUnderSecurityOrLiabilityTerms | other

def ProtectedResolutionGround.protected : ProtectedResolutionGround → Prop
  | .preResolutionDefault exceptionApplies => ¬ exceptionApplies
  | .other => False
  | _ => True

def provisionInoperative (conflictsWithProtection protectedGroundCausesLossOfRightOrNewObligation :
    Prop) : Prop :=
  conflictsWithProtection ∨ protectedGroundCausesLossOfRightOrNewObligation

def creditNotRequiredSolelyByResolutionRestrictions
    (loanOrPerformanceOnCreditSoughtSolelyUnderResolutionRestrictions : Prop) : Prop :=
  loanOrPerformanceOnCreditSoughtSolelyUnderResolutionRestrictions

def authoritySupportNotRequiredByExemption (exemptionUnder40Point21 : Prop) : Prop :=
  exemptionUnder40Point21

def courtRequestProcedureCompliant (authorityNamedAsDefendant notifiedInCourtDeterminedManner :
    Prop) : Prop :=
  authorityNamedAsDefendant ∧ notifiedInCourtDeterminedManner

def specialFinancialControlsApply (coveredBorrowingInvestmentAssetTransferOrCommitment
    providedInPlan boardAuthorized : Prop) : Prop :=
  coveredBorrowingInvestmentAssetTransferOrCommitment ∧ ¬ (providedInPlan ∨ boardAuthorized)

/-- Section 40.1. May 1 through April 30 in the following year. -/
def premiumAccountingPeriod
    (startingYear : Nat) : (Nat × Nat × Nat) × (Nat × Nat × Nat) :=
  ((startingYear, 5, 1), (startingYear + 1, 4, 30))

/-- Section 40.2. Authority fixes and collects premiums for the statutory guarantee. -/
def premiumCollectionCompliant
    (authorizedInstitution coveredPeriod : Prop) (fixesAndCollectsPremium : Prop) : Prop :=
  authorizedInstitution ∧ coveredPeriod → fixesAndCollectsPremium

/-- Section 40.2.1. Determine deposits and file prescribed declaration. -/
def guaranteedDepositDeclarationCompliant
    (actualDepositsDetermined filedPrescribedForm : Prop) : Prop :=
  actualDepositsDetermined ∧ filedPrescribedForm

/-- Section 40.3. Greater of regulated percentage amount and minimum; cooperative-group regulatory option separately. -/
def premiumAmount
    (regulatedPercentageAmountOnEligibleApril30Deposits regulatedMinimum : Nat) : Nat :=
  max regulatedPercentageAmountOnEligibleApril30Deposits regulatedMinimum

/-- Section 40.4. Government-authorized premium waiver for equivalent protection. -/
def premiumMayBeWaived
    (authorizedInstitution governmentAuthorization considersEquivalentGuaranteeForQuebecDeposits : Prop) : Prop :=
  authorizedInstitution ∧ governmentAuthorization ∧ considersEquivalentGuaranteeForQuebecDeposits

/-- Section 40.5. Enumerated measures including agreement with authorization, plus receivership and liquidation separately. -/
def riskMitigationActionAllowed
    (reducesAuthorityRiskOrAvertsOrReducesThreatenedLoss compliesWithAuthorityConditions : Prop) (action : MitigationAction) : Prop :=
  reducesAuthorityRiskOrAvertsOrReducesThreatenedLoss ∧ compliesWithAuthorityConditions ∧ action.allowed

/-- Section 40.6. Plan for group member failure and implement when ordered. -/
def resolutionOperationsDutyCompliant
    (qualifyingCooperativeGroup institutionsFailureContingencyPlanned operationsOrdered implemented : Prop) : Prop :=
  qualifyingCooperativeGroup → institutionsFailureContingencyPlanned ∧ (operationsOrdered → implemented)

/-- Section 40.7. Approve plan, order implementation or closure, and authorize unplanned operations. -/
def resolutionBoardFunctionAvailable
    (function : ResolutionBoardFunction) : Prop :=
  function.authorized

/-- Section 40.8. Membership, third member terms, operating rules and free equipment and services. -/
def resolutionBoardGovernanceCompliant
    (facts : BoardGovernance) : Prop :=
  facts.compliant

/-- Section 40.9. Continuity without public funds and plan specifying authorized measures. -/
def resolutionPlanCompliant
    (sustainableDepositActivitiesDespiteFailure noPublicFunds planSpecifiesIntendedAuthorizedOperations : Prop) : Prop :=
  sustainableDepositActivitiesDespiteFailure ∧ noPublicFunds ∧ planSpecifiesIntendedAuthorizedOperations

/-- Section 40.10. Plan and amendments submitted to board, with update and information requests separately. -/
def planOrAmendmentSubmittedForApproval
    (submittedToResolutionBoard : Prop) : Prop :=
  submittedToResolutionBoard

/-- Section 40.11. Immediate board notice on group contagion risk and insufficient cooperative-law powers. -/
def boardNotificationCompliant
    (authorityConsidersGroupFailureLikely cooperativeActPowersConsideredInsufficient notifiedWithoutDelay : Prop) : Prop :=
  authorityConsidersGroupFailureLikely ∧ cooperativeActPowersConsideredInsufficient → notifiedWithoutDelay

/-- Section 40.12. Board orders implementation when deemed in public interest. -/
def boardImplementationOrderRequired
    (considersImplementationInPublicInterest : Prop) : Prop :=
  considersImplementationInPublicInterest

/-- Section 40.13. Written final order, transmission and prompt publication. -/
def resolutionOrderRecordCompliant
    (written copySentToAuthority publishedWithoutDelayInBulletin : Prop) : Prop :=
  written ∧ copySentToAuthority ∧ publishedWithoutDelayInBulletin

/-- Section 40.14. Authority as receiver through closure, with imported powers and restriction on covered contracts. -/
def authorityHoldsResolutionReceivership
    (boardOrder resolutionNotClosed legalPersonInGroupOrSecurityFund : Prop) : Prop :=
  boardOrder ∧ resolutionNotClosed ∧ legalPersonInGroupOrSecurityFund

/-- Section 40.15. Bar on new proceedings and preliminary measures, plus suspension by operation of law for covered existing matters and execution. -/
def proceedingOrMeasureRestricted
    (resolutionOngoing againstGroupLegalPerson statutoryException : Prop) (kind : RestrictedResolutionMeasure) : Prop :=
  resolutionOngoing ∧ againstGroupLegalPerson ∧ ¬ statutoryException ∧ kind.covered

/-- Section 40.16. Set-off barred against members, with member entitlement capped separately. -/
def setOffAgainstMemberBarred
    (resolutionOngoing againstGroupLegalPerson statutoryException : Prop) : Prop :=
  resolutionOngoing ∧ againstGroupLegalPerson ∧ ¬ statutoryException

/-- Section 40.17. Bar on termination, amendment or loss of term on listed grounds, and conflicting clauses inoperative. -/
def resolutionContractRestrictionApplies
    (ongoing groupParty statutoryException : Prop) (ground : ProtectedResolutionGround) : Prop :=
  ongoing ∧ groupParty ∧ ¬ statutoryException ∧ ground.protected

/-- Section 40.18. Existing membership and rights protected, with incompatible clauses inoperative. -/
def membershipRestrictionApplies
    (memberAtImplementation belongsToGroup statutoryException : Prop) (ground : ProtectedResolutionGround) : Prop :=
  memberAtImplementation ∧ belongsToGroup ∧ ¬ statutoryException ∧ ground.protected

/-- Section 40.19. Cash consideration and absence of duty to lend or extend credit under restrictions. -/
def cashConsiderationStillMayBeRequired
    (prestationToGroupLegalPerson : Prop) : Prop :=
  prestationToGroupLegalPerson

/-- Section 40.20. Qualified security agreements and rights exempt from sections 40.15–40.17. -/
def securityAgreementExempt
    (securityOnGroupMembersProperty bankOfCanadaOrAuthorityClaim exemptedUnder40Point21 : Prop) : Prop :=
  securityOnGroupMembersProperty ∧ (bankOfCanadaOrAuthorityClaim ∨ exemptedUnder40Point21)

/-- Section 40.21. Authority security exemption before resolution with board authorization and no forced support obligation. -/
def securityExemptionMayIssue
    (groupMemberApplied securityOnItsProperty boardAuthorized duringResolution : Prop) : Prop :=
  groupMemberApplied ∧ securityOnItsProperty ∧ boardAuthorized ∧ ¬ duringResolution

/-- Section 40.22. Authority regulation specifies application to defined financial contracts. -/
def contractRegulationMaySpecifyApplication
    (financialContractDeterminedByAuthorityRegulation concernsSections40Point15Through40Point18 : Prop) : Prop :=
  financialContractDeterminedByAuthorityRegulation ∧ concernsSections40Point15Through40Point18

/-- Section 40.23. Entity exemption within plan or with prior board authority. -/
def groupEntityExemptionAllowed
    (groupLegalPerson exemptedPartOfSections40Point15Through40Point18 providedInPlan boardAuthorizedInAdvance : Prop) : Prop :=
  groupLegalPerson ∧ exemptedPartOfSections40Point15Through40Point18 ∧ (providedInPlan ∨ boardAuthorizedInAdvance)

/-- Section 40.24. Court may authorize on terms for serious injury or equity, with notice to Authority as defendant. -/
def superiorCourtAuthorizationAvailable
    (otherwiseProhibitedUnder40Point15Through40Point18 seriousInjuryWithoutAuthorization equitableOnOtherGrounds : Prop) : Prop :=
  otherwiseProhibitedUnder40Point15Through40Point18 ∧ (seriousInjuryWithoutAuthorization ∨ equitableOnOtherGrounds)

/-- Section 40.25. Plan or board authority suffices, including specified federation or fund powers. Separate financial controls gate. -/
def resolutionOperationMayProceed
    (applicableResolutionOperation providedInPlan boardAuthorized : Prop) : Prop :=
  applicableResolutionOperation ∧ (providedInPlan ∨ boardAuthorized)

end QuebecLaw.DepositProtection.PremiumsAndResolution
