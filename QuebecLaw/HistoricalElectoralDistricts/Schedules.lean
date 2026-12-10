import QuebecLaw.ProvincialElections.Schedules

namespace QuebecLaw.HistoricalElectoralDistricts.Schedules

/-- Schedule A has two instruments. The French oath of office expressly
    includes impartiality, while the English archive omits that word. -/
def allegianceAndOfficeCommitments
    (verifiedScheduleApplies loyaltyAndAllegiance honestAndJustPerformance
      noProhibitedConsideration : Prop) : Prop :=
  verifiedScheduleApplies ∧ loyaltyAndAllegiance ∧ honestAndJustPerformance ∧
    noProhibitedConsideration

def discretionCommitment (verifiedScheduleApplies preservesSecretsUnlessAuthorized : Prop) :
    Prop :=
  verifiedScheduleApplies ∧ preservesSecretsUnlessAuthorized

/-- Schedule B uses the same four angular reference lines as E-3.3 Schedule I. -/
def magdalenReferenceLines : Nat × Nat × Nat × Nat :=
  ProvincialElections.Schedules.magdalenReferenceLines

/-- The named features are classified under the historical names in Schedule B. -/
def islandIncluded
    (verifiedScheduleApplies identifiedAsNamedHistoricalFeature whollyOrPartlyWithinLimits :
      Prop) : Prop :=
  verifiedScheduleApplies ∧ (identifiedAsNamedHistoricalFeature ∨ whollyOrPartlyWithinLimits)

inductive HistoricalMunicipality where
  | capAuxMeules | ileEntree | fatima | grandeEntree | grosseIle
  | havreAuxMaisons | ileDuHavreAubert | etangDuNord
  deriving DecidableEq, Repr

/-- The input location is verified within the historic boundaries of the selected municipality. -/
def municipalTerritoryIncluded
    (verifiedScheduleApplies : Prop) (_municipality : HistoricalMunicipality)
    (withinHistoricalTerritory : Prop) : Prop :=
  verifiedScheduleApplies ∧ withinHistoricalTerritory

/-- First consolidation clause reaches S.Q. 1979, c. 57 as in force
    November 1, 1980, with section 47 excepted. -/
def originalConsolidationRepeals
    (verifiedScheduleApplies belongsToNovember1980Edition revisedChapterCommenced : Prop)
    (targetSection : Nat) : Prop :=
  verifiedScheduleApplies ∧ belongsToNovember1980Edition ∧ revisedChapterCommenced ∧
    targetSection ≠ 47

/-- The December 1981 update reaches sections 43 to 45 of the stated edition. -/
def decemberUpdateRepeals
    (verifiedScheduleApplies belongsToDecember1981Edition updateCommenced : Prop)
    (targetSection : Nat) : Prop :=
  verifiedScheduleApplies ∧ belongsToDecember1981Edition ∧ updateCommenced ∧
    43 ≤ targetSection ∧ targetSection ≤ 45

end QuebecLaw.HistoricalElectoralDistricts.Schedules
