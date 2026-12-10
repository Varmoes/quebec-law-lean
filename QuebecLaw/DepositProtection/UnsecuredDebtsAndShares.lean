/-! Partial original-text model of the regulation approved by A-26-2019-03. -/
namespace QuebecLaw.DepositProtection.UnsecuredDebtsAndShares

/-- Sections 8 and 9. Dates are valid civil dates encoded as YYYYMMDD. -/
def originalRegulationCommenced (date : Nat) : Prop := 20190331 ≤ date

def transitionalReadingApplies (date : Nat) : Prop := 20190331 ≤ date ∧ date ≤ 20190612

def issuerClassSatisfied (date : Nat) (registeredInstitution depositInstitution : Prop) :
    Prop :=
  (transitionalReadingApplies date ∧ registeredInstitution) ∨
    (20190613 ≤ date ∧ depositInstitution)

structure NonSubordinatedMaturity where
  perpetual : Prop
  statedTermDays : Nat
  maturityFromIssueWithIssuerOptionDays : Option Nat
  extensionFromOtherwiseApplicableMaturityWithHolderOptionDays : Option Nat

def NonSubordinatedMaturity.qualifies (terms : NonSubordinatedMaturity) : Prop :=
  terms.perpetual ∨ 400 < terms.statedTermDays ∨
    400 < terms.maturityFromIssueWithIssuerOptionDays.getD 0 ∨
    400 < terms.extensionFromOtherwiseApplicableMaturityWithHolderOptionDays.getD 0

/-- Section 2(3). -/
def isNonViabilityContingentCapitalSecurity (subordinated expressDesignation
    convertsToIssuerSharesOnAmfPublicViabilityAnnouncement : Prop) : Prop :=
  subordinated ∧ expressDesignation ∧ convertsToIssuerSharesOnAmfPublicViabilityAnnouncement

inductive DebtClass where
  | nonSubordinated (maturity : NonSubordinatedMaturity) (recognizedTradingIdentifier : Prop)
  | subordinated (nonViabilityContingentCapitalSecurity : Prop)

def DebtClass.qualifiesAtIssue : DebtClass → Prop
  | .nonSubordinated maturity identifier => maturity.qualifies ∧ identifier
  | .subordinated contingentCapital => ¬ contingentCapital

/-- Section 3. A derived debt follows the listed exclusion as applicable. -/
def prescribedDebtExcluded (coveredBond definedFinancialContract structuredNote
    convertiblePrivilegeOptionOrRight : Prop) : Prop :=
  coveredBond ∨ definedFinancialContract ∨ structuredNote ∨ convertiblePrivilegeOptionOrRight

/-- Sections 1 and 3. -/
def isPrescribedDebt (issueDate : Nat)
    (registeredInstitution depositInstitution issuerBelongsToCooperativeGroup
      negotiableTransferableAndUnsecured excludedUnderSection3 : Prop)
    (debt : DebtClass) : Prop :=
  originalRegulationCommenced issueDate ∧
    issuerClassSatisfied issueDate registeredInstitution depositInstitution ∧
    issuerBelongsToCooperativeGroup ∧ negotiableTransferableAndUnsecured ∧
    debt.qualifiesAtIssue ∧ ¬ excludedUnderSection3

/-- Section 2(1). Classifies the relevant portion, not the full debt balance. -/
def treatedAsUnsecured (otherwiseUnsecured unsecuredPortionOfPartlySecuredDebt : Prop) :
    Prop :=
  otherwiseUnsecured ∨ unsecuredPortionOfPartlySecuredDebt

/-- Section 2(2). The specified maturity or nonpayment facts do not themselves
remove an instrument from its original prescribed debt class. -/
def classPreservedAtResolution (wasInPrescribedClass
    dueButUnpaidAtImplementationOrderOrDueLater : Prop) : Prop :=
  wasInPrescribedClass ∧ dueButUnpaidAtImplementationOrderOrDueLater

def interestFormsPartOfPrescribedDebt
    (interestOnPrescribedDebt _couponDetached : Prop) : Prop :=
  interestOnPrescribedDebt

inductive GazetteEdition where
  | fr | en

/-- Section 4(1) introductory wording, outside the exceptions. -/
def GazetteEdition.referenceCriteria (edition : GazetteEdition)
    (dependentInWholeOrPart dependentInWholeOrPrincipally : Prop) : Prop :=
  match edition with
  | .fr => dependentInWholeOrPart
  | .en => dependentInWholeOrPrincipally

def simpleCashDebtException (cashPayable fixedOrFloatingRateOrFixedSpread
    noOtherMaturityOrReturnTermsExceptRedemptionOrExtension : Prop) : Prop :=
  cashPayable ∧ fixedOrFloatingRateOrFixedSpread ∧
    noOtherMaturityOrReturnTermsExceptRedemptionOrExtension

def isStructuredNote (edition : GazetteEdition)
    (dependentInWholeOrPart dependentInWholeOrPrincipally embeddedDerivativeOrSimilar
      groupSecurityPerformanceException simpleCashException : Prop) : Prop :=
  (edition.referenceCriteria dependentInWholeOrPart dependentInWholeOrPrincipally ∨
    embeddedDerivativeOrSimilar) ∧ ¬ (groupSecurityPerformanceException ∨ simpleCashException)

/-- Section 5. Express terms acknowledge statutory powers and effects, attornment,
and application of both despite conflicting terms, laws or agreements. -/
def prescribedDebtTermsCompliant (coveredIssue statutoryBindingAndEffectsStated
    quebecAndApplicableCanadianJurisdictionStated overridingEffectStated : Prop) : Prop :=
  coveredIssue →
    statutoryBindingAndEffectsStated ∧ quebecAndApplicableCanadianJurisdictionStated ∧
      overridingEffectStated

inductive OfferingInstrument where
  | qualifyingShare | otherShare | prescribedDebt | other

def OfferingInstrument.needsSection6Disclosure : OfferingInstrument → Prop
  | .otherShare | .prescribedDebt => True
  | _ => False

def applicableResolutionPowerParagraph : OfferingInstrument → Option Nat
  | .otherShare => some 1
  | .prescribedDebt => some 2
  | _ => none

/-- Section 6 as read with section 8. The statement input means reproduction
in full or incorporation by reference of the applicable original statement. -/
def offeringDisclosureCompliant (date : Nat) (instrument : OfferingInstrument)
    (coveredIssuerAndDocument expressApplicablePowersAndDescription
      originalStatementIncluded transitionalStatementIncluded : Prop) : Prop :=
  coveredIssuerAndDocument ∧ instrument.needsSection6Disclosure →
    expressApplicablePowersAndDescription ∧
    (transitionalReadingApplies date → transitionalStatementIncluded) ∧
    (¬ transitionalReadingApplies date → originalStatementIncluded)

/-- Section 7 covers names as well as other methods of promotion. -/
def depositLanguagePromotionProhibited (coveredInstitution prescribedDebt
    usesDepositOrVariantInNameAdvertisingOrPromotion : Prop) : Prop :=
  coveredInstitution ∧ prescribedDebt ∧ usesDepositOrVariantInNameAdvertisingOrPromotion

inductive ActTitle where
  | depositInsuranceAct | depositInstitutionsAndDepositProtectionAct

/-- Section 8. The transitional title and statement apply through June 12. -/
def actTitleUnderOriginalText (date : Nat) : ActTitle :=
  if date < 20190613 then .depositInsuranceAct else .depositInstitutionsAndDepositProtectionAct

end QuebecLaw.DepositProtection.UnsecuredDebtsAndShares
