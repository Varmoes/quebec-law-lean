namespace QuebecLaw.DepositProtection.GuaranteeAndConfidentiality

/-- A cap of none represents full coverage under a verified temporary determination. -/
def withinCap (applicableCap : Option Nat) (combinedPrincipalAndInterestCents : Nat) : Prop :=
  match applicableCap with
  | none => True
  | some cap => combinedPrincipalAndInterestCents ≤ cap

/-- Section 32.11. Evidence privilege and bar on compulsory testimony or production for qualifying supervisory information. -/
def supervisoryInformationPrivileged
    (ministerPrescribedInformation heldByAuthorizedInstitution relatedToAuthoritySupervision civilOrAdministrativeProceeding : Prop) : Prop :=
  ministerPrescribedInformation ∧ heldByAuthorizedInstitution ∧ relatedToAuthoritySupervision ∧ civilOrAdministrativeProceeding

/-- Section 32.12. Three evidentiary exceptions with distinct qualifying proceeding and initiator classes. -/
def confidentialInformationEvidencePermitted
    (attorneyGeneralMinisterOrAuthority usesByConcernedInstitution underMinisterRegulation coveredProceedingForInstitution qualifiedCompellablePerson coveredProceedingForCompellablePerson qualifiedInitiator : Prop) : Prop :=
  attorneyGeneralMinisterOrAuthority ∨ (usesByConcernedInstitution ∧ underMinisterRegulation ∧ coveredProceedingForInstitution ∧ qualifiedInitiator) ∨ (qualifiedCompellablePerson ∧ coveredProceedingForCompellablePerson ∧ qualifiedInitiator)

/-- Section 32.13. Non-waiver of supervisory confidentiality after irregular disclosure and other evidentiary protections after communication to Authority. -/
def communicationDoesNotWaiveProtection
    (supervisoryInformationDisclosedOutsidePermittedCases privilegedInformationCommunicatedToAuthority : Prop) : Prop :=
  supervisoryInformationDisclosedOutsidePermittedCases ∨ privilegedInformationCommunicatedToAuthority

/-- Section 32.14. Exception for statutory publicity or qualifying document sent under another Act. -/
def supervisoryConfidentialityChapterExcluded
    (legallyRequiredPublicInformation heldByAuthorizedInstitution includedInDocumentSentUnderAnotherAct : Prop) : Prop :=
  legallyRequiredPublicInformation ∨ (heldByAuthorizedInstitution ∧ includedInDocumentSentUnderAnotherAct)

/-- Section 33.1. Guarantee of principal and interest at maturity, ordinarily up to $100,000, with temporary raised cap or full guarantee and cross-section substitution. -/
def ordinaryGuaranteeRequired
    (depositWithAuthorizedInstitutionOrBank madeInQuebec payableOnlyOutsideQuebec : Prop) : Prop :=
  depositWithAuthorizedInstitutionOrBank ∧ madeInQuebec ∧ ¬ payableOnlyOutsideQuebec

/-- Section 34. Optional guarantee under policy for eligible outside-Québec deposits, subject to premium, terms and authorization status. -/
def externalPolicyGuaranteeAvailable
    (depositMadeOutsideQuebec authorizedInstitutionConstitutedByQuebecLaw qualifyingBankAuthorizedByGovernorGeneralInCouncil premiumAndPolicyConditions : Prop) : Prop :=
  depositMadeOutsideQuebec ∧ (authorizedInstitutionConstitutedByQuebecLaw ∨ qualifyingBankAuthorizedByGovernorGeneralInCouncil) ∧ premiumAndPolicyConditions

/-- Section 34.1. Enforcement upon covered due nonpayment in listed cases, with exhaustion of member cooperative security fund. -/
def depositGuaranteeEnforceable
    (coveredPaymentDueAndUnpayable courtOrderCausesDefault liquidationWindingUpOrDissolutionCausesDefault cooperativeSecurityFundMember fundExhausted : Prop) : Prop :=
  coveredPaymentDueAndUnpayable ∧ (courtOrderCausesDefault ∨ liquidationWindingUpOrDissolutionCausesDefault) ∧ (cooperativeSecurityFundMember → fundExhausted)

/-- Section 34.3. Reasonable-time payment, optionally by available deposit at qualifying institution. Foreign exchange source priority below. -/
def paymentTimingCompliant
    (guaranteeBeingExecuted paymentWithinReasonableTime : Prop) : Prop :=
  guaranteeBeingExecuted → paymentWithinReasonableTime

/-- Section 34.4. Discretionary post-liquidation interest over statutory period, with full payout capped subject to §33.1 substitution. -/
def postLiquidationInterestAvailable
    (ministerAuthorized liquidationOrWindingUp rateAsPrescribed withinLiquidationToFinalPaymentPeriod : Prop) : Prop :=
  ministerAuthorized ∧ liquidationOrWindingUp ∧ rateAsPrescribed ∧ withinLiquidationToFinalPaymentPeriod

/-- Section 35. Authority subrogated by law up to amount it pays, plus claim interest from payment, no art. 1658 depositor preference on partial payment. -/
def subrogationAmountCents
    (amountPaidForDepositCents : Nat) : Nat :=
  amountPaidForDepositCents

/-- Section 35.1. Equal rank for amount repaid and accrued §34.4 interest. -/
def authorityAndDepositorRankEqually
    (authorityRepaidPartOfGuaranteedDeposit : Prop) : Prop :=
  authorityRepaidPartOfGuaranteedDeposit

/-- Section 36. Deeming at authorization or policy issue and transitional pre-July 1970 deposits. -/
def existingDepositDeemedAuthorized
    (owingAtAuthorizationOrPolicyIssue madeAfterQualifyingPermitOrPolicyIssueBeforeCutoff : Prop) : Prop :=
  owingAtAuthorizationOrPolicyIssue ∨ madeAfterQualifyingPermitOrPolicyIssueBeforeCutoff

/-- Section 37. Continuity for existing deposits at authorization suspension/cancellation or policy suspension/rescission/expiry. -/
def guaranteeContinues
    (depositOwingAtQualifyingAuthorizationOrPolicyEvent previouslyCovered : Prop) : Prop :=
  depositOwingAtQualifyingAuthorizationOrPolicyEvent ∧ previouslyCovered

/-- Section 38. Default aggregation of same depositor deposits at same institution with regulatory exceptions. -/
def depositsDeemedSingle
    (sameDepositor sameInstitutionOrBank distinctTreatmentPrescribed : Prop) : Prop :=
  sameDepositor ∧ sameInstitutionOrBank ∧ ¬ distinctTreatmentPrescribed

/-- Section 38.1. Separates holdings across predecessor institutions and from new deposits, with limit for new deposits. -/
def preAmalgamationDepositSeparatelyTreated
    (qualifyingAmalgamation depositorHeldDepositsAtMultiplePredecessors depositOwedBeforeAmalgamation : Prop) : Prop :=
  qualifyingAmalgamation ∧ depositorHeldDepositsAtMultiplePredecessors ∧ depositOwedBeforeAmalgamation

/-- Section 38.2. Treat eligible asset and liability transfers as amalgamation, and post-acquisition deposits as made to resulting institution. -/
def assetLiabilityAcquisitionUsesAmalgamationRules
    (acquirerAuthorizedInstitutionOrBank transferorAuthorizedInstitutionOrBank assetsAcquiredAndLiabilitiesTakenOver : Prop) : Prop :=
  acquirerAuthorizedInstitutionOrBank ∧ transferorAuthorizedInstitutionOrBank ∧ assetsAcquiredAndLiabilitiesTakenOver

/-- Section 39. Single combined cap on aggregated deposits covered partly by §33.1 and partly under §34 policy. -/
def mixedGuaranteeWithinCap
    (applicableCap : Option Nat) (statutoryPolicyPart externalPolicyPart : Nat) : Prop :=
  withinCap applicableCap (statutoryPolicyPart + externalPolicyPart)

/-- Section 33.1. Ordinary monetary cap and guard on temporary greater/full coverage. -/
def standardCapCents : Nat := 10000000

def temporaryGuaranteeDeterminationValid (ministerDetermined : Prop)
    (months : Nat) (chosenCap : Option Nat) : Prop :=
  ministerDetermined ∧ months ≤ 24 ∧
    match chosenCap with
    | none => True
    | some cap => standardCapCents < cap

/-- Section 34.3. Pick the preferred rate publication, with the institution as fallback. -/
def exchangeRateSourceValue (bankOfCanadaOnEventDate bankOfCanadaMostRecentBeforeEvent
    authorizedInstitutionRate : Option Nat) : Option Nat :=
  bankOfCanadaOnEventDate.or (bankOfCanadaMostRecentBeforeEvent.or authorizedInstitutionRate)

/-- Section 36. Tests the historical cutoff independently of issue chronology. -/
def historicalDepositDateEligible (depositDate : Nat) : Prop := depositDate < 19700701

/-- Section 38.1. For a new deposit, apply any remaining cap after other deposits. -/
def newDepositCoveredPortionCents (applicableCap : Option Nat)
    (otherDepositsCents newDepositCents : Nat) : Nat :=
  match applicableCap with
  | none => newDepositCents
  | some cap => min newDepositCents (cap - otherDepositsCents)

end QuebecLaw.DepositProtection.GuaranteeAndConfidentiality
