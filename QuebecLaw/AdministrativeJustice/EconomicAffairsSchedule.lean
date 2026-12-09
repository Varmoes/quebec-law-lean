namespace QuebecLaw.AdministrativeJustice.EconomicAffairsSchedule

structure ListedProceeding where
  scheduleItem : String
  statuteChapter : Option String
  sourceSection : String
  sourceParagraph : Option String
  deriving DecidableEq, Repr

/-- J-3, Schedule IV. This table records the archived jurisdiction citations.
Item 35 identifies the Act by title and gives no chapter number. -/
def listedProceedings : List ListedProceeding := [
  ⟨"1", some "A-10", "13.2", none⟩,
  ⟨"1.1", some "A-20.2", "48", none⟩,
  ⟨"2", some "A-23.001", "45", none⟩,
  ⟨"4.0.0.1", some "B-3.1", "34", none⟩,
  ⟨"4.0.1", some "B-7.1", "17", none⟩,
  ⟨"4.1", some "C-11", "181", none⟩,
  ⟨"4.1", some "C-11", "204.30", none⟩,
  ⟨"5", some "C-18.1", "154", none⟩,
  ⟨"6", some "C-24.2", "560", some "2"⟩,
  ⟨"6.1", some "C-65.1", "27.27", none⟩,
  ⟨"7", some "S-31.1", "485", none⟩,
  ⟨"7.1", some "C-67.3", "25.1", none⟩,
  ⟨"7.2", some "C-73.2", "123.11", none⟩,
  ⟨"8", some "D-8.1", "26", none⟩,
  ⟨"8.1", some "E-12.000001", "65.10", none⟩,
  ⟨"9", some "H-1.01", "17", none⟩,
  ⟨"11", some "M-5", "26", none⟩,
  ⟨"12", some "M-12.1", "22", none⟩,
  ⟨"13", some "M-14", "36.0.8", none⟩,
  ⟨"13.0.1", some "M-31.2", "5.2", none⟩,
  ⟨"13.1", some "M-35.1", "191.1", none⟩,
  ⟨"14", some "P-9.01", "21", none⟩,
  ⟨"14.1", some "P-28", "51.1", none⟩,
  ⟨"15", some "P-29", "17", none⟩,
  ⟨"16", some "P-40.1", "339", none⟩,
  ⟨"17", some "P-42", "55.35", none⟩,
  ⟨"17.1", some "P-44.1", "139", none⟩,
  ⟨"18", some "F-3.2.0.1.1", "35", none⟩,
  ⟨"19", some "R-2.2", "36", none⟩,
  ⟨"19.1", some "R-6.1", "40.1", none⟩,
  ⟨"20.1", some "R-15.1", "243", none⟩,
  ⟨"20.2", some "R-17", "22.3", none⟩,
  ⟨"20.2.1", some "R-17.0.1", "112", none⟩,
  ⟨"20.3", some "C-8.2.1", "13", none⟩,
  ⟨"21", some "S-3.1", "53.1", none⟩,
  ⟨"22", some "S-13", "36", none⟩,
  ⟨"22.1", some "S-23", "5.7", none⟩,
  ⟨"22.2", some "S-27", "18", none⟩,
  ⟨"24", some "T-11.01", "22", none⟩,
  ⟨"24.1", some "T-11.2", "208", none⟩,
  ⟨"25", some "T-12", "51", none⟩,
  ⟨"28", some "D-8.3", "23.1", none⟩,
  ⟨"29", some "P-30.3", "38", none⟩,
  ⟨"31", some "S-3.5", "37", none⟩,
  ⟨"32", some "M-11.5", "34", none⟩,
  ⟨"33", some "P-30.1.1", "9", some "2"⟩,
  ⟨"34", some "V-1.3", "20", none⟩,
  ⟨"35", none, "108", none⟩
]

/-- Repealed Schedule IV paragraph labels in both archived editions. -/
def repealedItems : List String := ["3", "4", "9.1", "10", "15.1", "15.2", "20", "23", "26", "27", "30"]

/-- Application depends on the correct source provision and the independently
verified version and conditions of the proceeding under that enactment. -/
def ListedProceeding.withinEconomicAffairsJurisdiction (proceeding : ListedProceeding)
    (governingVersionVerified sourceEnactmentAndConditionsEstablished : Prop) : Prop :=
  proceeding ∈ listedProceedings ∧ governingVersionVerified ∧
    sourceEnactmentAndConditionsEstablished

end QuebecLaw.AdministrativeJustice.EconomicAffairsSchedule
