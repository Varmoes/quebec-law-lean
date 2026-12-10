namespace QuebecLaw.MunicipalAffairsMinistry.Schedules

/-- Municipal bodies as named in Schedule A. Names are archive labels. -/
def scheduleAMunicipalBodies : List String :=
  ["Communauté métropolitaine de Montréal",
   "Ville de Bellefeuille",
   "Canton de Gore",
   "Ville de Lafontaine",
   "Village de Lavaltrie",
   "Municipalité de Notre-Dame-de-Bonsecours",
   "Ville de Saint-Antoine",
   "Paroisse de Saint-Antoine-de-Lavaltrie",
   "Paroisse de Saint-Colomban",
   "Ville de Saint-Jérôme",
   "Municipalité de Saint-Placide"]

def isScheduleABody (archiveName : String) : Prop :=
  archiveName ∈ scheduleAMunicipalBodies

/-- The exact paragraph refers to S.Q. 1984, c. 40 as in force on March 1, 1985. -/
def predecessorVersionDate : Nat := 19850301

/-- For a verified predecessor section, consolidation triggers repeal with a s. 35 exception. -/
def predecessorSectionRepealed (sectionNumber : Nat) (revisedChapterM22_1InForce : Prop) : Prop :=
  revisedChapterM22_1InForce ∧ sectionNumber ≠ 35

end QuebecLaw.MunicipalAffairsMinistry.Schedules
