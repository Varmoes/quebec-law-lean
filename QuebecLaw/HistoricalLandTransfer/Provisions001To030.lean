namespace QuebecLaw.HistoricalLandTransfer.Provisions001To030

/-- The archive notice excludes transfers of Québec land after May 9, 1996. The version
guard accommodates amendments with dates later than the transfer cutoff. -/
structure HistoricalCase where
  transferDateYYYYMMDD : Nat
  inQuebec : Prop
  applicableHistoricalVersionVerified : Prop

def HistoricalScope (matter : HistoricalCase) : Prop :=
  matter.inQuebec ∧ matter.applicableHistoricalVersionVerified ∧
    matter.transferDateYYYYMMDD ≤ 19960509

/-- D-17, s. 1. -/
def StatutoryTransferee1 (matter : HistoricalCase)
    (notResidentInCanada coveredOperatingCorporationOrQualifyingControlledCorporation : Prop) : Prop :=
  HistoricalScope matter ∧
    (notResidentInCanada ∧ ¬ coveredOperatingCorporationOrQualifyingControlledCorporation)

/-- D-17, s. 1.1. -/
def SpouseRule1_1 (matter : HistoricalCase)
    (referenceToSpouse usesAdaptedI3Section2_2_1 : Prop) : Prop :=
  HistoricalScope matter ∧
    (referenceToSpouse ∧ usesAdaptedI3Section2_2_1)

/-- D-17, s. 1.2. -/
def CorporationDefinition1_2 (matter : HistoricalCase)
    (legalPerson : Prop) : Prop :=
  HistoricalScope matter ∧
    (legalPerson)

/-- D-17, s. 2. -/
def NaturalNonResidence2 (matter : HistoricalCase)
    (ordinarilyResident canadianCitizen lawfullyAdmittedForPermanentResidence : Prop) : Prop :=
  HistoricalScope matter ∧
    (¬ ordinarilyResident ∨ (¬ canadianCitizen ∧ ¬ lawfullyAdmittedForPermanentResidence))

/-- D-17, s. 3. -/
def OrdinaryResidenceDeemed3 (matter : HistoricalCase)
    (daysInCanadaPrior24Months : Nat) (listedServiceOrFamilyStatus : Prop) : Prop :=
  HistoricalScope matter ∧
    (366 ≤ daysInCanadaPrior24Months ∨ listedServiceOrFamilyStatus)

/-- D-17, s. 4. -/
def TransferDuties4 (matter : HistoricalCase)
    (coveredTransferToStatutoryTransferee : Prop) (considerationCents dutyHundredthsOfCent : Nat) : Prop :=
  HistoricalScope matter ∧
    (19760511 < matter.transferDateYYYYMMDD ∧ coveredTransferToStatutoryTransferee ∧ dutyHundredthsOfCent = 33 * considerationCents)

/-- D-17, s. 5. -/
def NoDuplicateDuty5 (matter : HistoricalCase)
    (transferPursuantToDeemedTransfer dutiesOnDeemedTransferPaid : Prop) : Prop :=
  HistoricalScope matter ∧
    (transferPursuantToDeemedTransfer ∧ dutiesOnDeemedTransferPaid)

/-- D-17, s. 6. -/
def TransfereesSolidarilyLiable6 (matter : HistoricalCase)
    (multipleStatutoryTransferees : Prop) : Prop :=
  HistoricalScope matter ∧
    (multipleStatutoryTransferees)

/-- D-17, s. 7. -/
def PartialDutyBase7 (matter : HistoricalCase)
    (partTransfersToResidentOrExempt otherPartToLiableTransferee : Prop) (taxBaseCents considerationForOtherPartCents : Nat) : Prop :=
  HistoricalScope matter ∧
    (partTransfersToResidentOrExempt ∧ otherPartToLiableTransferee ∧ taxBaseCents = considerationForOtherPartCents)

/-- D-17, s. 8. -/
def DutyDueAtTransfer8 (matter : HistoricalCase)
    (dutyOwing noApplicableDeferral : Prop) : Prop :=
  HistoricalScope matter ∧
    (dutyOwing ∧ noApplicableDeferral)

/-- D-17, s. 9. -/
def RegistrarCollects9 (matter : HistoricalCase)
    (transferBeingRegistered alreadyPaidToMinister exemptOrDeferred : Prop) : Prop :=
  HistoricalScope matter ∧
    (transferBeingRegistered ∧ ¬ alreadyPaidToMinister ∧ ¬ exemptOrDeferred)

/-- D-17, s. 10. -/
def MustRefuseRegistration10 (matter : HistoricalCase)
    (ministerReceiptPresented missingRequiredParticulars unpaidAndNeitherExemptNorDeferred : Prop) : Prop :=
  HistoricalScope matter ∧
    (¬ ministerReceiptPresented ∧ (missingRequiredParticulars ∨ unpaidAndNeitherExemptNorDeferred))

/-- D-17, s. 11. -/
def CertifiedCheque11 (matter : HistoricalCase)
    (certifiedCheque payableToMinister : Prop) : Prop :=
  HistoricalScope matter ∧
    (certifiedCheque ∧ payableToMinister)

/-- D-17, s. 12. -/
def MinisterMayAssess12 (matter : HistoricalCase)
    (dutiesUnderAct : Prop) : Prop :=
  HistoricalScope matter ∧
    (dutiesUnderAct)

/-- D-17, s. 13. -/
def TransferorSolidaryLiability13 (matter : HistoricalCase)
    (applicationNotTendered transferorGuiltyOfSection62Offence : Prop) : Prop :=
  HistoricalScope matter ∧
    (applicationNotTendered ∨ transferorGuiltyOfSection62Offence)

/-- D-17, s. 14. -/
def SubsequentDeedNoNewDuty14 (matter : HistoricalCase)
    (sameTransfer noNewTransfer firstDutyPaidDeferredOrExempt : Prop) : Prop :=
  HistoricalScope matter ∧
    (sameTransfer ∧ noNewTransfer ∧ firstDutyPaidDeferredOrExempt)

/-- D-17, s. 15. -/
def DeemedConsiderationAtMarket15 (matter : HistoricalCase)
    (ministerConsidersConsiderationBelowMarket : Prop) (deemedConsiderationCents marketValueCents : Nat) : Prop :=
  HistoricalScope matter ∧
    (ministerConsidersConsiderationBelowMarket ∧ deemedConsiderationCents = marketValueCents)

/-- D-17, s. 16. -/
def ExpropriationReplacementReduction16 (matter : HistoricalCase)
    (eligibleReplacementOfExpropriatedOrNoticedRight similarUse acquiredWithinApplicableWindow replacedRightSpeculative : Prop) : Prop :=
  HistoricalScope matter ∧
    (eligibleReplacementOfExpropriatedOrNoticedRight ∧ similarUse ∧ acquiredWithinApplicableWindow ∧ ¬ replacedRightSpeculative)

/-- D-17, s. 17. -/
def RegistrationParticulars17 (matter : HistoricalCase)
    (transferRelatingToLandToStatutoryTransferee includesPrescribedIdentityStatusConsiderationDutyAndOtherParticulars : Prop) : Prop :=
  HistoricalScope matter ∧
    (transferRelatingToLandToStatutoryTransferee ∧ includesPrescribedIdentityStatusConsiderationDutyAndOtherParticulars)

/-- D-17, s. 18. -/
def OtherRegistrationParticulars18 (matter : HistoricalCase)
    (otherImmovableRightsTransferToStatutoryTransferee includesSection17ParagraphsAToFAndI : Prop) : Prop :=
  HistoricalScope matter ∧
    (otherImmovableRightsTransferToStatutoryTransferee ∧ includesSection17ParagraphsAToFAndI)

/-- D-17, s. 20. -/
def RegistrarNotice20 (matter : HistoricalCase)
    (copySentAtPrescribedIntervals applicationIsSummary accompanyingDocumentCopied : Prop) : Prop :=
  HistoricalScope matter ∧
    (copySentAtPrescribedIntervals ∧ (applicationIsSummary → accompanyingDocumentCopied))

/-- D-17, s. 21. -/
def DailyRemittance21 (matter : HistoricalCase)
    (chequesRemittedEachDay prescribedStatementIncluded : Prop) : Prop :=
  HistoricalScope matter ∧
    (chequesRemittedEachDay ∧ prescribedStatementIncluded)

/-- D-17, s. 22. -/
def ExemptionRefund22 (matter : HistoricalCase)
    (transfereeEstablishesExemptionConditions withinThreeYearsOfTransfer : Prop) : Prop :=
  HistoricalScope matter ∧
    (transfereeEstablishesExemptionConditions ∧ withinThreeYearsOfTransfer)

/-- D-17, s. 23. -/
def ExcessDutyRefund23 (matter : HistoricalCase)
    (timelyProofBeforeThirdAnniversary largerSection16ReductionEstablished : Prop) (refundCents paidCents correctDutyCents : Nat) : Prop :=
  HistoricalScope matter ∧
    (timelyProofBeforeThirdAnniversary ∧ largerSection16ReductionEstablished ∧ correctDutyCents < paidCents ∧ refundCents = paidCents - correctDutyCents)

/-- D-17, s. 24. -/
def ShareTransactionDeemedTransfer24 (matter : HistoricalCase)
    (issueOrTransferOfShares qualifyingLandRatioInTwoYearWindow newNonResidentControl : Prop) : Prop :=
  HistoricalScope matter ∧
    (issueOrTransferOfShares ∧ qualifyingLandRatioInTwoYearWindow ∧ newNonResidentControl)

/-- D-17, s. 25. -/
def LandShareThreshold25 (matter : HistoricalCase)
    (eligibleLandMarketValue adjustedTotalMarketValue : Nat) : Prop :=
  HistoricalScope matter ∧
    (0 < adjustedTotalMarketValue ∧ adjustedTotalMarketValue ≤ 2 * eligibleLandMarketValue)

/-- D-17, s. 26. -/
def DeemedTransferee26 (matter : HistoricalCase)
    (ownerOfQuebecLandImmediatelyAfterCoveredDeemedTransfer statutoryQualifyingOwner : Prop) (deemedConsiderationCents landMarketValueCents : Nat) : Prop :=
  HistoricalScope matter ∧
    (ownerOfQuebecLandImmediatelyAfterCoveredDeemedTransfer ∧ statutoryQualifyingOwner ∧ deemedConsiderationCents = landMarketValueCents)

/-- D-17, s. 27. -/
def DeemedTransferStatement27 (matter : HistoricalCase)
    (statementAtTransfer sentToMinister duplicatePrescribedForm requiredParticulars : Prop) : Prop :=
  HistoricalScope matter ∧
    (statementAtTransfer ∧ sentToMinister ∧ duplicatePrescribedForm ∧ requiredParticulars)

/-- D-17, s. 28. -/
def DutyDeferred28 (matter : HistoricalCase)
    (satisfiesCaseAndConditionsOfDeferralChapter : Prop) : Prop :=
  HistoricalScope matter ∧
    (satisfiesCaseAndConditionsOfDeferralChapter)

end QuebecLaw.HistoricalLandTransfer.Provisions001To030
