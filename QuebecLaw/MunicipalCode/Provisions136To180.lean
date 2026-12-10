namespace QuebecLaw.MunicipalCode.Provisions136To180

/-- C-27.1, s. 89. -/
def MunicipalFilingReceipt89
    (municipalDocument depositedAtMunicipalOfficeOrFiledBeforeCouncil : Prop) : Prop :=
  municipalDocument ∧ depositedAtMunicipalOfficeOrFiledBeforeCouncil

/-- C-27.1, s. 90. -/
def ReturnOfExhibit90
    (requestByProducer receiptTendered documentFiledAsExhibit purposeServed : Prop) : Prop :=
  requestByProducer ∧ receiptTendered ∧ documentFiledAsExhibit ∧ purposeServed

/-- C-27.1, s. 91. -/
def MunicipalOffice91
    (occupiedByClerkTreasurerInOfficialCapacity inOwnTerritory article92Exception : Prop) : Prop :=
  occupiedByClerkTreasurerInOfficialCapacity ∧ (inOwnTerritory ∨ article92Exception)

/-- C-27.1, s. 92. -/
def NearbyOffice92
    (municipalOrMunicipalStaffOffice locatedInProximateLocalMunicipalTerritory : Prop) : Prop :=
  municipalOrMunicipalStaffOffice ∧ locatedInProximateLocalMunicipalTerritory

/-- C-27.1, s. 107. -/
def ProtectedVoteOrAct107
    (voteOrActByUnlawfulCouncilMember affectedPersonsActedInGoodFaith soleGroundIsIllegalExercise : Prop) : Prop :=
  voteOrActByUnlawfulCouncilMember ∧ affectedPersonsActedInGoodFaith ∧ soleGroundIsIllegalExercise

/-- C-27.1, s. 108. -/
def UnqualifiedVotingFine108
    (memberKnowsNotQualified votesAtCouncilOrCommitteeSitting : Prop) (finePerVoteCents : Nat) : Prop :=
  memberKnowsNotQualified ∧ votesAtCouncilOrCommitteeSitting ∧ finePerVoteCents ≤ 10000

/-- C-27.1, s. 116. -/
def ActingMayorPowers116
    (councillorAppointedActingMayorByCouncil mayorAbsent mayoralOfficeVacant : Prop) : Prop :=
  councillorAppointedActingMayorByCouncil ∧ (mayorAbsent ∨ mayoralOfficeVacant)

/-- C-27.1, s. 123. -/
def ExecutiveCommitteeQuorum123 (membersPresent totalMembers : Nat) : Prop :=
  membersPresent ≤ totalMembers ∧ totalMembers < 2 * membersPresent

/-- C-27.1, s. 124. -/
def ContractAwardDelegation124
    (powerExercisableByResolution delegationByBylaw : Prop) (contractValueCents section29ThresholdCents : Nat) : Prop :=
  powerExercisableByResolution ∧
    delegationByBylaw ∧ 3 * contractValueCents < section29ThresholdCents

/-- C-27.1, s. 124 bars delegation of appointment and salary setting for a non-employee
post within the meaning of the Labour Code. -/
def NonemployeePostDelegationBar124 (appointmentOrSalarySetting
    holderNotEmployeeUnderLabourCode : Prop) : Prop :=
  appointmentOrSalarySetting ∧ holderNotEmployeeUnderLabourCode

/-- C-27.1, s. 125. -/
def DelegatedPowersWithdrawn125 (councilBylaw withdrawsPowersDelegatedUnder124 : Prop) : Prop :=
  councilBylaw ∧ withdrawsPowersDelegatedUnder124

/-- C-27.1, s. 126. -/
def SubstituteSecretary126
    (clerkTreasurerUnableOrRefuses councilAppointsCompetentPerson councilFixesSalary : Prop) : Prop :=
  clerkTreasurerUnableOrRefuses ∧ councilAppointsCompetentPerson ∧ councilFixesSalary

/-- C-27.1, s. 127. -/
def CouncilProcedureApplies127
    (committeeExercisingDelegatedPower ruleAppliesToCouncil compatibleWithSection : Prop) : Prop :=
  committeeExercisingDelegatedPower ∧ ruleAppliesToCouncil ∧ compatibleWithSection

/-- C-27.1, s. 127.1. -/
def LocalMunicipalityDeemedRCM127_1
    (localMunicipality outsideRegionalCountyMunicipality forThisSectionOrSectionIV : Prop) : Prop :=
  localMunicipality ∧ outsideRegionalCountyMunicipality ∧ forThisSectionOrSectionIV

/-- C-27.1, s. 128. -/
def RegionalDelegateCount128 (delegateCount : Nat) : Prop :=
  delegateCount = 3

/-- C-27.1, s. 129. -/
def CoreCityDelegate129 (includesCoreCity wardenIsCoreCityMayor coreCityWaived : Prop) : Prop :=
  includesCoreCity ∧ ¬ wardenIsCoreCityMayor ∧ ¬ coreCityWaived

/-- C-27.1, s. 130. -/
def DelegateReplacementAtFirstSitting130
    (delegateDied unableOrRefusedForTwoConsecutiveMonths replacementAtFirstFollowingSitting : Prop) : Prop :=
  (delegateDied ∨ unableOrRefusedForTwoConsecutiveMonths) ∧ replacementAtFirstFollowingSitting

/-- C-27.1, s. 131. -/
def AlternateDelegateActs131 (appointedByCouncilFromAmongMembers principalUnableToAct : Prop) : Prop :=
  appointedByCouncilFromAmongMembers ∧ principalUnableToAct

/-- C-27.1, s. 132. -/
def BoardDelegate132
    (representsRegionalCountyMunicipality inhabitantsInterested workOrMatterUnderMunicipalJurisdiction : Prop) : Prop :=
  representsRegionalCountyMunicipality ∧
    inhabitantsInterested ∧ workOrMatterUnderMunicipalJurisdiction

end QuebecLaw.MunicipalCode.Provisions136To180
