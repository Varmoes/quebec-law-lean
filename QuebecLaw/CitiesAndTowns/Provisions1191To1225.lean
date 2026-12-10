namespace QuebecLaw.CitiesAndTowns.Provisions1191To1225

/-- C-19, s. 585. -/
def PropertyNotice585
    (section585NoticeRuleApplies propertyDamage writtenNoticeToMunicipalClerk claimDetailsAndResidence : Prop) (daysAfterAccident : Nat) : Prop :=
  section585NoticeRuleApplies ∧
    propertyDamage ∧ writtenNoticeToMunicipalClerk ∧ claimDetailsAndResidence ∧ daysAfterAccident ≤ 15

/-- C-19, s. 586. -/
def MunicipalDamageClaimTimely586
    (section586LimitationApplies filedWithinSixMonthsOfAccrual : Prop) : Prop :=
  section586LimitationApplies ∧ filedWithinSixMonthsOfAccrual

/-- C-19, s. 587. -/
def JoinderRequired587
    (coveredStreetDamage municipalityRequestsJoinder identifiesPersonResidenceAndCapacity : Prop) : Prop :=
  coveredStreetDamage ∧ municipalityRequestsJoinder ∧ identifiesPersonResidenceAndCapacity

/-- C-19, s. 588. -/
def MunicipalPaymentMayFollow588
    (judgmentAgainstBothUnder587 firstExecutionAgainstOther returnedUnsatisfied substantiveSeizureChallenge : Prop) : Prop :=
  judgmentAgainstBothUnder587 ∧
    firstExecutionAgainstOther ∧ (returnedUnsatisfied ∨ substantiveSeizureChallenge)

/-- C-19, s. 589. -/
def ServiceOnMunicipality589 (servedClerkOrClerkTreasurer atOfficeOrDomicile : Prop) : Prop :=
  servedClerkOrClerkTreasurer ∧ atOfficeOrDomicile

/-- C-19, s. 590. -/
def MoneyJudgmentWaitingPeriod590
    (solelyPecuniaryJudgmentAgainstMunicipality : Prop) (daysAfterJudgment : Nat) : Prop :=
  solelyPecuniaryJudgmentAgainstMunicipality ∧ 30 ≤ daysAfterJudgment

/-- C-19, s. 591. -/
def TreasurerPayment591
    (judgmentCopyNotifiedToCouncilOffice authorizedByCouncilOrMayor fundsAvailable followsSection477Bylaws : Prop) : Prop :=
  judgmentCopyNotifiedToCouncilOffice ∧
    authorizedByCouncilOrMayor ∧ fundsAvailable ∧ followsSection477Bylaws

/-- C-19, s. 592. -/
def LevyResolution592 (notifiedJudgment availableFundsInsufficient : Prop) : Prop :=
  notifiedJudgment ∧ availableFundsInsufficient

/-- C-19, s. 593. -/
def CourtMayExtend593 (applicationToJudgmentCourt timeCourtDeemsNecessaryToLevy : Prop) : Prop :=
  applicationToJudgmentCourt ∧ timeCourtDeemsNecessaryToLevy

/-- C-19, s. 594. -/
def BailiffInstructions594
    (judgmentUnsatisfied applicablePaymentPeriodElapsed notificationReturnProduced : Prop) : Prop :=
  judgmentUnsatisfied ∧ applicablePaymentPeriodElapsed ∧ notificationReturnProduced

/-- C-19, s. 595. -/
def ExecutionNoticeForm595 (clerkSigned courtSeal addressedToDistrictClerk : Prop) : Prop :=
  clerkSigned ∧ courtSeal ∧ addressedToDistrictClerk

/-- C-19, s. 596. -/
def ExecutionDuty596 (requirementInWritOrSubsequentCourtOrder executionWithoutDelay : Prop) : Prop :=
  requirementInWritOrSubsequentCourtOrder ∧ executionWithoutDelay

/-- C-19, s. 597. -/
def ClerkAccess597 (recordsDepositedAtCouncilOffice : Prop) : Prop :=
  recordsDepositedAtCouncilOffice

/-- C-19, s. 598. -/
def ClerkTakesDocuments598 (necessaryForJudgmentOrCourtOrder : Prop) : Prop :=
  necessaryForJudgmentOrCourtOrder

/-- C-19, s. 599. -/
def ReplacementValuation599 (noApplicableRoll rollImpossibleForSeizingOfficerToObtain : Prop) : Prop :=
  noApplicableRoll ∨ rollImpossibleForSeizingOfficerToObtain

/-- C-19, s. 600. -/
def CostsTaxation600 (clerkFeesCostsOrDisbursements determinedByIssuingCourtJudge : Prop) : Prop :=
  clerkFeesCostsOrDisbursements ∧ determinedByIssuingCourtJudge

/-- C-19, s. 601. -/
def ReturnRecords601 (fullAmountInterestAndCostsLevied : Prop) : Prop :=
  fullAmountInterestAndCostsLevied

/-- C-19, s. 602. -/
def MunicipalEntitlement602 (arrearsUnderSpecialRoll surplusWithClerk : Prop) : Prop :=
  arrearsUnderSpecialRoll ∨ surplusWithClerk

/-- C-19, s. 603. -/
def ExecutionOrder603 (orderFromCourt facilitatesCompleteExecutionOfFiledNotice : Prop) : Prop :=
  orderFromCourt ∧ facilitatesCompleteExecutionOfFiledNotice

/-- C-19, s. 604. -/
def OrdinaryExecution604 (judgmentAgainstMunicipality propertyHeldInMunicipalName : Prop) : Prop :=
  judgmentAgainstMunicipality ∧ propertyHeldInMunicipalName

/-- C-19, s. 604.1. -/
def RoadDamageExemption604_1
    (objectOnRoadwayWalkwayOrBikewayCausesDamage roadwayOrBikewayConditionDamagesTyresOrSuspension : Prop) : Prop :=
  objectOnRoadwayWalkwayOrBikewayCausesDamage ∨ roadwayOrBikewayConditionDamagesTyresOrSuspension

/-- C-19, s. 604.2. -/
def FenceExemption604_2
    (damageFromMissingFenceBetweenCoveredRightOfWayAndAdjacentLand : Prop) : Prop :=
  damageFromMissingFenceBetweenCoveredRightOfWayAndAdjacentLand

/-- C-19, s. 604.3. -/
def ContractorFaultExemption604_3
    (faultOfBuilderOrContractorEntrustedWithCoveredWork duringWork : Prop) : Prop :=
  faultOfBuilderOrContractorEntrustedWithCoveredWork ∧ duringWork

/-- C-19, s. 604.4. -/
def SnowIceExemptionPreserved604_4 (section585Paragraph7ExemptionApplies : Prop) : Prop :=
  section585Paragraph7ExemptionApplies

/-- C-19, s. 604.6. -/
def MunicipalDefenceObligation604_6
    (coveredProceedingOrInquiry writtenCaseSpecificRenunciation criminalProceeding withdrawnDismissedOrFinallyAcquitted : Prop) : Prop :=
  coveredProceedingOrInquiry ∧
    ¬ writtenCaseSpecificRenunciation ∧ (¬ criminalProceeding ∨ withdrawnDismissedOrFinallyAcquitted)

/-- C-19, s. 604.7. -/
def RepaymentOfDefenceExpenses604_7
    (municipalityRequestsRepayment listedRepaymentGround justifiedRequest proceedingUnderE2_2Section312_1 : Prop) : Prop :=
  municipalityRequestsRepayment ∧
    listedRepaymentGround ∧ justifiedRequest ∧ ¬ proceedingUnderE2_2Section312_1

/-- C-19, s. 604.8. -/
def RepaymentBalance604_8
    (consideredReasonableProtectionFromDutyRelatedFinancialLoss consideredProtectionOfMunicipalFundsAgainstExceptionalMisconduct objectivesWeighedAgainstEachOther : Prop) : Prop :=
  consideredReasonableProtectionFromDutyRelatedFinancialLoss ∧
    consideredProtectionOfMunicipalFundsAgainstExceptionalMisconduct ∧ objectivesWeighedAgainstEachOther

/-- C-19, s. 604.9. -/
def DefenceRulesApplyOnReimbursementRecourse604_9
    (contestedReimbursementRight municipalityPursuesJudicialRecourse : Prop) : Prop :=
  contestedReimbursementRight ∧ municipalityPursuesJudicialRecourse

/-- C-19, s. 604.10. -/
def MunicipalityPaysThirdPartyDamages604_10
    (damagesOwingFromCouncilMemberDutyRelatedFault grossIntentionalOrSeparableFault unauthorizedAdmissionOrSelfDirectedDefence : Prop) : Prop :=
  damagesOwingFromCouncilMemberDutyRelatedFault ∧
    ¬ grossIntentionalOrSeparableFault ∧ ¬ unauthorizedAdmissionOrSelfDirectedDefence

/-- C-19, s. 604.11. -/
def MaterialLossIndemnity604_11
    (materialLossInCoveredDuties qualifyingBylaw applicationWithinBylawTime councilApproves : Prop) : Prop :=
  materialLossInCoveredDuties ∧ qualifyingBylaw ∧ applicationWithinBylawTime ∧ councilApproves

/-- C-19, s. 604.12. -/
def BenefitAsOfficeCondition604_12
    (benefitUnderThisDivision providedAppliedForDeliberatedOrVotedWhileCouncilMember : Prop) : Prop :=
  benefitUnderThisDivision ∧ providedAppliedForDeliberatedOrVotedWhileCouncilMember

/-- C-19, s. 604.13. -/
def StatutoryBenefitPrevails604_13
    (otherListedInstrumentBenefit lessAdvantageousThanBenefitUnderDivision : Prop) : Prop :=
  otherListedInstrumentBenefit ∧ lessAdvantageousThanBenefitUnderDivision

end QuebecLaw.CitiesAndTowns.Provisions1191To1225
