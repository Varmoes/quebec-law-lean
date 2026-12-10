namespace QuebecLaw.MunicipalTaxation.Provisions321To360

/-- F-2.1, s. 210.18. -/
def GrantDeemedFiscalRefund210_18 (grantPaidUnderDivision : Prop) : Prop :=
  grantPaidUnderDivision

/-- F-2.1, s. 210.19. -/
def GrantFunding210_19 (grantOwingUnderDivision drawnFromTaxationActRevenues : Prop) : Prop :=
  grantOwingUnderDivision ∧ drawnFromTaxationActRevenues

/-- F-2.1, s. 210.20. -/
def GrantDivisionDeemedFiscalLaw210_20
    (provisionInGrantDivision forTaxAdministrationAct : Prop) : Prop :=
  provisionInGrantDivision ∧ forTaxAdministrationAct

/-- F-2.1, s. 211. -/
def GolfCourseCapApplies211
    (usedAsGolfCourse openToPublic filingsUnder212Satisfied : Prop) (areaHectares : Nat) : Prop :=
  usedAsGolfCourse ∧ openToPublic ∧ filingsUnder212Satisfied ∧ 20 ≤ areaHectares

/-- F-2.1, s. 212. -/
def GolfCourseFilings212
    (ownerFiledAtLandRegistry andLocalClerk deedDescribesLand includesSurveyorsPlanAndTechnicalDescription : Prop) : Prop :=
  ownerFiledAtLandRegistry ∧
    andLocalClerk ∧ deedDescribesLand ∧ includesSurveyorsPlanAndTechnicalDescription

/-- F-2.1, s. 213. -/
def GolfCourseUseCessation213
    (landPreviouslyCoveredBy211 ceasedGolfCourseUse personLiableForUnitTax : Prop) (pastPeriods : Nat) : Prop :=
  landPreviouslyCoveredBy211 ∧ ceasedGolfCourseUse ∧ personLiableForUnitTax ∧ pastPeriods ≤ 10

/-- F-2.1, s. 220.2. -/
def ForestProducerScope220_2 (holdsCertificateIssuedUnderA18_1Section130 : Prop) : Prop :=
  holdsCertificateIssuedUnderA18_1Section130

/-- F-2.1, s. 220.3. -/
def ForestReimbursementScaledCents220_3
    (allocatedUnreimbursedTaxCents eligibleExpensesCents : Nat) : Nat :=
  85 * min allocatedUnreimbursedTaxCents eligibleExpensesCents

/-- F-2.1, s. 220.5. -/
def ReviewAndNotify220_5
    (coveredApplication ministerExamines determinesAnyEntitlement notifiesApplicant : Prop) : Prop :=
  coveredApplication ∧ ministerExamines ∧ determinesAnyEntitlement ∧ notifiesApplicant

/-- F-2.1, s. 220.6. -/
def SharedEntitlementRecipient220_6
    (severalEntitledOnSameUnits personNamedOnTaxAccount : Prop) : Prop :=
  severalEntitledOnSameUnits ∧ personNamedOnTaxAccount

/-- F-2.1, s. 220.7. -/
def OtherInformationMayBeUsed220_7
    (determiningReimbursement otherInformationAvailable : Prop) : Prop :=
  determiningReimbursement ∧ otherInformationAvailable

/-- F-2.1, s. 220.8. -/
def ReimbursementReview220_8
    (withinThreeYearsAfterNotice qualifyingMisrepresentationOrFraud breachOfCertificateUndertakings prescribedWaiver : Prop) : Prop :=
  withinThreeYearsAfterNotice ∨ qualifyingMisrepresentationOrFraud ∨ breachOfCertificateUndertakings ∨ prescribedWaiver

/-- F-2.1, s. 220.9. -/
def UndueReimbursementReturn220_9
    (whollyOrPartlyUndue returnedUndueAmountToMinister : Prop) (daysAfterNoticeSent : Nat) : Prop :=
  whollyOrPartlyUndue ∧ returnedUndueAmountToMinister ∧ daysAfterNoticeSent ≤ 90

/-- F-2.1, s. 220.10. -/
def FiscalProceduresForNotice220_10 (noticeUnder220_5Or220_9 : Prop) : Prop :=
  noticeUnder220_5Or220_9

/-- F-2.1, s. 220.11. -/
def ReimbursementFiscalFunding220_11
    (propertyTaxReimbursementOwing drawnFromTaxationActReceipts : Prop) : Prop :=
  propertyTaxReimbursementOwing ∧ drawnFromTaxationActReceipts

/-- F-2.1, s. 220.12. -/
def LaterRefundRemittanceScaledCents220_12 (qualifyingLaterRefundCents : Nat) : Nat :=
  85 * qualifyingLaterRefundCents

/-- F-2.1, s. 220.13. -/
def RemovedUnitRepayment220_13
    (noLongerEligibleForCertificateEntry applicableUnreturnedReimbursements : Prop) (fiscalPeriods : Nat) : Prop :=
  noLongerEligibleForCertificateEntry ∧ applicableUnreturnedReimbursements ∧ fiscalPeriods ≤ 10

/-- F-2.1, s. 220.14. -/
def ForestReimbursementDeemedFiscalLaw220_14
    (provisionWithin220_2Through220_13 forTaxAdministrationAct : Prop) : Prop :=
  provisionWithin220_2Through220_13 ∧ forTaxAdministrationAct

/-- F-2.1, s. 222. -/
def LegacyElectricPropertyTax222
    (nonHydroQuebecOperator consumesOwnPowerIncludingDeemedConsumption excludedOrExemptImmovable qualifying1979TaxHistory : Prop) : Prop :=
  nonHydroQuebecOperator ∧
    consumesOwnPowerIncludingDeemedConsumption ∧ excludedOrExemptImmovable ∧ qualifying1979TaxHistory

/-- F-2.1, s. 223. -/
def OrdinaryElectricTax223
    (previousTax currentRelevantRevenues previousRelevantRevenues currentTax : Nat) : Prop :=
  0 < previousRelevantRevenues ∧
    currentTax * previousRelevantRevenues = previousTax * max currentRelevantRevenues previousRelevantRevenues

/-- F-2.1, s. 227. -/
def LegacyTaxObligationsContinue227
    (liableLegalPersonCeasesBeforePaying qualifyingI3Amalgamation : Prop) : Prop :=
  liableLegalPersonCeasesBeforePaying ∧ qualifyingI3Amalgamation

end QuebecLaw.MunicipalTaxation.Provisions321To360
