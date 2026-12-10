import QuebecLaw.LandUsePlanning.Provisions271To315

namespace QuebecLaw.LandUsePlanning.RevitalizationEnactment

/-- Dates supplied to these predicates are valid calendar dates in YYYYMMDD form. -/
def earlierRepealEffectiveDate : Nat := 19960620

def revitalizationEnactmentEffectiveDate : Nat := 20230601

def formerSectionRepealedBeforeRevitalizationEnactment (date : Nat) : Prop :=
  earlierRepealEffectiveDate ≤ date ∧ date < revitalizationEnactmentEffectiveDate

/-- The bilingual 2023 annual Act confirms the re-enacted program adoption gate. -/
def revitalizationProgramAuthority87 (date : Nat)
    (municipalBylaw urbanPlanContainsRevitalizationObjective coveredTerritory : Prop) : Prop :=
  Provisions271To315.FrenchArchiveRevitalizationProgramAvailable
    (revitalizationEnactmentEffectiveDate ≤ date) municipalBylaw
    urbanPlanContainsRevitalizationObjective coveredTerritory

/-- The duration input counts whole months, rounded upward for any partial month.
The grant may be in the form of a tax credit. -/
def revitalizationProgramAssistance87 (programAuthority programProvidesForAssistance
    purposeProvidedInProgram : Prop) (durationMonths : Nat) : Prop :=
  programAuthority ∧ programProvidesForAssistance ∧ purposeProvidedInProgram ∧ durationMonths ≤ 120

end QuebecLaw.LandUsePlanning.RevitalizationEnactment
