namespace QuebecLaw.MunicipalCode.Provisions091To135

/-- C-27.1, art. 79. Council representation and exercise of powers through the council and its officers. -/
def municipalCouncilRepresentsUnderCode (municipalityGovernedByCode : Prop) : Prop :=
  municipalityGovernedByCode

/-- C-27.1, art. 82. Committee report signature and regular sitting adoption. -/
def committeeReportEffectiveGate (signedByChair signedByMemberMajority adoptedAtRegularCouncilSitting : Prop) : Prop :=
  (signedByChair ∨ signedByMemberMajority) ∧ adoptedAtRegularCouncilSitting

/-- C-27.1, art. 82.1. Attendance-based remuneration bylaw for eligible non-councillors. -/
def committeeRemunerationBylawAvailable (lawAllowsNonCouncilMembers attendanceBasedRemuneration : Prop) : Prop :=
  lawAllowsNonCouncilMembers ∧ attendanceBasedRemuneration

/-- C-27.1, art. 83. Council in session must pass bylaws, resolutions and other enactments. -/
def municipalEnactmentPassageComplies (passedByCouncilInSession : Prop) : Prop :=
  passedByCouncilInSession

/-- C-27.1, art. 84. Historic repeal power for enactments under superseded powers. -/
def legacyEnactmentRepealAvailable (underPreNovember1916Authority councilNoLongerHoldsPower : Prop) : Prop :=
  underPreNovember1916Authority ∧ councilNoLongerHoldsPower

/-- C-27.1, art. 85. Appearance personally or through representative independent of a power of attorney. -/
def rightToAppearBeforeCouncilOrCommittee (entitledToBeHeard appearsPersonally representativeActsOnBehalf : Prop) : Prop :=
  entitledToBeHeard ∧ (appearsPersonally ∨ representativeActsOnBehalf)

/-- C-27.1, art. 86. Resident witness summons on pending matter. -/
def municipalCouncilSummonsAvailable (matterPending summonedPersonResidesInMunicipality : Prop) : Prop :=
  matterPending ∧ summonedPersonResidesInMunicipality

/-- C-27.1, art. 87. Default fine conditions. -/
def municipalSummonsDefaultFineGate (validSummons failedToAppear justCause reasonableTravelAndDailyCompensationPaidOrOffered : Prop) : Prop :=
  validSummons ∧ failedToAppear ∧ ¬ justCause ∧ reasonableTravelAndDailyCompensationPaidOrOffered

/-- C-27.1, art. 88. Public notice procedure for council instruments requiring publication. -/
def municipalDocumentPublicationMethodComplies (publicationRequired publishedAsPublicNotice : Prop) : Prop :=
  publicationRequired → publishedAsPublicNotice

end QuebecLaw.MunicipalCode.Provisions091To135
