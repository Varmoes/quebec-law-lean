namespace QuebecLaw.JamesBayDevelopment.Provisions064To083

def existingCommunityRightsPreserved43 (existingRight heldByIndigenousCommunityLivingInTerritory :
    Prop) : Prop :=
  existingRight ∧ heldByIndigenousCommunityLivingInTerritory

def companiesActProvisionExcluded43_1 (appliedToSociete : Prop) (sectionNumber : Nat) : Prop :=
  appliedToSociete ∧ ((159 ≤ sectionNumber ∧ sectionNumber ≤ 162) ∨ sectionNumber = 188)

def responsibleMinister44 (premier designatedByPremier : Prop) : Prop :=
  premier ∨ designatedByPremier

inductive ArchivedMinisterDesignation44 where
  | naturalResourcesAndForests
  deriving DecidableEq

/-- The publisher's note identifies the Premier's order of 20 October 2022.
Use a verified designation for the relevant date when applying section 44. -/
def ministerInArchivedNote44 : ArchivedMinisterDesignation44 := .naturalResourcesAndForests

end QuebecLaw.JamesBayDevelopment.Provisions064To083
