import Std.Internal.Rat

namespace QuebecLaw.EnvironmentQuality.AssessmentAndRepealSchedules

open Std.Internal (Rat)

inductive AssessmentProcedure where
  | sections153To167
  | sections187To204
  deriving DecidableEq

inductive Edition where
  | french
  | english

def automaticallyAssessed (procedure : AssessmentProcedure)
    (preliminaryActivity miningDevelopment miningExploration otherListedProject : Prop) : Prop :=
  ¬ preliminaryActivity ∧
    ((miningDevelopment ∧ (procedure ≠ .sections153To167 ∨ ¬ miningExploration)) ∨
      otherListedProject)

def extractionSiteListed (areaHectares : Rat) : Prop :=
  (3 : Rat) ≤ areaHectares

def transmissionLineListed (voltageKilovolts : Rat) : Prop :=
  (75 : Rat) < voltageKilovolts

def hotelExempt (beds : Nat) : Prop :=
  beds ≤ 20

def pipelineExempt (edition : Edition) (waterOrSewer : Prop)
    (diameterCentimetres lengthKilometres : Rat) : Prop :=
  match edition with
  | .french => diameterCentimetres < (30 : Rat) ∧ lengthKilometres < (8 : Rat)
  | .english =>
      waterOrSewer ∨ (diameterCentimetres < (30 : Rat) ∧ lengthKilometres ≤ (8 : Rat))

def localProjectExempt (procedure : AssessmentProcedure)
    (insideCommunity nonNativeCommunity noOutsideWildlifeImpact personalOrCommunityExtraction : Prop) :
    Prop :=
  match procedure with
  | .sections153To167 => insideCommunity ∧ nonNativeCommunity ∧ noOutsideWildlifeImpact
  | .sections187To204 => (insideCommunity ∧ noOutsideWildlifeImpact) ∨ personalOrCommunityExtraction

def initialRepealApplies (sectionNumber : Nat)
    (inForceDecember1977 revisedChapterCommenced : Prop) : Prop :=
  sectionNumber ∉ [127, 129, 136] ∧ ¬ (138 ≤ sectionNumber ∧ sectionNumber ≤ 166) ∧
    inForceDecember1977 ∧ revisedChapterCommenced

def listedForNovember1980 (sectionNumber : Nat) : Prop :=
  (138 ≤ sectionNumber ∧ sectionNumber ≤ 143) ∨ sectionNumber ∈ [145, 147, 149, 151] ∨
    (153 ≤ sectionNumber ∧ sectionNumber ≤ 159)

def listedForDecember1981 (sectionLabel : String) (paragraph : Option Nat) : Prop :=
  (sectionLabel, paragraph) ∈
    [("31i", some 3), ("227", some 2), ("227", some 3), ("227-1", none),
     ("235", some 2), ("235", some 3), ("235", some 4), ("236", some 3)]

def listedForJanuary1984 (sectionNumber : Nat) : Prop :=
  sectionNumber = 136

def listedForJuly1984 (sectionLabel : String) : Prop :=
  sectionLabel ∈ ["45", "45a", "45b", "45c"]

def revisionRepealApplies (listed inForceOnRevisionDate revisionCommenced : Prop) : Prop :=
  listed ∧ inForceOnRevisionDate ∧ revisionCommenced

end QuebecLaw.EnvironmentQuality.AssessmentAndRepealSchedules
