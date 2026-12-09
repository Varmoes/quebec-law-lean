namespace QuebecLaw.CourtsOfJustice.SuperiorCourtSittingsAndOfficers

/-- Section 51. Alternate Superior Court venue established by government order. -/
def alternateVenueByOrder
    (governmentOrderInEffect specifiesTerritoryPlaceAndBuilding qualifyingSameOrConcurrentDistrictLocation : Prop)
    (municipalityProvidedSuitableBuilding : Prop) : Prop :=
  governmentOrderInEffect ∧ specifiesTerritoryPlaceAndBuilding ∧ qualifyingSameOrConcurrentDistrictLocation ∧ municipalityProvidedSuitableBuilding

/-- Section 52. District chief-place or another authorized location. -/
def ordinarySittingVenue
    (chiefPlaceOfJudicialDistrict fixedByCompetentAuthority : Prop) : Prop :=
  chiefPlaceOfJudicialDistrict ∨ fixedByCompetentAuthority

/-- Section 53. Working-day terms subject to CCP article 82. -/
def termDay
    (workingDay barredByArticle82 : Prop) : Prop :=
  workingDay ∧ ¬ barredByArticle82

/-- Section 54. Persons prohibited from practising as advocates in Québec while holding or practising in the office. -/
def prohibitionOnPractisingAsAdvocate
    (superiorCourtSheriffOrClerkInOffice deputyPerformingOfficeDuties : Prop) : Prop :=
  superiorCourtSheriffOrClerkInOffice ∨ deputyPerformingOfficeDuties

/-- Section 55. Appointment under S-2. -/
def deputyClerkAppointment
    (appointedUnderS2SectionsOneAndFollowing : Prop) : Prop :=
  appointedUnderS2SectionsOneAndFollowing

/-- Section 56. Official deputy sheriff acts and returns received and valid in Québec courts. -/
def officialDeputySheriffAct
    (actOrReturnInOfficialCapacity : Prop) : Prop :=
  actOrReturnInOfficialCapacity

/-- Section 58. Assignment by ministerial order and residence. -/
def islandsDeputySheriffAppointment
    (appointedByMinisterOfJusticeOrder residesInIlesDeLaMadeleine : Prop) : Prop :=
  appointedByMinisterOfJusticeOrder ∧ residesInIlesDeLaMadeleine

/-- Section 59. Territorial and subject-matter limits of sheriff powers for the islands deputy. -/
def islandsDeputySheriffCriminalPower
    (isSection58Deputy criminalMatter concernsIslands : Prop)
    (gaspeDistrictTransferOrOtherJusticeMatter : Prop) : Prop :=
  isSection58Deputy ∧ criminalMatter ∧ (concernsIslands ∨ gaspeDistrictTransferOrOtherJusticeMatter)

end QuebecLaw.CourtsOfJustice.SuperiorCourtSittingsAndOfficers
