namespace QuebecLaw.ImmovableTransferDuties.Provisions042To061

/-- D-15.1 s. 20. Low-value exemption, succession and selected former de facto spouse timing. -/
def lowValueTransferDutyExempt (basisDollars : Nat) : Prop :=
  basisDollars < 5000

/-- D-15.1 s. 20.1. Local resolution and exemption conditions, with mandatory exceptions and optional death-related exclusions supplied separately.. -/
def municipalSpecialDutyApplies
    (municipalResolution localExemptTransfer mandatoryException municipalDeathException : Prop) :
      Prop :=
  municipalResolution ∧ localExemptTransfer ∧ ¬ mandatoryException ∧ ¬ municipalDeathException

/-- D-15.1 s. 20.2. Avoids double payment and requires reimbursement in thirty days from provincial forwarding. -/
def municipalSpecialDutyReimbursementTimely
    (daysAfterAmountForwarded : Nat) (paidBeforeProvincialAssessment noticeForListedProvincialDuties
      refunded : Prop) : Prop :=
  (paidBeforeProvincialAssessment ∧ noticeForListedProvincialDuties) → refunded ∧
    daysAfterAmountForwarded ≤ 30

/-- D-15.1 s. 20.3. Offsets paid special duty and records the credit on the account.. -/
def specialDutyCreditOnExemptionLapse
    (caseUnderSection171Para2 paidSpecialDutyForLapsingTransfer creditedAgainstTransferDuty
      listedOnAccount : Prop) : Prop :=
  (caseUnderSection171Para2 ∧ paidSpecialDutyForLapsingTransfer) → creditedAgainstTransferDuty ∧
    listedOnAccount

/-- D-15.1 s. 20.4. Amount below $40,000 follows ordinary duties; fixed $200 otherwise. -/
def specialDutyAmountDollars
    (basisDollars ordinaryDutyDollars : Nat) : Nat := if basisDollars < 40000 then
      ordinaryDutyDollars else 200

/-- D-15.1 s. 20.5. Only exempt transferee pays on their portion of basis.. -/
def partialExemptionSpecialDutyBasisComplies
    (mixedExemptAndNonExemptTransferees onlyExemptTransfereePays usesExemptPartBasis : Prop) : Prop
      :=
  mixedExemptAndNonExemptTransferees → onlyExemptTransfereePays ∧ usesExemptPartBasis

/-- D-15.1 s. 20.6. Adaptation with Chapter III and inconsistency exclusions. -/
def transferDutyRuleExtendsToSpecialDuties
    (relatesToTransferDuties chapterIII inconsistentWith201Through205 : Prop) : Prop :=
  relatesToTransferDuties ∧ ¬ chapterIII ∧ ¬ inconsistentWith201Through205

/-- D-15.1 s. 20.7. Proportion measured only across interested municipalities. -/
def municipalSpecialDutyShareMatchesBasis
    (share totalDuties municipalBasis aggregateInterestedBasis : Nat) : Prop :=
  0 < aggregateInterestedBasis ∧ share * aggregateInterestedBasis = totalDuties * municipalBasis

/-- D-15.1 s. 20.8. Section 9 document need not state the amount.. -/
def specialDutyAmountMayBeOmitted (section9Document : Prop) : Prop :=
  section9Document

/-- D-15.1 s. 20.9. Disapplication for Civil Code article 916 property.. -/
def sections12And122DisappliedForUnappropriableProperty
    (article916PropertyCannotBeAppropriated : Prop) : Prop :=
  article916PropertyCannotBeAppropriated

/-- D-15.1 s. 20.10. Excludes rules made under section 24 paragraph a from special duty accounts.. -/
def section24aRegulationDoesNotApply (specialDutyAccount : Prop) : Prop :=
  specialDutyAccount

/-- D-15.1 s. 22. Confidentiality, qualified access and written designation. -/
def transferDutyInformationDisclosureAllowed
    (lawfullyPublic recipientLegallyEntitled writtenRequestDesignatesRecipient : Prop) : Prop :=
  lawfullyPublic ∨ recipientLegallyEntitled ∨ writtenRequestDesignatesRecipient

/-- D-15.1 s. 23. Offence branches and separately modeled fine and penalty limits. -/
def transferDutyOffenceGround
    (falseOrDeceptiveSection91StatementParticipation wilfulEvasionOrAttempt : Prop) : Prop :=
  falseOrDeceptiveSection91StatementParticipation ∨ wilfulEvasionOrAttempt

/-- D-15.1 s. 24. Enumerated regulation subjects. -/
def transferDutyRegulationSubjectAllowed
    (documentParticulars mannerOfMention publicInterestDesignation
      disclosureOfConsiderationOrMarketValue : Prop) : Prop :=
  documentParticulars ∨ mannerOfMention ∨ publicInterestDesignation ∨ disclosureOfConsiderationOrMarketValue

/-- D-15.1 s. 27. Limited municipal tax deeming for listed cross-references.. -/
def transferDutiesDeemedMunicipalTaxFor
    (underC271Article67801 underF21Section196 underF21Section2501 : Prop) : Prop :=
  underC271Article67801 ∨ underF21Section196 ∨ underF21Section2501

/-- D-15.1 s. 28. Responsible ministry role as titled in source.. -/
def transferDutiesAdministrationAssigned (ministerOfMunicipalAffairs : Prop) : Prop :=
  ministerOfMunicipalAffairs

/-- D-15.1 s. 20(e.3). Transfers by succession to natural persons are exempt. -/
def naturalPersonSuccessionTransferExempt (transferBySuccession naturalPersonTransferee : Prop) :
    Prop :=
  transferBySuccession ∧ naturalPersonTransferee

/-- D-15.1 s. 20(d.1)(i). The direct separation-based timing route. -/
def formerDeFactoTransferSeparationRoute
    (coveredRelationship qualifiesAsFormerDeFactoSpouses
      within12MonthsFromBreakingUnion : Prop) : Prop :=
  coveredRelationship ∧ qualifiesAsFormerDeFactoSpouses ∧ within12MonthsFromBreakingUnion

/-- D-15.1 s. 20.2. The municipal special duties do not cumulate with the listed duties. -/
def municipalSpecialDutyNeedNotBePaidInAddition (listedProvincialSpecialDutyApplies : Prop) :
    Prop :=
  listedProvincialSpecialDutyApplies

/-- D-15.1 s. 20.7. Interested municipalities must meet both territorial and timing criteria. -/
def specialDutyMunicipalityInterested
    (immovableInTerritory section201ResolutionInForceAtRegistration : Prop) : Prop :=
  immovableInTerritory ∧ section201ResolutionInForceAtRegistration

/-- D-15.1 s. 22. Maximum fine for unauthorized disclosure or access. -/
def transferDutyConfidentialityFineWithinCeiling (dollars : Nat) : Prop :=
  dollars ≤ 1000

/-- D-15.1 s. 23. The fine is in addition to a penalty of 25% of the relevant duties. -/
def transferDutyOffenceFinancialConsequences
    (fineDollars penaltyDollars relevantDutyDollars : Nat) : Prop :=
  fineDollars ≤ 2000 ∧ 4 * penaltyDollars = relevantDutyDollars

end QuebecLaw.ImmovableTransferDuties.Provisions042To061
