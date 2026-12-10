namespace QuebecLaw.HistoricalMiningVillages.Provisions001To011

/-- Independently verified applicability of this archived legislation to the facts. -/
structure HistoricalContext where
  applicableVersionVerified : Prop
  dateYYYYMMDD : Nat
  savedAfterRepeal : Prop

def HistoricalContext.applies (context : HistoricalContext) : Prop :=
  context.applicableVersionVerified ∧ (context.dateYYYYMMDD < 19890101 ∨ context.savedAfterRepeal)

/-- V-6, s. 1. Government incorporates qualifying territory by letters patent upon both recommendations. -/
def miningVillageIncorporationAuthority (historical : HistoricalContext) (miningVillageEstablishedUnderFormerMiningAct bothMinistersRecommend lettersPatentIssued : Prop) : Prop :=
  historical.applies ∧ (miningVillageEstablishedUnderFormerMiningAct ∧ bothMinistersRecommend ∧ lettersPatentIssued)

/-- V-6, s. 2. Incorporation from date specified in letters patent. -/
def villageIncorporationDateMatches (historical : HistoricalContext) (designatedDate incorporationDate : Nat) : Prop :=
  historical.applies ∧ (incorporationDate = designatedDate)

/-- V-6, s. 3. Government-appointed qualified director general replaces council in ordinary first five years. -/
def initialVillageAdministrationByDirectorGeneral (historical : HistoricalContext) (yearsSinceIncorporation : Nat) (governmentAppointed canadianOrCommonwealthCitizen : Prop) : Prop :=
  historical.applies ∧ (yearsSinceIncorporation < 5 ∧ governmentAppointed ∧ canadianOrCommonwealthCitizen)

/-- V-6, s. 4. Ordinance binds from signature or later specified date. -/
def villageOrdinanceCommencementMatches (historical : HistoricalContext) (signatureDate effectiveDate : Nat) (specifiedDate : Option Nat) : Prop :=
  historical.applies ∧ (effectiveDate = max signatureDate (specifiedDate.getD signatureDate))

/-- V-6, s. 5. Special section 118 power regardless of adjacency to qualifying city. -/
def villageBylawPowerWithoutAdjacencyAvailable (historical : HistoricalContext) (isMiningVillageCorporation seeksToExerciseSection118BylawPower : Prop) : Prop :=
  historical.applies ∧ (isMiningVillageCorporation ∧ seeksToExerciseSection118BylawPower)

/-- V-6, s. 6. Mining village outside county municipality and county council jurisdiction. -/
def countyJurisdictionExcluded (historical : HistoricalContext) (miningVillageMunicipality : Prop) : Prop :=
  historical.applies ∧ (miningVillageMunicipality)

/-- V-6, s. 7. Village reimburses qualifying ministry expenditures as Government determines. -/
def governmentExpenditureReimbursementDutyApplies (historical : HistoricalContext) (coveredMinistrySpentForVillageBenefit extentAndMannerDetermined : Prop) : Prop :=
  historical.applies ∧ (coveredMinistrySpentForVillageBenefit ∧ extentAndMannerDetermined)

/-- V-6, s. 8. Director remuneration and qualifying costs are village expenses. -/
def directorCostsAreVillageExpenses (historical : HistoricalContext) (remunerationOrCostsOfDirectorInOfficialFunctions : Prop) : Prop :=
  historical.applies ∧ (remunerationOrCostsOfDirectorInOfficialFunctions)

/-- V-6, s. 9. Government may extend duration for periods totaling up to five additional years. -/
def villageExtensionWithinAggregateLimit (historical : HistoricalContext) (totalAdditionalYears : Nat) : Prop :=
  historical.applies ∧ (totalAdditionalYears ≤ 5)

/-- V-6, s. 10. Existing acts and ordinances continue until municipal action. -/
def existingVillageActsContinue (historical : HistoricalContext) (inForceWhenActCeasedToApply laterAnnulledAmendedOrReplaced : Prop) : Prop :=
  historical.applies ∧ (inForceWhenActCeasedToApply ∧ ¬ laterAnnulledAmendedOrReplaced)

end QuebecLaw.HistoricalMiningVillages.Provisions001To011
