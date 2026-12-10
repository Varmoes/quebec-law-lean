namespace QuebecLaw.DepositProtection.ProtectedFinancialContractsOriginal

/-- A-26-2019-02, s. 1. Eligible asset with protected-contract security or title-transfer support. -/
def financialGuarantee (eligibleAsset securityForProtectedContract titleTransferSupport : Prop) : Prop :=
  eligibleAsset ∧ (securityForProtectedContract ∨ titleTransferSupport)

/-- A-26-2019-02, s. 2. The principal contract classes and qualifying arrangements derived from them. -/
def protectedFinancialContract (regulatedDerivative recurrentDerivative borrowingLending
    clearingSettlement securitiesDepository repurchaseOrBuySellback qualifyingMarginLoan
    qualifyingCombination masterAgreement guaranteeArrangement financialGuaranteeArrangement : Prop) : Prop :=
  regulatedDerivative ∨ recurrentDerivative ∨ borrowingLending ∨ clearingSettlement ∨
    securitiesDepository ∨ repurchaseOrBuySellback ∨ qualifyingMarginLoan ∨ qualifyingCombination ∨
    masterAgreement ∨ guaranteeArrangement ∨ financialGuaranteeArrangement

/-- A-26-2019-02, s. 3. Constituents of the eligible-acquirer certification. -/
def eligibleAcquirer (acquirerUnder40_46 eligibleLegalPerson certifiedInWriting
    maintainsRequiredAuthorizations assetsExceedLiabilities canDischargeObligations
    creditworthinessAtLeastAsGood : Prop) : Prop :=
  acquirerUnder40_46 ∧ ¬ eligibleLegalPerson ∧ certifiedInWriting ∧ maintainsRequiredAuthorizations ∧
    assetsExceedLiabilities ∧ canDischargeObligations ∧ creditworthinessAtLeastAsGood

/-- A-26-2019-02, s. 4. Measures preserved under sections 40.15 and 40.16. -/
def measurePreserved (compliesWithContract preliminaryMeasureForFailure nettingOrSetOff
    financialGuaranteeMeasure : Prop) : Prop :=
  compliesWithContract ∧ (preliminaryMeasureForFailure ∨ nettingOrSetOff ∨ financialGuaranteeMeasure)

/-- A-26-2019-02, s. 5. Contractual measure within the carve-out, subject to paragraph-specific bars. -/
def measureWithinSection5CarveOut (compliesWithContract listedMeasure paragraphTwoSoleReason
    paragraphTwoException paragraphThreeBar : Prop) : Prop :=
  compliesWithContract ∧ listedMeasure ∧
    (¬ paragraphTwoSoleReason ∨ paragraphTwoException) ∧ ¬ paragraphThreeBar

/-- A-26-2019-02, s. 6. The notice route for measures concerning non-transferred contracts. -/
def measureAvailableOnNotice (listedMeasure listedInsolvencyOrBoardOrderReason
    qualifyingNontransferNotice noticeGiven : Prop) : Prop :=
  listedMeasure ∧ listedInsolvencyOrBoardOrderReason ∧ qualifyingNontransferNotice ∧ noticeGiven

/-- A-26-2019-02, s. 7. Timing and absence of a qualifying undertaking before the cut-off. -/
def measureAvailableAfterCutoff (listedMeasure listedInsolvencyOrBoardOrderReason
    cutoffReached undertakingBeforeCutoff : Prop) : Prop :=
  listedMeasure ∧ listedInsolvencyOrBoardOrderReason ∧ cutoffReached ∧ ¬ undertakingBeforeCutoff

/-- A-26-2019-02, s. 7. Business-day test as stated in the enactment. -/
def businessDay (saturday quebecStatutoryHoliday : Prop) : Prop :=
  ¬ saturday ∧ ¬ quebecStatutoryHoliday

/-- A-26-2019-02, s. 8. Earlier of the two applicable times on a common time scale. -/
def earlierAvailability (noticeTime cutoffTime : Nat) : Nat :=
  min noticeTime cutoffTime

/-- A-26-2019-02, s. 9. Insolvency or deterioration survives to the time it is invoked. -/
def insolvencyReasonAvailable (existsWhenInvoked : Prop) : Prop :=
  existsWhenInvoked

/-- A-26-2019-02, s. 10. Application of the s. 5 second-paragraph restriction to a clearing house contract. -/
def clearingHouseRestrictionApplies (amfUndertakesNeededAssistance : Prop) : Prop :=
  amfUndertakesNeededAssistance

/-- A-26-2019-02, s. 11. Qualified recipient and completeness of the contractual transfer bundle. -/
def transferComplies (eligibleAcquirer eligibleLegalPerson allSameOrAffiliatedCounterpartyContracts
    allObligations allSecurityRights : Prop) : Prop :=
  (eligibleAcquirer ∨ eligibleLegalPerson) ∧
    allSameOrAffiliatedCounterpartyContracts ∧ allObligations ∧ allSecurityRights

/-- A-26-2019-02, s. 12. Period for term substitutions and the deemed section 11 references. -/
def transitionalReadingApplies (dateYYYYMMDD : Nat) : Prop :=
  20190331 ≤ dateYYYYMMDD ∧ dateYYYYMMDD ≤ 20190612

/-- A-26-2019-02, s. 13. Express original commencement. -/
def originalCommencementYYYYMMDD : Nat :=
  20190331

end QuebecLaw.DepositProtection.ProtectedFinancialContractsOriginal
