namespace QuebecLaw.HistoricalExpropriation.Schedules

/-- Schedule I, item 1. Count the days from receipt under the applicable calendar rules. -/
def lesseeDisclosureComplies (formerRegimeApplies writtenToExpropriatingParty
    identificationAndLeaseDetailsComplete : Prop) (daysFromReceipt : Nat) : Prop :=
  formerRegimeApplies ∧ writtenToExpropriatingParty ∧
    identificationAndLeaseDetailsComplete ∧ daysFromReceipt ≤ 15

/-- Schedule I, items 2 and 3. The procedure distinguishes present occupants
    without a lease from people newly seeking to occupy the premises. -/
def occupantDisclosuresComply (formerRegimeApplies occupantDetailsAndTermsSupplied
    newLesseeAndOccupantWarned : Prop) : Prop :=
  formerRegimeApplies ∧ occupantDetailsAndTermsSupplied ∧ newLesseeAndOccupantWarned

/-- Schedule II, items 3 and 4. The requested period and the urgency condition
    must be established for the court to grant the extension. -/
def possessionExtensionConditions (formerRegimeApplies applicationToSuperiorCourt
    seriousReasons urgentDelayWouldCauseSeriousPrejudice : Prop)
    (daysFromReceipt requestedMonths : Nat) : Prop :=
  formerRegimeApplies ∧ applicationToSuperiorCourt ∧ seriousReasons ∧ daysFromReceipt ≤ 15 ∧
    ¬ urgentDelayWouldCauseSeriousPrejudice ∧ requestedMonths ≤ 6

/-- The 1977 predecessor repeal concerns S.Q. 1973, c. 38, not the later repeal of E-24. -/
def december1977Exception (sectionNumber : Nat) : Prop :=
  sectionNumber = 89 ∨ sectionNumber = 90 ∨ sectionNumber = 93 ∨
    (132 ≤ sectionNumber ∧ sectionNumber ≤ 136) ∨
    (139 ≤ sectionNumber ∧ sectionNumber ≤ 141) ∨
    (143 ≤ sectionNumber ∧ sectionNumber ≤ 151) ∨ sectionNumber = 153

def december1977VersionRepealed (revisedChapterCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  revisedChapterCommenced ∧ sectionInVersion ∧ ¬ december1977Exception sectionNumber

def november1980VersionRepealed (chapterUpdateCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  chapterUpdateCommenced ∧ sectionInVersion ∧ 139 ≤ sectionNumber ∧ sectionNumber ≤ 141

def january1984VersionRepealed (chapterUpdateCommenced sectionInVersion : Prop)
    (sectionNumber : Nat) : Prop :=
  chapterUpdateCommenced ∧ sectionInVersion ∧ (sectionNumber = 89 ∨ sectionNumber = 90)

end QuebecLaw.HistoricalExpropriation.Schedules
