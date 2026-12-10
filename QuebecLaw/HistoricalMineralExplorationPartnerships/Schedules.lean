namespace QuebecLaw.HistoricalMineralExplorationPartnerships.Schedules

/-- Form 1. Declaration particulars in conjunction with the Act's separate formation formalities. -/
def declarationFormParticulars (capital shares parDollars : Nat)
    (verifiedHistoricalVersionApplies partnershipName declaredQuebecHeadOffice
      shareholderSubscriptionAndPaymentEntries executedWithQualifiedWitness : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ partnershipName ∧ declaredQuebecHeadOffice ∧
    shareholderSubscriptionAndPaymentEntries ∧ executedWithQualifiedWitness ∧
    capital = 10000 ∧ shares = 1000 ∧ parDollars = 10

/-- Form 2. Written and witnessed undertaking to take and pay the stated shares. -/
def subscriptionFormParticulars (verifiedHistoricalVersionApplies identifiesPartnership
    specifiesSharesAndAmount undertakesMembership signedInPresenceOfQualifiedOfficer : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ identifiesPartnership ∧ specifiesSharesAndAmount ∧
    undertakesMembership ∧ signedInPresenceOfQualifiedOfficer

/-- Form 3. Receipt particulars in addition to the mandatory signatures in section 7. -/
def shareholderReceiptFormParticulars (verifiedHistoricalVersionApplies receiptNumberAndPartnership
    identifiesPayerAndFullAmountPaid recordsDate signedByChairAndCountersignedByMember : Prop) :
    Prop :=
  verifiedHistoricalVersionApplies ∧ receiptNumberAndPartnership ∧ identifiesPayerAndFullAmountPaid ∧
    recordsDate ∧ signedByChairAndCountersignedByMember

/-- Form 4. Records assignment and acceptance, with attested execution and registration certification. -/
def shareTransferFormParticulars (verifiedHistoricalVersionApplies specifiesPartnershipAndShares
    namedTransfereeAndAddress signedByBothBeforeQualifiedOfficer
    registrationCertifiedByChairAndMember : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ specifiesPartnershipAndShares ∧ namedTransfereeAndAddress ∧
    signedByBothBeforeQualifiedOfficer ∧ registrationCertifiedByChairAndMember

/-- Form 5. Specifies the shareholder, shares, proxy and meeting. -/
def proxyFormParticulars (verifiedHistoricalVersionApplies identifiesShareholderAndShareholding
    identifiesProxy validAppointmentForIdentifiedMeeting signedBeforeQualifiedOfficer : Prop) :
    Prop :=
  verifiedHistoricalVersionApplies ∧ identifiesShareholderAndShareholding ∧ identifiesProxy ∧
    validAppointmentForIdentifiedMeeting ∧ signedBeforeQualifiedOfficer

/-- Repeal Schedule. The 1964 consolidation is displaced at commencement of revised chapter S-26. -/
def priorConsolidationRepealedAtCommencement (revisedChapterCommencement priorRepealEffectiveDate : Nat)
    (verifiedHistoricalVersionApplies chapter284AsInForceOn31December1977 : Prop) : Prop :=
  verifiedHistoricalVersionApplies ∧ chapter284AsInForceOn31December1977 ∧
    priorRepealEffectiveDate = revisedChapterCommencement

end QuebecLaw.HistoricalMineralExplorationPartnerships.Schedules
