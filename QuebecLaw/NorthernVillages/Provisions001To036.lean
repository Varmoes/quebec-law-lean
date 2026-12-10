namespace QuebecLaw.NorthernVillages.Provisions001To036


/-- Section 1. Scope covers municipalities erected under the Act and the Regional Government. -/
def actApplies
    (municipalityErectedUnderAct regionalGovernmentUnder239 : Prop) : Prop :=
  municipalityErectedUnderAct ∨ regionalGovernmentUnder239

/-- Section 2. Default statutory definition of a meeting. -/
def ordinaryMeaningOfRegionalMeeting
    (meetingOfRegionalCouncilOrExecutive ordinaryGeneralOrSpecial contraryContext : Prop) : Prop :=
  meetingOfRegionalCouncilOrExecutive ∧ ordinaryGeneralOrSpecial ∧ ¬ contraryContext

/-- Section 3. Municipal population fixed by government order based on the Institut estimate, with population order commencement helper. -/
def populationOrderCompliant
    (governmentOrder basedOnInstitutEstimate publishedInGazette : Prop) : Prop :=
  governmentOrder ∧ basedOnInstitutEstimate ∧ publishedInGazette

/-- Section 5. Mark and witness signature when a required signature cannot be given. -/
def substituteSignatureCompliant
    (signatureRequired signerCannotSign markAffixed witnessed witnessSigned : Prop) : Prop :=
  signatureRequired ∧ signerCannotSign → markAffixed ∧ witnessed ∧ witnessSigned

/-- Section 6. Intelligible provision unaffected by unnecessary words. -/
def surplusWordingDoesNotInvalidate
    (unnecessaryWords provisionSufficientlyIntelligible : Prop) : Prop :=
  unnecessaryWords ∧ provisionSufficientlyIntelligible

/-- Section 7. Harmless designation or capacity errors do not invalidate. -/
def designationDefectDoesNotInvalidate
    (coveredDesignationOrCapacityDefect causesSurprise causesInjustice : Prop) : Prop :=
  coveredDesignationOrCapacityDefect ∧ ¬ causesSurprise ∧ ¬ causesInjustice

/-- Section 8. Actual prejudice or express nullity threshold for omission-based claim or defence. -/
def omittedFormalityCanSupportChallenge
    (coveredFormalOmission actualPrejudice statuteMakesOmissionNullifying : Prop) : Prop :=
  coveredFormalOmission ∧ (actualPrejudice ∨ statuteMakesOmissionNullifying)

/-- Section 9. Oath administrator must be listed or otherwise authorized by law. -/
def oathAdministratorQualified
    (listedOfficialOrOtherwiseAuthorizedByLaw : Prop) : Prop :=
  listedOfficialOrOtherwiseAuthorizedByLaw

/-- Section 10. Requested authorized administrator must administer oath and issue free certificate. -/
def oathAdministrationCompliant
    (authorizedRequested administeredOath deliveredCertificateWithoutFee : Prop) : Prop :=
  authorizedRequested → administeredOath ∧ deliveredCertificateWithoutFee

/-- Section 11. Council resolution authorizes covered person to give sworn material on its behalf. -/
def municipalOrRegionalDepositionAuthorized
    (coveredCouncilMemberOrOfficer authorizedByCouncilResolution : Prop) : Prop :=
  coveredCouncilMemberOrOfficer ∧ authorizedByCouncilResolution

/-- Section 12. Default unqualified council reference is section 13 municipal council. -/
def councilMeansMunicipalCouncil
    (relevantPartUnqualifiedCouncilReference contraryContext : Prop) : Prop :=
  relevantPartUnqualifiedCouncilReference ∧ ¬ contraryContext

/-- Section 13. Government letters patent on ministerial recommendation following required consultation. -/
def villageErectionEligible
    (territoryWithinStatutoryTerritory lettersPatent ministerRecommended consultedInhabitants consultedRegionalGovernment : Prop) : Prop :=
  territoryWithinStatutoryTerritory ∧ lettersPatent ∧ ministerRecommended ∧ consultedInhabitants ∧ consultedRegionalGovernment

/-- Section 14. Mandatory content and Gazette publication as erection trigger. -/
def constitutiveLettersPatentCompliant
    (name territory firstElectionDateAndSecondElectionYear firstSittingPlace actDesignation applicableC19EnumerationWhereAppropriate : Prop) : Prop :=
  name ∧ territory ∧ firstElectionDateAndSecondElectionYear ∧ firstSittingPlace ∧ actDesignation ∧ applicableC19EnumerationWhereAppropriate

/-- Section 15. Supplementary letters patent route for annexing eligible adjoining territory. -/
def supplementaryAnnexationEligible
    (interestedPartyRequested existingMunicipality contiguousPartOfTerritory outsideAnyOtherMunicipality : Prop) : Prop :=
  interestedPartyRequested ∧ existingMunicipality ∧ contiguousPartOfTerritory ∧ outsideAnyOtherMunicipality

/-- Section 16. Public-interest municipal legal person formed by inhabitants and ratepayers; ordinary labels for French, Inuit and English. -/
def villageLegalPersonConstituent
    (inhabitantOfTerritory ratepayerInTerritory : Prop) : Prop :=
  inhabitantOfTerritory ∨ ratepayerInTerritory

/-- Section 17. Name change resolution and public notice, supplementary letters patent and signed publication. -/
def nameChangeMayTakeEffect
    (councilResolution secretaryTreasurerPublicNotice governmentIssuedSupplementaryLettersPatent publishedNoticeSignedByMayorAndSecretaryTreasurer : Prop) : Prop :=
  councilResolution ∧ secretaryTreasurerPublicNotice ∧ governmentIssuedSupplementaryLettersPatent ∧ publishedNoticeSignedByMayorAndSecretaryTreasurer

/-- Section 18. Monthly notice for property over 10,000 dollars outside auction or tender; ancillary leasing constraints. -/
def monthlyAlienationNoticeRequired
    (municipalAlienation byAuctionOrPublicTender : Prop) (propertyValueCents : Nat) : Prop :=
  municipalAlienation ∧ ¬ byAuctionOrPublicTender ∧ 1000000 < propertyValueCents

/-- Section 18.1. Longer-than-three-year commitment requires prior authorization subject to two exceptions. -/
def longCommitmentBindingGate
    (priorMinisterAuthorization professionalFeesOrWorkContract : Prop) (commitmentMonths : Nat) : Prop :=
  36 < commitmentMonths ∧ ¬ professionalFeesOrWorkContract → priorMinisterAuthorization

/-- Section 19. Eligibility with 36-month domicile or ordinary residence and special early ministerial adjustment. -/
def councilCandidateEligible
    (adultNaturalPerson CanadianCitizen legallyDisqualified validEarlyMinisterialResidenceVariation : Prop) (domicileOrResidenceMonths : Nat) : Prop :=
  adultNaturalPerson ∧ CanadianCitizen ∧ ¬ legallyDisqualified ∧ (36 ≤ domicileOrResidenceMonths ∨ validEarlyMinisterialResidenceVariation)

/-- Section 20. One contractual disqualification route and disclosure or ratepayer tariff exceptions. -/
def municipalContractConflictDisqualifies
    (partyToMunicipalContract tariffBasedRatepayerService requiredDisclosurePostedWithUpdates : Prop) : Prop :=
  partyToMunicipalContract ∧ ¬ tariffBasedRatepayerService ∧ ¬ requiredDisclosurePostedWithUpdates

/-- Section 21. Prohibits multiple councillor offices or holding mayor and councillor together. -/
def multipleMunicipalOfficesAllowed
    (mayorOffice : Prop) (councillorOffices : Nat) : Prop :=
  councillorOffices ≤ 1 ∧ (mayorOffice → councillorOffices = 0)

/-- Section 22. Continuous eligibility and qualifications, and automatic vacancy rule for incapacitated other officer. -/
def municipalOfficeQualified
    (eligible qualificationsMaintained : Prop) : Prop :=
  eligible ∧ qualificationsMaintained

/-- Section 22.1. Council disqualification declaration by statutory action. -/
def councillorDisqualificationActionAvailable
    (councilMember actionUnderE22 : Prop) : Prop :=
  councilMember ∧ actionUnderE22

/-- Section 23. Council represents and administers municipality. -/
def councilRepresentationalCapacity
    (municipalCouncilRepresentingOrAdministering : Prop) : Prop :=
  municipalCouncilRepresentingOrAdministering

/-- Section 24. Local territorial jurisdiction and statutory extensions. -/
def councilHasTerritorialJurisdiction
    (withinMunicipality legislativeExtension : Prop) : Prop :=
  withinMunicipality ∨ legislativeExtension

/-- Section 25. Police jurisdiction in front of water boundary, up to midpoint and 1.5 kilometre limit. -/
def waterPoliceJurisdiction
    (frontsMunicipalBoundary alreadyPartOfAnotherMunicipality : Prop) (distanceFromShoreMetres waterWidthMetres : Nat) : Prop :=
  frontsMunicipalBoundary ∧ ¬ alreadyPartOfAnotherMunicipality ∧ 2 * distanceFromShoreMetres ≤ waterWidthMetres ∧ distanceFromShoreMetres ≤ 1500

/-- Section 26. Council powers are nondelegable except statutory cases, with separate study committee report rule. -/
def powerDelegationAllowed
    (actProvidesDelegation : Prop) : Prop :=
  actProvidesDelegation

/-- Section 28. Municipal enactments must pass at a Council sitting. -/
def municipalEnactmentPassedProperly
    (councilPassedInSitting : Prop) : Prop :=
  councilPassedInSitting

/-- Section 29. Secretary-treasurer office is municipal office at sitting place or location fixed by resolution. -/
def municipalOfficeLocationAllowed
    (councilSittingPlace fixedByCouncilResolution : Prop) : Prop :=
  councilSittingPlace ∨ fixedByCouncilResolution

/-- Section 30. Vote or act protected for good-faith persons when sole ground is illegal holding of office. -/
def goodFaithProtectionFromOfficeDefect
    (protectedPartyActedInGoodFaith onlyGroundIllegalCouncilOffice : Prop) : Prop :=
  protectedPartyActedInGoodFaith ∧ onlyGroundIllegalCouncilOffice

/-- Section 31. Two to six councillors fixed by by-law approved by electoral majority. -/
def councillorCountBylawInForce
    (councillorCount votesFor votesCast : Nat) (fixedByBylaw : Prop) : Prop :=
  fixedByBylaw ∧ 2 ≤ councillorCount ∧ councillorCount ≤ 6 ∧ votesFor ≤ votesCast ∧ votesCast < 2 * votesFor

/-- Section 32. Oath prerequisite and minute-book record duty. -/
def mayorOrCouncillorMayDischargeDuties
    (statutoryOathTaken : Prop) : Prop :=
  statutoryOathTaken

/-- Section 33. Office becomes vacant after the oath deadline expires. -/
def officeVacantForLateOath
    (oathTakenWithinDeadline statutoryFifteenDayDeadlineExpired : Prop) : Prop :=
  statutoryFifteenDayDeadlineExpired ∧ ¬ oathTakenWithinDeadline

/-- Section 34. Different expiry events for mayor and councillors. -/
def originalTermExpired
    (isMayor newMayorSworn firstPostElectionGeneralOrSpecialMeetingOpened : Prop) : Prop :=
  (isMayor ∧ newMayorSworn) ∨ (¬ isMayor ∧ firstPostElectionGeneralOrSpecialMeetingOpened)

/-- Section 3. The order may specify a later commencement date. -/
def populationOrderEffectiveDate (publicationDay effectiveDay : Nat)
    (laterDateInOrder : Option Nat) : Prop :=
  match laterDateInOrder with
  | none => effectiveDay = publicationDay
  | some day => publicationDay < day ∧ effectiveDay = day

/-- Section 14. Publication erects the municipality. -/
def villageErectedOnPublication (constitutiveLettersPatentPublishedInGazette : Prop) : Prop :=
  constitutiveLettersPatentPublishedInGazette

/-- Section 18(1)(a.1). Leasing authority alone does not authorize property
acquisition or construction principally for leasing. -/
def leasingPowerAloneSupportsAcquisition (acquiringOrBuildingPrincipallyForLease : Prop) : Prop :=
  ¬ acquiringOrBuildingPrincipallyForLease

/-- Section 22. Incapacity vacates other municipal offices by operation of law. -/
def otherMunicipalOfficeVacantForIncapacity (officeOtherThanMayorOrCouncillor
    becameIncapacitatedInOffice : Prop) : Prop :=
  officeOtherThanMayorOrCouncillor ∧ becameIncapacitatedInOffice

/-- Section 26. Effect of a study committee report depends on regular sitting adoption. -/
def studyCommitteeReportEffective (adoptedByCouncilAtRegularSitting : Prop) : Prop :=
  adoptedByCouncilAtRegularSitting

/-- Section 32. Taking the oath must be recorded separately. -/
def takingOfOathRecordedCompliantly (oathTaken recordedInMunicipalMinuteBook : Prop) : Prop :=
  oathTaken → recordedInMunicipalMinuteBook

end QuebecLaw.NorthernVillages.Provisions001To036
