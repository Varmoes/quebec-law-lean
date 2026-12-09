namespace QuebecLaw.AdministrativeLabourTribunal.ScheduleJurisdiction

/-- A reference to a whole section or a designated part in Schedule I. -/
structure ProceedingReference where
  instrument : String
  sectionLabel : String
  part : List String := []
  deriving DecidableEq

/-- The numbered groups retain the schedule's original identifiers.
Repealed paragraphs 15, 25 and 27 have no entries. -/
def scheduleProceedings : List (Nat × List ProceedingReference) :=
  [(1, [⟨"C-11", "47.2", []⟩]),
   (2, [⟨"C-19", "72", ["2"]⟩]),
   (3, [⟨"C-27.1", "267.0.2", ["2"]⟩, ⟨"C-27.1", "678.0.2.6", ["3"]⟩]),
   (4, [⟨"C-35", "48", ["g", "4"]⟩]),
   (5, [⟨"C-37.01", "73", ["2"]⟩]),
   (6, [⟨"C-37.02", "64", ["2"]⟩]),
   (7, [⟨"D-2", "30.1", ["1"]⟩]),
   (8, [⟨"E-2.2", "88.1", ["2"]⟩, ⟨"E-2.2", "356", ["1"]⟩]),
   (9, [⟨"E-2.3", "205", []⟩]),
   (10, [⟨"E-3.3", "144", ["2"]⟩, ⟨"E-3.3", "255", ["1"]⟩]),
   (11, ["104", "105", "106", "107", "110", "112", "121"].map
      (fun sectionLabel => ⟨"E-12.001", sectionLabel, []⟩) ++
      [⟨"E-12.001", "109", ["2"]⟩, ⟨"E-12.001", "111", ["3"]⟩]),
   (12, [⟨"F-1.1", "17.1", []⟩]),
   (13, [⟨"F-2.1", "20", []⟩, ⟨"F-2.1", "200", ["2"]⟩]),
   (14, [⟨"F-3.1.1", "65", ["2"]⟩, ⟨"F-3.1.1", "66", ["4"]⟩, ⟨"F-3.1.1", "67", ["3"]⟩]),
   (16, ["86.1", "92.8", "121.5", "123.4", "123.9", "123.12", "126"].map
      (fun sectionLabel => ⟨"N-1.1", sectionLabel, []⟩)),
   (17, ["176.1", "176.6", "176.7", "176.11"].map (fun sectionLabel => ⟨"O-9", sectionLabel, []⟩)),
   (18, [⟨"P-27.1", "19", []⟩]),
   (19, ["7", "8", "21", "24", "27", "29", "55", "104"].map
      (fun sectionLabel => ⟨"R-24.0.1", sectionLabel, []⟩)),
   (20, ["9", "10", "23", "26", "29", "31", "54", "127"].map
      (fun sectionLabel => ⟨"R-24.0.2", sectionLabel, []⟩)),
   (21, [⟨"S-2.4", "88", ["2"]⟩]),
   (22, [⟨"S-3.4", "154", ["2"]⟩]),
   (23, [⟨"S-6.2", "43", ["3"]⟩]),
   (24, [⟨"S-30.01", "73", ["2"]⟩]),
   (26, ["12", "20", "22", "42.5", "56", "57", "58", "59.1"].map
      (fun sectionLabel => ⟨"S-32.1", sectionLabel, []⟩)),
   (28, ["10", "17", "32", "76"].map (fun sectionLabel => ⟨"U-0.1", sectionLabel, []⟩) ++
      [⟨"U-0.1", "23", ["2"]⟩, ⟨"U-0.1", "82", ["2"]⟩]),
   (29, [⟨"2002, c. 68", "57", ["6"]⟩]),
   (30, [⟨"2013, c. 2", "75", []⟩]),
   (31, [⟨"A-33.3", "122", []⟩]),
   (32, [⟨"R-25.01", "86", []⟩]),
   (33, [⟨"P-39.3", "23", []⟩, ⟨"P-39.3", "28", []⟩]),
   (34, [⟨"P-33.01", "12", []⟩, ⟨"P-33.01", "14", []⟩])]

/-- Exact reference lookup. A whole-section entry also covers a specified part. -/
def inSchedule (reference : ProceedingReference) : Bool :=
  scheduleProceedings.any fun (_, references) =>
    references.any fun listed => listed.instrument == reference.instrument &&
      listed.sectionLabel == reference.sectionLabel && listed.part.isPrefixOf reference.part

/-- Labour Code matters outside Division V.1 are additional to the listed proceedings. -/
def proceedingUnderScheduleText (arisesFromLabourCode withinDivisionV_1 : Bool)
    (reference : ProceedingReference) : Bool :=
  (arisesFromLabourCode && !withinDivisionV_1) || inSchedule reference

end QuebecLaw.AdministrativeLabourTribunal.ScheduleJurisdiction
