namespace QuebecLaw.MunicipalPowers.Provisions281To314

/-- C-47.1, s. 245: A qualifying existing special measure cannot restrict an Act power. -/
def MunicipalSpecialMeasureCannotRestrictActPower (actOrOrderUnderMunicipalTerritorialOrganizationAct governsParticularMunicipality inForceOnJanuary1Of2006 restrictsActPower : Prop) : Prop :=
  actOrOrderUnderMunicipalTerritorialOrganizationAct ∧ governsParticularMunicipality ∧ inForceOnJanuary1Of2006 ∧ restrictsActPower

/-- C-47.1, s. 246: Redirects references to the corresponding provision. -/
def MunicipalLegislativeReferenceReadsAsCorrespondingProvision (referenceInActOrInstrument provisionRepealedOrReplacedByThisAct hasCorrespondingProvision : Prop) : Prop :=
  referenceInActOrInstrument ∧ provisionRepealedOrReplacedByThisAct ∧ hasCorrespondingProvision

/-- C-47.1, s. 247: Permits qualifying historical municipal roads to retain their 2004 width. -/
def HistoricalMunicipalRoadWidthMayBeRetained (roadExistedOnNovember2Of1871 widthHeldOnJune17Of2004 : Prop) : Prop :=
  roadExistedOnNovember2Of1871 ∧ widthHeldOnJune17Of2004

/-- C-47.1, s. 247.1: Eligibility conditions for statutory title to historical municipal road land. -/
def HistoricalMunicipalRoadLandQualifiesForVesting (municipalRoadOccupiedLandOnDecember31Of2005 governedByMunicipalCode managedByLocalMunicipalityWithJurisdictionOnThatDate : Prop) : Prop :=
  municipalRoadOccupiedLandOnDecember31Of2005 ∧ governedByMunicipalCode ∧ managedByLocalMunicipalityWithJurisdictionOnThatDate

/-- C-47.1, s. 248: Continuation of covered instruments under paragraph 1, with paragraph 3 addressed separately. -/
def TransitionalMunicipalInstrumentContinues (adoptedUnderRepealedOrReplacedProvision subsequentlyAmendedOrReplacedOrRepealed purposesAchieved : Prop) : Prop :=
  adoptedUnderRepealedOrReplacedProvision ∧ ¬ subsequentlyAmendedOrReplacedOrRepealed ∧ ¬ purposesAchieved

/-- C-47.1, s. 249: Historical 24-month by-law adoption window for powers carried forward. -/
def MunicipalTransitionalBylawWindowApplies (listedHistoricalSubject carriedForwardAsRegulatoryPower within24MonthsFromJanuary1Of2006 : Prop) : Prop :=
  listedHistoricalSubject ∧ carriedForwardAsRegulatoryPower ∧ within24MonthsFromJanuary1Of2006

/-- C-47.1, s. 250: Archive wording naming the administering minister. -/
def MunicipalPowersActArchivedAdministrationMinister : String :=
  "Minister of Municipal Affairs, Regions and Land Occupancy"

end QuebecLaw.MunicipalPowers.Provisions281To314
