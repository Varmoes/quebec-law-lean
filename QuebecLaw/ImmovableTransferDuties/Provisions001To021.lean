namespace QuebecLaw.ImmovableTransferDuties.Provisions001To021


/-- Section 1. Four operative branches of consideration. Paragraphs e and f are repealed. -/
def considerationComponentCovered
    (furnishedProperty moneyPayment encumbrance qualifyingExtinguishedDebt : Prop) : Prop :=
  furnishedProperty ∨ moneyPayment ∨ encumbrance ∨ qualifyingExtinguishedDebt

/-- Section 1.0.1. Includes qualifying attached movables outside section 5(a) and section 9. -/
def aggregateImmovableGate
    (corporealAndMovables permanentlyAttached retainIndividuality withoutIncorporation qualifyingUse excludedProvision : Prop) : Prop :=
  corporealAndMovables ∧ permanentlyAttached ∧ retainIndividuality ∧ withoutIncorporation ∧ qualifyingUse ∧ ¬ excludedProvision

/-- Section 1.1. Market value equals separately entered assessment or unit value times roll factor. -/
def rollMarketValueRelation
    (eligibleRollEntry : Prop) (entry numerator denominator marketValue : Nat) : Prop :=
  eligibleRollEntry ∧ 0 < denominator ∧ marketValue * denominator = entry * numerator

/-- Section 2. Greatest-of tax base; separate explicit 2026 threshold, ordinary marginal rate and enhanced rate definitions. -/
def ordinaryTaxBase
    (furnished stipulated marketValue result : Nat) : Prop :=
  result = max furnished (max stipulated marketValue)

/-- Section 2.1. Exact CPI-ratio annual indexation, no increase carry-forward, and nearest-hundred rounding with 50 rounded upward. -/
def indexedThreshold
    (previous thirdPriorCpi secondPriorCpi amount : Nat) : Prop :=
  0 < thirdPriorCpi ∧ amount = (if secondPriorCpi ≤ thirdPriorCpi then previous else ((previous * secondPriorCpi + 50 * thirdPriorCpi) / (100 * thirdPriorCpi)) * 100)

/-- Section 3. Duty to notify the Land Registrar of the section 10 designation. -/
def registrarNoticeContents
    (sentByAuthorizedClerk sentToRegistrar namesDesignatedPersonOrService : Prop) : Prop :=
  sentByAuthorizedClerk ∧ sentToRegistrar ∧ namesDesignatedPersonOrService

/-- Section 4. Transferee owes duties subject to exemption. Separate joint liability and mixed-share base relation. -/
def transfereeLiability
    (transferee exemptionApplies : Prop) : Prop :=
  transferee ∧ ¬ exemptionApplies

/-- Section 4.1. Three clawback grounds with once-only rule and statutory exceptions. -/
def postTransferClawbackGate
    (withinApplicablePeriod under19a votingBelow90 under19a1 profitOrLossShareBelow90 under19d ceasedCloselyRelated priorClawback statutoryException : Prop) : Prop :=
  withinApplicablePeriod ∧ ¬ priorClawback ∧ ¬ statutoryException ∧ ((under19a ∧ votingBelow90) ∨ (under19a1 ∧ profitOrLossShareBelow90) ∨ (under19d ∧ ceasedCloselyRelated))

/-- Section 4.2. Below 90% test for cessation under the second paragraph of section 4.1. -/
def relatedStatusLost
    (closelyRelatedAtTransfer : Prop) (votingRightsBasisPoints : Nat) : Prop :=
  closelyRelatedAtTransfer ∧ votingRightsBasisPoints < 9000

/-- Section 4.2.1. Exception branches to section 4.1 first paragraph voting route. -/
def votingClawbackException
    (qualifyingAmalgamation retainsVotingThresholdThroughout transfereeDissolution : Prop) : Prop :=
  (qualifyingAmalgamation ∧ retainsVotingThresholdThroughout) ∨ transfereeDissolution

/-- Section 4.2.1.1. Exception branches to section 4.1 first paragraph partnership route. -/
def partnershipClawbackException
    (transfereeDissolution fortuitousPartnerLoss : Prop) : Prop :=
  transfereeDissolution ∨ fortuitousPartnerLoss

/-- Section 4.2.2. Four exception paths to the related-person clawback. -/
def relatedClawbackException
    (mutualAmalgamation transferorOtherAmalgamation transferorSuccessorContinuouslyRelated transfereeOtherAmalgamation transfereeSuccessorContinuouslyRelated eitherDissolved : Prop) : Prop :=
  mutualAmalgamation ∨ (transferorOtherAmalgamation ∧ transferorSuccessorContinuouslyRelated) ∨ (transfereeOtherAmalgamation ∧ transfereeSuccessorContinuouslyRelated) ∨ eitherDissolved

/-- Section 4.3. Covered third-party rights are deemed exercised subject to inability to exercise due to specified contingencies. -/
def deemedRightsExercised
    (thirdParty qualifyingRight presentlyBarredByDeathBankruptcyOrDisabilityContingency : Prop) : Prop :=
  thirdParty ∧ qualifyingRight ∧ ¬ presentlyBarredByDeathBankruptcyOrDisabilityContingency

/-- Section 5. Three grounds of transferor joint and several liability. -/
def transferorJointAndSeveralGate
    (immovableConsiderationUnderreported attachedMovablesConsiderationUnderreported section23Offence : Prop) : Prop :=
  immovableConsiderationUnderreported ∨ attachedMovablesConsiderationUnderreported ∨ section23Offence

/-- Section 6. Ordinary transfer registration or timely municipal disclosure. -/
def ordinaryTransferDisclosureCompliant
    (deedRegisteredWithin90 qualifyingMunicipalDisclosureWithin90 : Prop) : Prop :=
  deedRegisteredWithin90 ∨ qualifyingMunicipalDisclosureWithin90

/-- Section 6.1. Clawback disclosure within ninety days to proper municipality. -/
def clawbackDisclosureGate
    (filedWithProperMunicipality hasSection10_2Information : Prop) (elapsedDays : Nat) : Prop :=
  filedWithProperMunicipality ∧ hasSection10_2Information ∧ elapsedDays ≤ 90

/-- Section 6.2. Registration does not trigger a second transfer duty for specified disclosures or special duties. -/
def registrationSecondDutyDisapplied
    (section10_1Disclosure section10_2Disclosure taxationActSpecialDuties : Prop) : Prop :=
  section10_1Disclosure ∨ section10_2Disclosure ∨ taxationActSpecialDuties

/-- Section 7. Common portion of a single duty apportioned by territorial base. -/
def municipalShareRelation
    (share commonDuty territorialBase totalBase : Nat) : Prop :=
  0 < totalBase ∧ share * totalBase = commonDuty * territorialBase

/-- Section 8. Expropriation replacement reduction eligibility gate. -/
def replacementReductionGate
    (expropriationProcedure similarUse withinApplicableTime speculative : Prop) : Prop :=
  expropriationProcedure ∧ similarUse ∧ withinApplicableTime ∧ ¬ speculative

/-- Section 8.1. Redemption payment is the statutory basis. -/
def redemptionDutyBase
    (redemptionOfImmovableSoldForTaxes : Prop) (paid base : Nat) : Prop :=
  redemptionOfImmovableSoldForTaxes ∧ base = paid

/-- Section 9. Two conditional content requirements for municipality name and attached movable information. -/
def registrationApplicationExtraContents
    (immovableNotImmatriculated municipalityName mixedTransfer attachedMovableDetails : Prop) : Prop :=
  (immovableNotImmatriculated → municipalityName) ∧ (mixedTransfer → attachedMovableDetails)

/-- Section 2. Archive thresholds for municipal fiscal year 2026, in dollars. -/
def fiscal2026Thresholds : Nat × Nat := (62900, 315000)

/-- Section 2. Ordinary marginal rates in basis points. Input and output retain
    exact scale: the result is duty multiplied by 10,000 in the input monetary unit. -/
def scaledOrdinaryDuty (base firstThreshold secondThreshold : Nat) : Nat :=
  min base firstThreshold * 50 +
    (min base secondThreshold - firstThreshold) * 100 +
    (base - secondThreshold) * 150

/-- Section 2. The enhanced-rate limb applies to the portion of the basis above $500,000.
    The 300-basis-point ceiling is waived by this provision for Montréal. -/
def enhancedRateGate (validBylaw isMontreal : Prop) (basisAtRate rateBps : Nat) : Prop :=
  validBylaw ∧ 500000 < basisAtRate ∧ 150 < rateBps ∧ (isMontreal ∨ rateBps ≤ 300)

/-- Section 4. The non-exempt transferee's share of the whole basis. -/
def mixedTransferBasisRelation (base shareNumerator shareDenominator allocated : Nat) : Prop :=
  0 < shareDenominator ∧ allocated * shareDenominator = base * shareNumerator

/-- Section 4. Multiple transferees fall within the solidary liability rule,
    subject to the separate treatment where one is exempt. -/
def solidaryTransfereesGate (count : Nat) (mixedExemptAndNonExempt : Prop) : Prop :=
  2 ≤ count ∧ ¬ mixedExemptAndNonExempt

end QuebecLaw.ImmovableTransferDuties.Provisions001To021
