namespace QuebecLaw.AutomobileInsurance.ClaimsAndInsurerObligations

/-- Section 141.1. Definition of victim for the title. -/
def propertyDamageVictim
    (personSustainsPropertyDamageInAccident : Prop) : Prop :=
  personSustainsPropertyDamageInAccident

/-- Section 142. Application for Société satisfaction of Quebec judgment. -/
def judgmentSatisfactionApplication
    (coveredPropertyOrBodilyInjuryVictim finalQuebecJudgmentInVictimsFavour automobileAccidentInQuebec : Prop)
    (withinOneYear : Prop) : Prop :=
  coveredPropertyOrBodilyInjuryVictim ∧ finalQuebecJudgmentInVictimsFavour ∧ automobileAccidentInQuebec ∧ withinOneYear

/-- Section 143. Per-accident principal cap for bodily injury or property damage. -/
def statutoryAccidentPrincipalCap
    (principalCents : Nat)
    (bodilyInjury : Bool) : Prop :=
  principalCents ≤ (if bodilyInjury then 5000000 else 1000000)

/-- Section 144. Required sworn application particulars. -/
def ordinarySwornDeclaration
    (sworn statesSatisfactionOrPartialPaymentValue demonstratesNoInsurerBenefits : Prop)
    (disclosesOtherPossibleSameAccidentClaims : Prop) : Prop :=
  sworn ∧ statesSatisfactionOrPartialPaymentValue ∧ demonstratesNoInsurerBenefits ∧ disclosesOtherPossibleSameAccidentClaims

/-- Section 145. Seven-day payment deadline and competing-claim exception. -/
def ordinaryPaymentDeadline
    (daysAfterReceipt : Nat)
    (requestAndAuthenticJudgmentReceived competingClaimsJustifyDeferral : Prop) : Prop :=
  requestAndAuthenticJudgmentReceived ∧ ¬ competingClaimsJustifyDeferral → daysAfterReceipt ≤ 7

/-- Section 146. Payment transfers rights and certificate enables enforcement in Société’s name. -/
def ordinaryTransferAndExecution
    (societePaid certificateFiledWithRenderingCourtClerk : Prop) : Prop :=
  societePaid ∧ certificateFiledWithRenderingCourtClerk

/-- Section 147. Advance notice for default and other specified judgments. -/
def defaultJudgmentApplicationGate
    (daysPriorNoticeToSociete : Nat)
    (coveredUncontestedOrAbsentDefendantJudgment : Prop) : Prop :=
  coveredUncontestedOrAbsentDefendantJudgment → 30 ≤ daysPriorNoticeToSociete

/-- Section 148. Gate on unknown-driver or owner claims. -/
def unknownDriverClaimGate
    (cannotIdentifyDriverOrOwner detailedNoticeWithinSixtyDays sufficientReasonsPreventedNotice : Prop)
    (noRepairsBeforeSocieteAssessment policeReportWithinFortyEightHours seriousLegitimateReasonCouldNotActSooner : Prop) : Prop :=
  cannotIdentifyDriverOrOwner ∧ (detailedNoticeWithinSixtyDays ∨ sufficientReasonsPreventedNotice) ∧ noRepairsBeforeSocieteAssessment ∧ (policeReportWithinFortyEightHours ∨ seriousLegitimateReasonCouldNotActSooner)

/-- Section 149. Categories excluded from claims to Société. -/
def societeClaimExclusion
    (excludedInstitutionOrEntity excludedClosedCourseDamage claimsForItemsInDebtorsCar : Prop)
    (notReciprocalDomicile insuredForDamage ownerPropertyAndDisqualifyingStatus : Prop) : Prop :=
  excludedInstitutionOrEntity ∨ excludedClosedCourseDamage ∨ claimsForItemsInDebtorsCar ∨ notReciprocalDomicile ∨ insuredForDamage ∨ ownerPropertyAndDisqualifyingStatus

/-- Section 149.1. Historical coverage for unpaid claims in the statutory window. -/
def historicalAccidentClaims
    (unsatisfiedClaim accidentWithinStatutory1961To1978Period : Prop) : Prop :=
  unsatisfiedClaim ∧ accidentWithinStatutory1961To1978Period

/-- Section 149.2. Historical owner liability subject to statutory defences. -/
def historicalOwnerLiability
    (automobileOrItsUseCausedDamage excludedIndependentDeviceCase ownerProvedListedDefence : Prop) : Prop :=
  automobileOrItsUseCausedDamage ∧ ¬ excludedIndependentDeviceCase ∧ ¬ ownerProvedListedDefence

/-- Section 149.3. Historic judgment eligibility and different monetary thresholds. -/
def historicalJudgmentApplication
    (judgmentCents : Nat)
    (finalQuebecJudgment qualifyingQuebecAccidentAfterCutoff withinOneYear : Prop)
    (injuryOrDeathDamages damageToPropertyOfAnother : Prop) : Prop :=
  finalQuebecJudgment ∧ qualifyingQuebecAccidentAfterCutoff ∧ withinOneYear ∧ ((injuryOrDeathDamages ∧ 10000 ≤ judgmentCents) ∨ (damageToPropertyOfAnother ∧ 20000 < judgmentCents))

/-- Section 149.4. Historical sworn declaration contents. -/
def historicalSwornDeclaration
    (sworn statesSatisfactionOrPartialPaymentValue demonstratesNoInsurerBenefits : Prop)
    (disclosesOtherPossibleSameAccidentClaims : Prop) : Prop :=
  sworn ∧ statesSatisfactionOrPartialPaymentValue ∧ demonstratesNoInsurerBenefits ∧ disclosesOtherPossibleSameAccidentClaims

/-- Section 149.5. Historical principal ceiling before interest and costs. -/
def historicalPrincipalCeiling
    (principalCents : Nat) : Prop :=
  principalCents ≤ 3500000

/-- Section 149.6. Application transfers rights and certificate enables enforcement in Société’s name. -/
def historicalTransferAndExecution
    (applicationMadeToSociete certificateFiledWithRenderingCourtClerk : Prop) : Prop :=
  applicationMadeToSociete ∧ certificateFiledWithRenderingCourtClerk

end QuebecLaw.AutomobileInsurance.ClaimsAndInsurerObligations
