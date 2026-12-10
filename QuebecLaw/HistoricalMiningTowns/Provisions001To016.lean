namespace QuebecLaw.HistoricalMiningTowns.Provisions001To016

/-- Independently verified applicability of this archived legislation to the facts. -/
structure HistoricalContext where
  applicableVersionVerified : Prop
  dateYYYYMMDD : Nat
  savedAfterRepeal : Prop

def HistoricalContext.applies (context : HistoricalContext) : Prop :=
  context.applicableVersionVerified ∧ (context.dateYYYYMMDD < 19890101 ∨ context.savedAfterRepeal)

/-- V-7, s. 1. Government may incorporate designated territory by letters patent to develop mining centre. -/
def miningTownIncorporationPowerAvailable (historical : HistoricalContext) (governmentConsidersAdvisableForMiningCentre territoryDesignated : Prop) : Prop :=
  historical.applies ∧ (governmentConsidersAdvisableForMiningCentre ∧ territoryDesignated)

/-- V-7, s. 2. Maximum area of 65 square kilometres. -/
def miningTownAreaWithinCap (historical : HistoricalContext) (areaSquareKilometres : Nat) : Prop :=
  historical.applies ∧ (areaSquareKilometres ≤ 65)

/-- V-7, s. 3. Letters patent state name and territorial description. -/
def miningTownLettersPatentContentsSatisfied (historical : HistoricalContext) (townNameStated territoryDescribed : Prop) : Prop :=
  historical.applies ∧ (townNameStated ∧ territoryDescribed)

/-- V-7, s. 4. Prompt ministerial Gazette publication. -/
def townLettersPatentNoticeSatisfied (historical : HistoricalContext) (municipalAffairsMinisterPromptlyPublishedInGazette : Prop) : Prop :=
  historical.applies ∧ (municipalAffairsMinisterPromptlyPublishedInGazette)

/-- V-7, s. 5. Territory and inhabitants incorporated from designated date. -/
def miningTownIncorporationDateMatches (historical : HistoricalContext) (designatedDate incorporationDate : Nat) : Prop :=
  historical.applies ∧ (incorporationDate = designatedDate)

/-- V-7, s. 7. First general council meeting at place indicated by initial acting mayor. -/
def firstGeneralMeetingLocationSatisfied (historical : HistoricalContext) (placeIndicatedByInitialActingMayor : Prop) : Prop :=
  historical.applies ∧ (placeIndicatedByInitialActingMayor)

/-- V-7, s. 8. Government appoints eligible Canadian citizens to first council. -/
def initialCouncilMemberEligibility (historical : HistoricalContext) (canadianCitizen governmentDeemsQualified : Prop) : Prop :=
  historical.applies ∧ (canadianCitizen ∧ governmentDeemsQualified)

/-- V-7, s. 9. Five-year ordinary mandate with one-year extension. -/
def governmentAppointedCouncilOrdinaryTermMatches (historical : HistoricalContext) (governmentProlongedOneYear : Bool) (years : Nat) : Prop :=
  historical.applies ∧ (years = (if governmentProlongedOneYear then 6 else 5))

/-- V-7, s. 10. First poll falls on statutory first Sunday of November. -/
def initialElectionPollDateSatisfied (historical : HistoricalContext) (firstSundayInNovember yearAppointedCouncilTermExpires : Prop) : Prop :=
  historical.applies ∧ (firstSundayInNovember ∧ yearAppointedCouncilTermExpires)

/-- V-7, s. 12. Valid instruments survive transition to elected council. -/
def appointedCouncilInstrumentsContinue (historical : HistoricalContext) (inForceAtOathOfElectedCouncil laterAnnulledAmendedOrReplaced : Prop) : Prop :=
  historical.applies ∧ (inForceAtOathOfElectedCouncil ∧ ¬ laterAnnulledAmendedOrReplaced)

/-- V-7, s. 13. Dismissal needs lawful resolution and government approval during appointed term. -/
def directorDismissalResolutionGate (historical : HistoricalContext) (resolutionCompliesWithCitiesAndTownsAct withinAppointedCouncilTerm governmentApproved : Prop) : Prop :=
  historical.applies ∧ (resolutionCompliesWithCitiesAndTownsAct ∧ (withinAppointedCouncilTerm → governmentApproved))

/-- V-7, s. 14. General Cities and Towns Act governance subject to special rules. -/
def citiesAndTownsActAppliesSubjectToSpecialRules (historical : HistoricalContext) (incorporatedUnderMiningTownsAct specialMiningTownsProvisionControls : Prop) : Prop :=
  historical.applies ∧ (incorporatedUnderMiningTownsAct ∧ ¬ specialMiningTownsProvisionControls)

/-- V-7, s. 15. School municipality incorporated after fifteen days from notice when properly erected. -/
def schoolMunicipalityIncorporationTimingSatisfied (historical : HistoricalContext) (daysAfterGazetteNotice : Nat) (governmentErectedOnEducationMinisterRecommendation : Prop) : Prop :=
  historical.applies ∧ (15 ≤ daysAfterGazetteNotice ∧ governmentErectedOnEducationMinisterRecommendation)

end QuebecLaw.HistoricalMiningTowns.Provisions001To016
