namespace QuebecLaw.JamesBayDevelopment.Provisions001To021

def statutoryCompanyName : String := "Société de développement de la Baie James"

private def bylawCommencementMatches (approvalDay effectiveDay : Nat)
    (governmentSetLaterDay : Option Nat) : Prop :=
  match governmentSetLaterDay with
  | none => effectiveDay = approvalDay
  | some day => approvalDay < day ∧ effectiveDay = day


/-- Section 1. Name and legal form of the statutory joint stock company. -/
def companyConstitutedUnderAct
    (constitutedUnderStatutoryName asJointStockCompany : Prop) : Prop :=
  constitutedUnderStatutoryName ∧ asJointStockCompany

/-- Section 2. Head office must be in the scheduled territory, selected by Government and gazetted. -/
def headOfficeLocationCompliant
    (withinScheduledTerritory governmentSelectedLocation noticePublishedInGazette : Prop) : Prop :=
  withinScheduledTerritory ∧ governmentSelectedLocation ∧ noticePublishedInGazette

/-- Section 3. Own-name acts bind the Société alone, and State-domain assets may answer for its obligations. -/
def companyAloneBoundWhenActingInOwnName
    (actsInOwnName : Prop) : Prop :=
  actsInOwnName

/-- Section 4. Resource and economic development mission, hydroelectric exclusion and municipal jurisdiction limitation for territorial development. -/
def resourceProjectWithinMission
    (withinTerritory compatibleWithSustainableDevelopment furthersEconomicOrNaturalResourceDevelopment withinHydroQuebecHydroelectricMandate : Prop) : Prop :=
  withinTerritory ∧ compatibleWithSustainableDevelopment ∧ furthersEconomicOrNaturalResourceDevelopment ∧ ¬ withinHydroQuebecHydroelectricMandate

/-- Section 4.1. Duty to promote coordination across both sectors. -/
def coordinationDutyCompliant
    (pursuingMission promotesCoordinationWithPublicAndPrivateActors : Prop) : Prop :=
  pursuingMission → promotesCoordinationWithPublicAndPrivateActors

/-- Section 4.2. Government mandate within objects and financing condition, with separate territorial proposal routes. -/
def mandateWithinPower
    (governmentOrGovernmentEntityEntrusted relatesToCompanyObjects mandatorBearsSomeOrAllCost : Prop) : Prop :=
  governmentOrGovernmentEntityEntrusted ∧ relatesToCompanyObjects ∧ mandatorBearsSomeOrAllCost

/-- Section 4.3. Ministerial directive approval and binding force, plus tabling deadline helper. -/
def directiveBinding
    (withinMinisterResponsibilities concernsObjectivesOrGeneralPolicy approvedByGovernmentBeforeIssue : Prop) : Prop :=
  withinMinisterResponsibilities ∧ concernsObjectivesOrGeneralPolicy ∧ approvedByGovernmentBeforeIssue

/-- Section 4.3.1. Cree Nation Government proposals for Category II and Regional Government proposals for Category III. -/
def draftDirectiveProposalAllowed
    (withinTerritory creeNationGovernment categoryII regionalGovernment categoryIII concernsObjectivesOrPolicy : Prop) : Prop :=
  withinTerritory ∧ concernsObjectivesOrPolicy ∧ ((creeNationGovernment ∧ categoryII) ∨ (regionalGovernment ∧ categoryIII))

/-- Section 5. Agreements with covered non-Québec governments, departments, organizations or agencies, subject to law. -/
def externalAgreementWithinPower
    (coveredForeignOrOtherGovernmentEntityOrInternationalOrganization compliesWithLaw : Prop) : Prop :=
  coveredForeignOrOtherGovernmentEntityOrInternationalOrganization ∧ compliesWithLaw

/-- Section 6. Expropriation for public works in territory subject to section 7. -/
def publicWorksExpropriationWithinPower
    (pursuesMission forPublicWorks forCompanyOrSubsidiary coveredRightInTerritory section7Compliant : Prop) : Prop :=
  pursuesMission ∧ forPublicWorks ∧ forCompanyOrSubsidiary ∧ coveredRightInTerritory ∧ section7Compliant

/-- Section 7. Government authorization for listed transactions subject to exceptions and intra-group exclusion. -/
def governmentAuthorizationRequired
    (transactionInEnumeratedClass governmentExceptionConditionsMet intraGroupOperation : Prop) : Prop :=
  transactionInEnumeratedClass ∧ ¬ governmentExceptionConditionsMet ∧ ¬ intraGroupOperation

/-- Section 7.1. Strictly above 50 percent of relevant rights or interests, or power to appoint or elect board majority. -/
def subsidiaryThresholdMet
    (companyCanElectOrAppointBoardMajority : Prop) (controlledUnits allIssuedVotingRightsOrPartnershipInterests : Nat) : Prop :=
  companyCanElectOrAppointBoardMajority ∨ (controlledUnits ≤ allIssuedVotingRightsOrPartnershipInterests ∧ allIssuedVotingRightsOrPartnershipInterests < 2 * controlledUnits)

/-- Section 7.2. Government approval and commencement; shareholder ratification is unnecessary. -/
def internalBylawEffectiveOn
    (governmentApproved : Prop) (approvalDay effectiveDay : Nat) (governmentSetLaterDay : Option Nat) : Prop :=
  governmentApproved ∧ bylawCommencementMatches approvalDay effectiveDay governmentSetLaterDay

/-- Section 7.3. Staffing plan and employment conditions subject to government and collective agreement rules. -/
def personnelConditionsCompliant
    (staffAppointedUnderCompanyPlan remunerationAndTermsConformToGovernmentConditions compliesWithApplicableCollectiveAgreement : Prop) : Prop :=
  staffAppointedUnderCompanyPlan ∧ remunerationAndTermsConformToGovernmentConditions ∧ compliesWithApplicableCollectiveAgreement

/-- Section 8. Seven members, including CEO and Cree recommendations for three members and CEO. -/
def corporateBoardCompositionCompliant
    (appointedByGovernment includesChiefExecutive consideredCreeRecommendationsForThreeAndChiefExecutive : Prop) (memberCount : Nat) : Prop :=
  appointedByGovernment ∧ includesChiefExecutive ∧ consideredCreeRecommendationsForThreeAndChiefExecutive ∧ memberCount = 7

/-- Section 9. Government designates chair and vice-chair from non-CEO directors. -/
def boardLeadershipDesignationCompliant
    (governmentDesignated chairAndViceChairAreBoardMembers neitherIsChiefExecutive : Prop) : Prop :=
  governmentDesignated ∧ chairAndViceChairAreBoardMembers ∧ neitherIsChiefExecutive

/-- Section 10. Vice-chair substitutes on absence or inability. -/
def viceChairExercisesChairFunctions
    (chairAbsentOrUnable : Prop) : Prop :=
  chairAbsentOrUnable

/-- Section 11. Five-year CEO cap, three-year director cap and holdover until replacement or reappointment. -/
def directorshipTermWithinLimit
    (isChiefExecutive : Prop) (termYears : Nat) : Prop :=
  (isChiefExecutive → termYears ≤ 5) ∧ (¬ isChiefExecutive → termYears ≤ 3)

/-- Section 12. Non-CEO vacancy filled for the unexpired term; by-law absence threshold helper. -/
def vacancyReplacementTermCompliant
    (nonChiefExecutiveVacancy : Prop) (remainingTerm replacementTerm : Nat) : Prop :=
  nonChiefExecutiveVacancy → replacementTerm = remainingTerm

/-- Section 13. Director remuneration exception, distinct from government-set CEO conditions and expenses. -/
def otherDirectorPayAllowed
    (governmentCase conditionsAndExtentMet : Prop) : Prop :=
  governmentCase ∧ conditionsAndExtentMet

/-- Section 14. Majority quorum with CEO condition; voting and casting vote helpers. -/
def boardQuorum
    (chiefExecutivePresent chiefExecutiveAbsentOrUnable : Prop) (present boardMembers : Nat) : Prop :=
  present ≤ boardMembers ∧ boardMembers < 2 * present ∧ (chiefExecutivePresent ∨ chiefExecutiveAbsentOrUnable)

/-- Section 3. State-domain classification does not preclude recourse for the Société's debts. -/
def companyObligationMayBeEnforcedAgainstCompanyProperty (companyProperty
    obligationOfCompany : Prop) : Prop :=
  companyProperty ∧ obligationOfCompany

/-- Section 4. Territorial development remains subject to municipal planning jurisdiction. -/
def territorialDevelopmentWithinMission (withinTerritory respectsMunicipalPlanningJurisdiction :
    Prop) : Prop :=
  withinTerritory ∧ respectsMunicipalPlanningJurisdiction

/-- Section 4.2. A proposal concerns the territorially corresponding land class. -/
def mandateProposalWithinPower (withinTerritory relatesToCompanyObjects creeNationGovernment
    categoryII regionalGovernment categoryIII : Prop) : Prop :=
  withinTerritory ∧ relatesToCompanyObjects ∧
    ((creeNationGovernment ∧ categoryII) ∨ (regionalGovernment ∧ categoryIII))

/-- Section 4.3. The elapsed interval runs from approval or resumption as applicable. -/
def directiveTabledTimely (tabledInNationalAssembly : Prop) (elapsedDays : Nat) : Prop :=
  tabledInNationalAssembly ∧ elapsedDays ≤ 15

/-- Section 11. Expiry alone does not end service as a board member. -/
def directorContinuesAfterTerm (termExpired replacedOrReappointed : Prop) : Prop :=
  termExpired ∧ ¬ replacedOrReappointed

/-- Section 12. Absence constitutes a vacancy in the cases specified by internal by-law. -/
def bylawAbsenceConstitutesVacancy (specifiedNumberOfAbsencesReached specifiedCircumstances :
    Prop) : Prop :=
  specifiedNumberOfAbsencesReached ∧ specifiedCircumstances

/-- Section 14. Majority of votes expressed by members present in the French edition. -/
def boardDecisionHasOrdinaryMajority (votesFor votesCast : Nat) : Prop :=
  votesFor ≤ votesCast ∧ votesCast < 2 * votesFor

/-- Section 14. The presiding person has a casting vote when the vote is tied. -/
def boardCastingVoteAvailable (presidingPerson tiedVote : Prop) : Prop :=
  presidingPerson ∧ tiedVote

end QuebecLaw.JamesBayDevelopment.Provisions001To021
