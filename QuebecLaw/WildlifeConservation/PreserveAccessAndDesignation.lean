namespace QuebecLaw.WildlifeConservation.PreserveAccessAndDesignation

/-- R.42, section 1. Geographic membership is established under r.41. -/
def IleLavalRegulationApplies (verifiedApplicableVersion inIleLavalPreserve : Prop) : Prop :=
  verifiedApplicableVersion ∧ inIleLavalPreserve

/-- R.42, section 2. Staying is distinct from the limited access in section 3. -/
def IleLavalStayProhibited (applicable stayingInPreserve : Prop) : Prop :=
  applicable ∧ stayingInPreserve

/-- R.42, section 3. Month and day use the ordered MMDD representation. -/
def IleLavalSeasonalAccessAvailable
    (applicable performingListedOfficialDuties accompaniedByDomesticAnimal usingDesignatedWay :
      Prop) (monthDay : Nat) : Prop :=
  applicable ∧ 0415 ≤ monthDay ∧ monthDay ≤ 0815 ∧
    (performingListedOfficialDuties ∨ (¬ accompaniedByDomesticAnimal ∧ usingDesignatedWay))

/-- R.42, section 4. The regulation prohibits lighting a campfire within the preserve. -/
def IleLavalCampfireProhibited (applicable lightingCampfire : Prop) : Prop :=
  applicable ∧ lightingCampfire

/-- R.42, section 5. The prohibition depends on the potential effect on the habitat. -/
def IleLavalHabitatActivityProhibited
    (applicable mayAlterBiologicalElement mayAlterPhysicalElement mayAlterChemicalElement :
      Prop) : Prop :=
  applicable ∧ (mayAlterBiologicalElement ∨ mayAlterPhysicalElement ∨ mayAlterChemicalElement)

/-- R.42, section 6. Offence provision covering contraventions of sections 2 through 5. -/
def IleLavalOffenceApplies (breach2 breach3 breach4 breach5 : Prop) : Prop :=
  breach2 ∨ breach3 ∨ breach4 ∨ breach5

structure ArchivedSchedulePlan where
  archiveDate : Nat
  frenchXmlId : Nat
  englishXmlId : Nat
  frenchAttachment : String
  englishAttachment : String
  deriving DecidableEq

/-- R.47, Schedule. Record the identified plan in each language edition. -/
def pointeDeLEstPlan : ArchivedSchedulePlan :=
  ⟨20120901, 83695, 83691, "C-61.1R47_FR_001_001.pdf", "C-61.1R47_EN_001_001.pdf"⟩

/-- R.49, Schedule. Record the identified plan in each language edition. -/
def pointeDuLacPlan : ArchivedSchedulePlan :=
  ⟨20120901, 3510, 3506, "C-61.1R49_FR_001_001.pdf", "C-61.1R49_EN_001_001.pdf"⟩

/-- R.47, section 1. The applicable schedule identifies the designated territory. -/
def PointeDeLEstPreserveEstablishedAt (verifiedApplicableVersion : Prop)
    (shownOnPlan : ArchivedSchedulePlan → Prop) : Prop :=
  verifiedApplicableVersion ∧ shownOnPlan pointeDeLEstPlan

/-- R.49, section 1. The applicable schedule identifies the designated territory. -/
def PointeDuLacPreserveEstablishedAt (verifiedApplicableVersion : Prop)
    (shownOnPlan : ArchivedSchedulePlan → Prop) : Prop :=
  verifiedApplicableVersion ∧ shownOnPlan pointeDuLacPlan

end QuebecLaw.WildlifeConservation.PreserveAccessAndDesignation
