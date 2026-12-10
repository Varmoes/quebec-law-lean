namespace QuebecLaw.CitiesAndTowns.Provisions1086To1120


/-- Section 569.6. Reserve funds under the subdivision invested under section 99. -/
def subdivisionReserveInvestmentCompliant
    (fundsAllocatedToCoveredReserve investedInAccordanceWith99 : Prop) : Prop :=
  fundsAllocatedToCoveredReserve → investedInAccordanceWith99

/-- Section 569.7. Whole-territory reserve for water, roads or other infrastructure, of unlimited duration. -/
def territoryInfrastructureReserveAllowed
    (benefitsWholeTerritory fundsWaterRoadsOrInfrastructure : Prop) : Prop :=
  benefitsWholeTerritory ∧ fundsWaterRoadsOrInfrastructure

/-- Section 569.8. Eligible allocation sources, automatically allocated special tax and earned interest. -/
def reserveFundingSourceEligible
    (specialTaxRevenue generalFundAllocation qualifyingTaxOrTariffAllocation permissibleSubsidyOrLiberalityAllocation interestOnAllocatedCapital : Prop) : Prop :=
  specialTaxRevenue ∨ generalFundAllocation ∨ qualifyingTaxOrTariffAllocation ∨ permissibleSubsidyOrLiberalityAllocation ∨ interestOnAllocatedCapital

/-- Section 569.9. Required reserve resolution contents. -/
def reserveCreationResolutionCompliant
    (statesAmount statesFinancing statesWholeTerritoryBenefit statesQualifyingPurpose : Prop) : Prop :=
  statesAmount ∧ statesFinancing ∧ statesWholeTerritoryBenefit ∧ statesQualifyingPurpose

/-- Section 569.10. Infrastructure reserve funds invested under section 99. -/
def infrastructureReserveInvestmentCompliant
    (sumsAllocatedToReserve investedInAccordanceWith99 : Prop) : Prop :=
  sumsAllocatedToReserve → investedInAccordanceWith99

/-- Section 569.11. Additional annual tax by by-law on all taxable municipal immovables by value. -/
def specialReserveTaxAllowed
    (reserveUnder569Seven bylaw annual allTaxableMunicipalImmovables basedOnTaxableValue : Prop) : Prop :=
  reserveUnder569Seven ∧ bylaw ∧ annual ∧ allTaxableMunicipalImmovables ∧ basedOnTaxableValue

/-- Section 570. Four taking categories and procedure/authorization gate. -/
def councilExpropriationAllowed
    (worksWithinJurisdiction privatelyOwnedPavedOrStonedRoadInMunicipality municipalPurpose educationActTransfer compliedWith571And572 lawfulProcedure : Prop) : Prop :=
  (worksWithinJurisdiction ∨ privatelyOwnedPavedOrStonedRoadInMunicipality ∨ municipalPurpose ∨ educationActTransfer) ∧ compliedWith571And572 ∧ lawfulProcedure

/-- Section 571. Government approval for listed protected properties. -/
def governmentExpropriationApprovalGate
    (protectedProperty authorizedByGovernment : Prop) : Prop :=
  protectedProperty → authorizedByGovernment

/-- Section 572. Notify each concerned owner and specify 30-day timeline and written opposition recipient. -/
def governmentExpropriationPetitionNoticeCompliant
    (allOwnersNotified explainsThirtyDaySubmission explainsWrittenOppositionToMinister : Prop) : Prop :=
  allOwnersNotified ∧ explainsThirtyDaySubmission ∧ explainsWrittenOppositionToMinister

/-- Section 572.0.1. Registered right within designated territory, excludes public owner and respects superior statutory rights. -/
def municipalPreemptiveAcquisitionAllowed
    (withinTerritorySpecifiedByBylaw publicBodyOwner noticeRegistered superiorStatutoryRightsRespected : Prop) : Prop :=
  withinTerritorySpecifiedByBylaw ∧ ¬ publicBodyOwner ∧ noticeRegistered ∧ superiorStatutoryRightsRespected

/-- Section 572.0.2. By-law sets territory and purposes. -/
def preemptiveRightBylawCompliant
    (describesTerritory specifiesMunicipalPurposes : Prop) : Prop :=
  describesTerritory ∧ specifiesMunicipalPurposes

/-- Section 572.0.3. Registered notice, identified lot and purpose, notice to owner and ten-year cap. -/
def preemptiveNoticeEffectiveGate
    (identifiesImmovable describesPurpose notifiedOwner registered conflictingOtherMunicipalNotice : Prop) (validityYears : Nat) : Prop :=
  identifiesImmovable ∧ describesPurpose ∧ notifiedOwner ∧ registered ∧ ¬ conflictingOtherMunicipalNotice ∧ validityYears ≤ 10

/-- Section 572.0.4. Owner notice prerequisite and content, with related person and public body exceptions. -/
def ownerAlienationNoticeCompliant
    (preemptiveNoticeIssued relatedPersonOrPublicBody notifiedMunicipality statesPriceTermsAndBuyer nonmonetaryConsideration reliableObjectiveEstimateIncluded : Prop) : Prop :=
  preemptiveNoticeIssued ∧ ¬ relatedPersonOrPublicBody → notifiedMunicipality ∧ statesPriceTermsAndBuyer ∧ (nonmonetaryConsideration → reliableObjectiveEstimateIncluded)

/-- Section 572.0.5. 60-day reply, agreed variations and nonmonetary addition. -/
def preemptiveIntentTimely
    (intentNotified statedTermsOrAgreedModifications compliedWithNonmonetaryAdjustment : Prop) (daysAfterOwnerNotice : Nat) : Prop :=
  intentNotified ∧ statedTermsOrAgreedModifications ∧ compliedWithNonmonetaryAdjustment ∧ daysAfterOwnerNotice ≤ 60

/-- Section 572.0.6. 60-day payment or court deposit where payment impossible, and non-notarial transfer route. -/
def preemptivePricePaymentCompliant
    (paidOwner unableToPayOwner depositedAtSuperiorCourtOnOwnersBehalf : Prop) (daysAfterMunicipalNotice : Nat) : Prop :=
  (paidOwner ∨ (unableToPayOwner ∧ depositedAtSuperiorCourtOnOwnersBehalf)) ∧ daysAfterMunicipalNotice ≤ 60

/-- Section 572.0.7. Prospective buyer's reasonable negotiation expense compensation. -/
def reasonableNegotiationExpenseCompensationDue
    (municipalityExercisedRight intendedAcquirer incurredReasonableNegotiationExpenses : Prop) : Prop :=
  municipalityExercisedRight ∧ intendedAcquirer ∧ incurredReasonableNegotiationExpenses

/-- Section 572.0.8. Tax arrears acquisition and all three additional above-$15,000 requirements. -/
def taxArrearsOwnershipApplicationEligible
    (threeYearsUnpaid eligibleMunicipalUseOrTransferToContiguousOwner unknownOrUnlocatedOwner section498CollectionUnavailable buildingProhibition areaNoMoreThanHalfHectare vacantLandUnderF21 : Prop) (rollValueCents : Nat) : Prop :=
  threeYearsUnpaid ∧ eligibleMunicipalUseOrTransferToContiguousOwner ∧ unknownOrUnlocatedOwner ∧ section498CollectionUnavailable ∧ (1500000 < rollValueCents → buildingProhibition ∧ areaNoMoreThanHalfHectare ∧ vacantLandUnderF21)

/-- Section 572.0.9. Application to Superior Court of immovable's district. -/
def ownershipApplicationForumCompliant
    (superiorCourt immovableInDistrict : Prop) : Prop :=
  superiorCourt ∧ immovableInDistrict

/-- Section 572.0.10. Application may cover multiple properties even with different owners. -/
def jointOwnershipApplicationAllowed
    (multipleImmovables : Prop) : Prop :=
  multipleImmovables

/-- Section 572.0.11. 60-day minimum public notice and separate 30-day warning for registered right holder where removal requested. -/
def taxOwnershipPublicNoticeCompliant
    (published identifiesAllImmovables invitesPayment statesMunicipalIntention invitesRightHoldersAndOpponents citesThisAct : Prop) (leadDays : Nat) : Prop :=
  published ∧ identifiesAllImmovables ∧ invitesPayment ∧ statesMunicipalIntention ∧ invitesRightHoldersAndOpponents ∧ citesThisAct ∧ 60 ≤ leadDays

/-- Section 572.0.12. Extinguishment at final judgment with published-right and public-servitude exceptions. -/
def realRightExtinguishedByOwnershipJudgment
    (judgmentFinal rightAffectsConcernedProperty publicUtilityServitude publishedRight holderNotifiedUnder572ZeroEleven : Prop) : Prop :=
  judgmentFinal ∧ rightAffectsConcernedProperty ∧ ¬ publicUtilityServitude ∧ (¬ publishedRight ∨ holderNotifiedUnder572ZeroEleven)

/-- Section 572.0.13. Indemnity for extinguished rights, rule for arrears deduction and later-date prescription trigger. -/
def extinguishedRightIndemnityAvailable
    (extinguishedUnder572ZeroTwelve threeYearPrescriptionAcquired : Prop) : Prop :=
  extinguishedUnder572ZeroTwelve ∧ ¬ threeYearPrescriptionAcquired

/-- Section 572.0.5. The municipality may visit for studies at its own expense
after 48 hours' prior notice during the election period. -/
def preemptiveStudyAccessAllowed (duringElectionPeriod atMunicipalityExpense : Prop)
    (leadHours : Nat) : Prop :=
  duringElectionPeriod ∧ atMunicipalityExpense ∧ 48 ≤ leadHours

def preemptiveRightDeemedWaived (noticeGivenInSixtyDays sixtyDayPeriodExpired :
    Prop) : Prop :=
  sixtyDayPeriodExpired ∧ ¬ noticeGivenInSixtyDays

/-- Section 572.0.6. Transfer by notice when there is no notarial contract. -/
def transfersWithoutNotarialContract (noNotarialContract noticeDescribesPropertyPriceTermsAndPossession
    registered servedOnOwner proofOfPaymentOrDepositAndServiceAttached : Prop)
    (daysBetweenServiceAndRegistration : Nat) : Prop :=
  noNotarialContract ∧ noticeDescribesPropertyPriceTermsAndPossession ∧ registered ∧
    servedOnOwner ∧ proofOfPaymentOrDepositAndServiceAttached ∧
    30 ≤ daysBetweenServiceAndRegistration

/-- Section 572.0.11. Additional notice to a registered holder other than the delinquent owner. -/
def registeredRightRemovalNoticeCompliant (municipalitySeeksRemoval
    holderNotDelinquentTaxpayer notifiedHolder : Prop) (leadDays : Nat) : Prop :=
  municipalitySeeksRemoval ∧ holderNotDelinquentTaxpayer → notifiedHolder ∧ 30 ≤ leadDays

/-- Section 572.0.13. Use comparable validated dates. A later cancellation controls
if one occurred. An unpaid taxpayer's indemnity also bears the statutory deduction. -/
def extinguishedRightPrescriptionStart (publicationDate : Nat) (cancellationDate : Option Nat) :
    Nat :=
  max publicationDate (cancellationDate.getD publicationDate)

def unpaidTaxpayerIndemnityCents (indemnity taxes interest municipalApplicationCosts : Nat) : Nat :=
  indemnity - (taxes + interest + municipalApplicationCosts)

end QuebecLaw.CitiesAndTowns.Provisions1086To1120
