namespace QuebecLaw.HistoricalForestryMerit.Provisions001To008

/-- Independently verified applicability of this archived legislation to the facts. -/
structure HistoricalContext where
  applicableVersionVerified : Prop

/-- M-11, s. 1. Assigns statutory administration to Minister of Energy and Resources. -/
def energyAndResourcesMinisterChargedWithAdministration (historical : HistoricalContext) (ministerOfEnergyAndResources : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (ministerOfEnergyAndResources)

/-- M-11, s. 2. Statutory recognition and encouragement purposes of Order. -/
def forestryMeritOrderPurpose (historical : HistoricalContext) (recognizesForestryProgressServices encouragesCoveredPrivateForestMerit : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (recognizesForestryProgressServices ∨ encouragesCoveredPrivateForestMerit)

/-- M-11, s. 3. Pairs each statutory title with the corresponding diploma. -/
def listedOrderAwardPair (historical : HistoricalContext) (title diploma : String) : Prop :=
  historical.applicableVersionVerified ∧ ((title = "Grand Officer" ∧ diploma = "Highly distinguished merit") ∨ (title = "Commander" ∧ diploma = "Distinguished merit") ∨ (title = "Officer" ∧ diploma = "Great merit") ∨ (title = "Knight" ∧ diploma = "Merit"))

/-- M-11, s. 4. Outstanding forestry services in listed fields can qualify for Grand Officer award. -/
def grandOfficerServiceGate (historical : HistoricalContext) (outstandingServicesToForestry qualifyingStatutoryActivity : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (outstandingServicesToForestry ∧ qualifyingStatutoryActivity)

/-- M-11, s. 5. Competition and merit gate for remaining three distinctions. -/
def competitionAwardGate (historical : HistoricalContext) (farmerOrLandowner distinguishedInListedForestryActivity annualCompetitionAndMeritRanking : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (farmerOrLandowner ∧ distinguishedInListedForestryActivity ∧ annualCompetitionAndMeritRanking)

/-- M-11, s. 6. Minister appoints judges, who report on every competitor’s work. -/
def competitionJudgeAndReportDutiesSatisfied (historical : HistoricalContext) (judgesAppointedByMinister detailedReportsOnEachCompetitorTransmitted : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (judgesAppointedByMinister ∧ detailedReportsOnEachCompetitorTransmitted)

/-- M-11, s. 7. Illustrative regulatory subjects for competition, decorations and youth distinction. -/
def awardRegulationSubjectWithinPower (historical : HistoricalContext) (competitionOrAwardConditions decorationForm youthDivisionAndDistinctAwards : Prop) : Prop :=
  historical.applicableVersionVerified ∧ (competitionOrAwardConditions ∨ decorationForm ∨ youthDivisionAndDistinctAwards)

end QuebecLaw.HistoricalForestryMerit.Provisions001To008
