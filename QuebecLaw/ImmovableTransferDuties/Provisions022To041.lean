namespace QuebecLaw.ImmovableTransferDuties.Provisions022To041

/-- D-15.1, s. 9.2. -/
def registrationRefusalRequired
    (otherRequiredInformationMissing subparagraphDInformationMissing accompanyingPartyStatementSuppliesD : Prop) : Prop :=
  otherRequiredInformationMissing ∨ (subparagraphDInformationMissing ∧
    ¬ accompanyingPartyStatementSuppliesD)

/-- D-15.1, s. 10. -/
def registrarTransferNoticeSatisfied
    (elapsedDays : Nat) (designatedRecipient applicationCopy applicationIsSummary accompanyingCopy : Prop) : Prop :=
  elapsedDays ≤ 15 ∧
    designatedRecipient ∧ applicationCopy ∧ (applicationIsSummary → accompanyingCopy)

/-- D-15.1, s. 10.1. -/
def ordinaryDisclosureDocumentSatisfied
    (registeredOwnerIdentified qualifyingTransferDocumentIncluded mixedTransferStatusDisclosed mixedTransfer requiredMovableDetails : Prop) : Prop :=
  registeredOwnerIdentified ∧
    qualifyingTransferDocumentIncluded ∧ mixedTransferStatusDisclosed ∧ (mixedTransfer → requiredMovableDetails)

/-- D-15.1, s. 10.2. -/
def deferredDutyDisclosureDocumentSatisfied
    (triggerDateAndEvidence transferAlreadyRegistered qualifyingTransferDocumentIncluded : Prop) : Prop :=
  triggerDateAndEvidence ∧ (¬ transferAlreadyRegistered → qualifyingTransferDocumentIncluded)

/-- D-15.1, s. 11. -/
def ordinaryTransferDutyExigible (accountSent noInstalmentRegime : Prop) (elapsedDays : Nat) : Prop :=
  accountSent ∧ noInstalmentRegime ∧ 31 ≤ elapsedDays

/-- D-15.1, s. 12. -/
def transferDutyPriorClaimOnImmovable (immovableSubjectToTransfer transferIsLease : Prop) : Prop :=
  immovableSubjectToTransfer ∧ ¬ transferIsLease

/-- D-15.1, s. 12.1. -/
def subsequentAssigneeSubjectToTransferDuties
    (subsequentAssigneeOfSameImmovable payableDuties : Prop) : Prop :=
  subsequentAssigneeOfSameImmovable ∧ payableDuties

/-- D-15.1, s. 12.2. -/
def transferDutiesTreatedAsMunicipalTaxForSale
    (dutiesOnTransferredImmovable municipalSaleForUnpaidTaxes : Prop) : Prop :=
  dutiesOnTransferredImmovable ∧ municipalSaleForUnpaidTaxes

/-- D-15.1, s. 13. -/
def ordinaryPrescriptionStart (noticeFilingDate registrationDate : Option Nat) : Option Nat :=
  noticeFilingDate.orElse (fun _ => registrationDate)

/-- D-15.1, s. 13.1. -/
def sectionFourPointOneClaimPrescribed
    (coveredClaim sectionTenPointTwoNoticeFiled unpaidDueToFraud paidInInstalments : Prop) (yearsAfterFiling : Nat) : Prop :=
  coveredClaim ∧
    sectionTenPointTwoNoticeFiled ∧ ¬ unpaidDueToFraud ∧ ¬ paidInInstalments ∧ 3 ≤ yearsAfterFiling

/-- D-15.1, s. 13.2. -/
def instalmentPortionPrescribed
    (coveredInstalment unpaidDueToFraud : Prop) (yearsAfterExigibility : Nat) : Prop :=
  coveredInstalment ∧ ¬ unpaidDueToFraud ∧ 3 ≤ yearsAfterExigibility

/-- D-15.1, s. 14. -/
def accountAmendmentRequired
    (officerFindsBaseOrAmountDiscrepancy officerFindsIncorrectChapterThreeTreatment : Prop) : Prop :=
  officerFindsBaseOrAmountDiscrepancy ∨ officerFindsIncorrectChapterThreeTreatment

/-- D-15.1, s. 16. -/
def simplifiedTransferDutyContestGate
    (differenceWithinSmallClaimLimit timelyAccountOrFirstInstalmentPayment : Prop) (daysAfterPaymentDeadline : Nat) : Prop :=
  differenceWithinSmallClaimLimit ∧
    timelyAccountOrFirstInstalmentPayment ∧ daysAfterPaymentDeadline ≤ 90

/-- D-15.1, s. 17. -/
def publicBodyOrCharityDutyExemption
    (transfereePublicBody transferorRegisteredCharity transfereeRegisteredCharity : Prop) : Prop :=
  transfereePublicBody ∨ (transferorRegisteredCharity ∧ transfereeRegisteredCharity)

/-- D-15.1, s. 17.1. -/
def agriculturalExemptionRecaptureTriggered
    (exemptionInvoked expiredWithoutProof retransferredBeforeProof : Prop) : Prop :=
  exemptionInvoked ∧ (expiredWithoutProof ∨ retransferredBeforeProof)

/-- D-15.1, s. 18. -/
def securedLenderTransferExemption
    (lendingBusinessSecuredByRealProperty qualifyingDebtOrSecurityPurpose relatedWithinTaxationAct principallyAvoidanceOrEvasion : Prop) : Prop :=
  lendingBusinessSecuredByRealProperty ∧
    qualifyingDebtOrSecurityPurpose ∧ ¬ relatedWithinTaxationAct ∧ ¬ principallyAvoidanceOrEvasion

/-- D-15.1, s. 19. -/
def naturalPersonToCorporationVotingExemption
    (naturalPersonTransferor corporateTransferee : Prop) (transferorVotes totalVotes : Nat) : Prop :=
  naturalPersonTransferor ∧
    corporateTransferee ∧ 0 < totalVotes ∧ transferorVotes ≤ totalVotes ∧ 90 * totalVotes ≤ 100 * transferorVotes

/-- D-15.1, s. 19.1. -/
def specialDutyMayBeImposed
    (legalPersonUnder19 circumstancesUnder1129point29 voluntarilyPaidMunicipalityBeforeSpecialDutyDue : Prop) : Prop :=
  legalPersonUnder19 ∧
    circumstancesUnder1129point29 ∧ ¬ voluntarilyPaidMunicipalityBeforeSpecialDutyDue

end QuebecLaw.ImmovableTransferDuties.Provisions022To041
