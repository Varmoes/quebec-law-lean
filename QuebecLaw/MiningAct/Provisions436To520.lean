namespace QuebecLaw.MiningAct.Provisions436To520

/-- Independently verified applicability of the archived version to the facts. -/
structure Edition where
  applies : Prop

/-- M-13.1, s. 310. Section 306 paragraph 14 royalty may vary with production volume. -/
def royaltyVariationByProductionAuthorized (edition : Edition) (royaltyUnder306Paragraph14 variationBasedOnProductionVolume : Prop) : Prop :=
  edition.applies ∧ (royaltyUnder306Paragraph14 ∧ variationBasedOnProductionVolume)

/-- M-13.1, s. 313.2. Specified security and protective measures may vary by mining purpose. -/
def protectiveRequirementsMayVaryByPurpose (edition : Edition) (measuresPrescribedUnder306Paragraph26 variationBasedOnMiningPurpose : Prop) : Prop :=
  edition.applies ∧ (measuresPrescribedUnder306Paragraph26 ∧ variationBasedOnMiningPurpose)

/-- M-13.1, s. 313.4. Default fine ranges for required filing failures if no other statutory fine applies. -/
def defaultFilingOffenceFineWithinBounds (edition : Edition) (naturalPerson : Bool) (dollars : Nat) (differentFinePrescribed : Prop) : Prop :=
  edition.applies ∧ (¬ differentFinePrescribed ∧ (if naturalPerson then 500 ≤ dollars ∧ dollars ≤ 5000 else 1500 ≤ dollars ∧ dollars ≤ 30000))

/-- M-13.1, s. 314. Fine bounds for specified contraventions. -/
def section314FineWithinBounds (edition : Edition) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  edition.applies ∧ (if naturalPerson then 1000 ≤ dollars ∧ dollars ≤ 100000 else 3000 ≤ dollars ∧ dollars ≤ 600000)

/-- M-13.1, s. 315. Fine bounds for section 315 offences. -/
def section315FineWithinBounds (edition : Edition) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  edition.applies ∧ (if naturalPerson then 2500 ≤ dollars ∧ dollars ≤ 250000 else 7500 ≤ dollars ∧ dollars ≤ 1500000)

/-- M-13.1, s. 316. Fine bounds for listed section 316 contraventions. -/
def section316FineWithinBounds (edition : Edition) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  edition.applies ∧ (if naturalPerson then 5000 ≤ dollars ∧ dollars ≤ 500000 else 15000 ≤ dollars ∧ dollars ≤ 3000000)

/-- M-13.1, s. 317. Fine bounds for a section 30.1 contravention. -/
def section317FineWithinBounds (edition : Edition) (naturalPerson : Bool) (dollars : Nat) : Prop :=
  edition.applies ∧ (if naturalPerson then 10000 ≤ dollars ∧ dollars ≤ 1000000 else 30000 ≤ dollars ∧ dollars ≤ 6000000)

/-- M-13.1, s. 318. Fine equals ten percent of applicable guarantee. -/
def guaranteeOffenceFineMatches (edition : Edition) (guarantee fine : Nat) : Prop :=
  edition.applies ∧ (10 * fine = guarantee)

/-- M-13.1, s. 319. Double second offence and triple later offences, capped at statutory maximum. -/
def repeatFineWithCapMatches (edition : Edition) (offenceNumber baseFine maximumFine resultingFine : Nat) : Prop :=
  edition.applies ∧ (resultingFine = min maximumFine (baseFine * (if offenceNumber = 2 then 2 else if 2 < offenceNumber then 3 else 1)))

/-- M-13.1, s. 322. Separate offence for each continuing day or partial day. -/
def dailyOffenceCountingApplies (edition : Edition) (offenceUnder313p4Through318 continuesMoreThanOneDay : Prop) : Prop :=
  edition.applies ∧ (offenceUnder313p4Through318 ∧ continuesMoreThanOneDay)

/-- M-13.1, s. 322.1. Two-year penal proceedings prescription from commission. -/
def ordinaryPenalLimitationElapsed (edition : Edition) (twoYearPeriodFromCommissionExpired : Prop) : Prop :=
  edition.applies ∧ (twoYearPeriodFromCommissionExpired)

/-- M-13.1, s. 341. Act subject to R-13.1, C-67 and C-67.1. -/
def northernLandAgreementPriorityApplies (edition : Edition) (conflictWithListedNorthernLandOrApprovalStatute : Prop) : Prop :=
  edition.applies ∧ (conflictWithListedNorthernLandOrApprovalStatute)

/-- M-13.1, s. 344. Former M-13 references redirect to corresponding current provision. -/
def formerMiningActReferenceRedirected (edition : Edition) (referenceToFormerM13InActOrStatutoryInstrument : Prop) : Prop :=
  edition.applies ∧ (referenceToFormerM13InActOrStatutoryInstrument)

/-- M-13.1, s. 345. Legacy regulations deemed section 304 ministerial orders. -/
def formerStakingRegulationDeemedOrder (edition : Edition) (withdrawalFromStakingRegulationUnderFormerMiningAct : Prop) : Prop :=
  edition.applies ∧ (withdrawalFromStakingRegulationUnderFormerMiningAct)

/-- M-13.1, s. 354. Transferred excess work can count toward section 137 requirement. -/
def transferredExcessWorkMaySubstitute (edition : Edition) (qualifyingExcessWorkTransferredToSurfaceMineralExplorationLicence : Prop) : Prop :=
  edition.applies ∧ (qualifyingExcessWorkTransferredToSurfaceMineralExplorationLicence)

/-- M-13.1, s. 360. Existing former-Act mining concessions now governed by this Act. -/
def formerMiningConcessionGovernedByAct (edition : Edition) (concessionGrantedUnderFormerMiningAct : Prop) : Prop :=
  edition.applies ∧ (concessionGrantedUnderFormerMiningAct)

/-- M-13.1, s. 361. Limited protection of qualifying registered conveyance from annulment. -/
def historicalConcessionTransferAnnulmentBar (edition : Edition) (transferBeforeJune17_1998 publishedByCutoff onlyListedNoncomplianceGround : Prop) : Prop :=
  edition.applies ∧ (transferBeforeJune17_1998 ∧ publishedByCutoff ∧ onlyListedNoncomplianceGround)

/-- M-13.1, s. 362. Pre-1971 concession surface-right emphyteusis deemed a pure sale. -/
def historicalConcessionEmphyteusisDeemedSale (edition : Edition) (surfaceRightInMiningConcession emphyteuticLease pre1971Transfer : Prop) : Prop :=
  edition.applies ∧ (surfaceRightInMiningConcession ∧ emphyteuticLease ∧ pre1971Transfer)

/-- M-13.1, s. 363. Listed deed restrictions and liability clauses deemed unwritten. -/
def historicalSurfaceSaleClauseDeemedUnwritten (edition : Edition) (coveredConcessionSurfaceSaleBefore1971 listedClause : Prop) : Prop :=
  edition.applies ∧ (coveredConcessionSurfaceSaleBefore1971 ∧ listedClause)

/-- M-13.1, s. 364.1. Qualifying retrocession includes surface rights. -/
def historicalRetrocessionIncludesSurfaceRights (edition : Edition) (priorRetrocessionToMinister beforeJune17_1998 section114Exception : Prop) : Prop :=
  edition.applies ∧ (priorRetrocessionToMinister ∧ beforeJune17_1998 ∧ ¬ section114Exception)

/-- M-13.1, s. 365. Qualifying reserved trees on pre-July 1911 concessions pass to landowner. -/
def reservedTreesAbandonedToLandowner (edition : Edition) (reservedTreeClassUnderApplicableReading locatedOnCoveredConcession patentsIssuedBeforeJuly1911 : Prop) : Prop :=
  edition.applies ∧ (reservedTreeClassUnderApplicableReading ∧ locatedOnCoveredConcession ∧ patentsIssuedBeforeJuly1911)

/-- M-13.1, s. 374. State mining town lands subject to T-8.1 and M-25.2. -/
def miningTownStateLandsSubjectToSpecifiedActs (edition : Edition) (stateDomainLand allocatedToMiningTownOrVillage : Prop) : Prop :=
  edition.applies ∧ (stateDomainLand ∧ allocatedToMiningTownOrVillage)

/-- M-13.1, s. 374.1. French text bars invalidation based solely on price and conditions not set by Government. -/
def historicalTownLotDeedAnnulmentBarUnderFrenchReading (edition : Edition) (ministerialDeedForMiningTownLotBeforeJune17_1998 onlyGroundGovernmentDidNotFixPriceAndTerms : Prop) : Prop :=
  edition.applies ∧ (ministerialDeedForMiningTownLotBeforeJune17_1998 ∧ onlyGroundGovernmentDidNotFixPriceAndTerms)

/-- M-13.1, s. 374.2. Qualifying historical mining-town lot lease deemed a pure sale. -/
def historicalTownLotEmphyteusisDeemedSale (edition : Edition) (miningTownLot validHistoricalGrantor emphyteuticLeaseBeforeJune17_1998 : Prop) : Prop :=
  edition.applies ∧ (miningTownLot ∧ validHistoricalGrantor ∧ emphyteuticLeaseBeforeJune17_1998)

/-- M-13.1, s. 374.3. Specified conditions cease to have effect from June 17, 1998. -/
def historicalHollandPatentConditionsCeased (edition : Edition) (listedHollandBlock9Patent : Prop) (dateYYYYMMDD : Nat) : Prop :=
  edition.applies ∧ (listedHollandBlock9Patent ∧ 19980617 ≤ dateYYYYMMDD)

/-- M-13.1, s. 378. Covered reservoir rights revoked and revert to State from October 24, 1988. -/
def historicUndergroundReservoirRightsRevert (edition : Edition) (coveredReservoir stateLandGrantOrAlienationBeforeJuly5_1968 : Prop) (dateYYYYMMDD : Nat) : Prop :=
  edition.applies ∧ (coveredReservoir ∧ stateLandGrantOrAlienationBeforeJuly5_1968 ∧ 19881024 ≤ dateYYYYMMDD)

/-- M-13.1, s. 379. Former right holder entitled to specified royalty as compensation if operated after revocation. -/
def formerReservoirHolderCompensationEntitled (edition : Edition) (rightsRevoked reservoirOperatedAfterRevocation : Prop) : Prop :=
  edition.applies ∧ (rightsRevoked ∧ reservoirOperatedAfterRevocation)

/-- M-13.1, s. 379.1. Qualifying fiscal refund set-off interrupts prescription. -/
def refundOffsetInterruptsPrescription (edition : Edition) (section31TaxRefundAppliedToMiningActAmount : Prop) : Prop :=
  edition.applies ∧ (section31TaxRefundAppliedToMiningActAmount)

/-- M-13.1, s. 380. Former secondary mining roads fall under Minister from November 29, 2024. -/
def formerSecondaryRoadsAllocationApplies (edition : Edition) (roadCoveredByFormerSection248 : Prop) (dateYYYYMMDD : Nat) : Prop :=
  edition.applies ∧ (roadCoveredByFormerSection248 ∧ 20241129 ≤ dateYYYYMMDD)

/-- M-13.1, s. 382. Statutory administration assigned to named Minister. -/
def miningActMinisterialResponsibility (edition : Edition) (isMinisterOfNaturalResourcesAndWildlife : Prop) : Prop :=
  edition.applies ∧ (isMinisterOfNaturalResourcesAndWildlife)

end QuebecLaw.MiningAct.Provisions436To520
