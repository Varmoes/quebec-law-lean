namespace QuebecLaw.MobiliteInfraQuebec.Provisions001To035


/-- Section 1. Statute establishes Mobilité Infra Québec and permits alternate name or acronym with approval and copy sent to registrar. -/
def alternateNameGate
    (ministerApproves decisionCopySentToRegistrar : Prop) : Prop :=
  ministerApproves ∧ decisionCopySentToRegistrar

/-- Section 2. State mandatary legal person acting in own name binds itself alone. -/
def ownNameBindsOnlyOrganization
    (actsInOwnName : Prop) : Prop :=
  actsInOwnName

/-- Section 3. Head office must be in Québec City; location or change published in Gazette. -/
def headOfficeLocationGate
    (inQuebecCity organizationDetermines gazetteNotice : Prop) : Prop :=
  inQuebecCity ∧ organizationDetermines ∧ gazetteNotice

/-- Section 4. Core mission is opportunity analysis, planning or carrying out of complex transportation projects entrusted by Government. -/
def projectMissionGate
    (entrustedByGovernment complexTransportationProject : Prop) : Prop :=
  entrustedByGovernment ∧ complexTransportationProject

/-- Section 5. Additional functions encompass remunerated transport analysis and other Government mandates. -/
def additionalFunctionGate
    (ministerEntrustsRemuneratedTransportationAnalysis governmentEntrustsOtherMandate : Prop) : Prop :=
  ministerEntrustsRemuneratedTransportationAnalysis ∨ governmentEntrustsOtherMandate

/-- Section 6. Exclusive jurisdiction for entrusted planning or delivery unless Government decides otherwise. -/
def exclusivePlanningOrDelivery
    (planningOrDeliveryEntrustedUnder4 governmentDecidesOtherwise : Prop) : Prop :=
  planningOrDeliveryEntrustedUnder4 ∧ ¬ governmentDecidesOtherwise

/-- Section 7. Permitted agreements in mission and functions with covered counterparties. -/
def missionAgreementGate
    (withinMissionOrFunctions coveredRepresentedCounterparty : Prop) : Prop :=
  withinMissionOrFunctions ∧ coveredRepresentedCounterparty

/-- Section 8. Project-related acquisition only for qualifying property and beneficiaries; bar on solely ancillary-development need. -/
def necessaryImmovableAcquisitionGate
    (entrustedProject planningOrDelivery needDetermined organizationOrCoveredBeneficiary mutualAgreementOrExpropriation solelyAncillaryDevelopment : Prop) : Prop :=
  entrustedProject ∧ planningOrDelivery ∧ needDetermined ∧ organizationOrCoveredBeneficiary ∧ mutualAgreementOrExpropriation ∧ ¬ solelyAncillaryDevelopment

/-- Section 9. Covered road or property is subject to statutory servitude on agreement without indemnity. Separate land-registration trigger. -/
def railServitudeArises
    (coveredRoadOrImmovable applicableMinisterOrMunicipality agreementSpecifiesTerms relevantSite : Prop) : Prop :=
  coveredRoadOrImmovable ∧ applicableMinisterOrMunicipality ∧ agreementSpecifiesTerms ∧ relevantSite

/-- Section 10. Government-authorized acquisition or constitution of subsidiary with restricted objects. -/
def subsidiaryAcquisitionGate
    (governmentAuthorizes objectLimitedToPermittedActivities : Prop) : Prop :=
  governmentAuthorizes ∧ objectLimitedToPermittedActivities

/-- Section 11. Majority voting rights or ability to elect board majority. Separate ordinary and limited partnership control tests. -/
def controlledLegalPersonGate
    (votingRightsBasisPoints : Nat) (canElectMajorityOfDirectors : Prop) : Prop :=
  5000 < votingRightsBasisPoints ∨ canElectMajorityOfDirectors

/-- Section 12. Access and privacy statute A-2.1 applies to each subsidiary. -/
def subsidiaryAccessStatuteScope
    (subsidiary : Prop) : Prop :=
  subsidiary

/-- Section 13. Nine to eleven members including prescribed officials and a member of the Ordre des ingénieurs du Québec. -/
def boardCompositionGate
    (members : Nat) (includesChair includesChiefExecutive includesDeputyOrRepresentative includesEngineer : Prop) : Prop :=
  9 ≤ members ∧ members ≤ 11 ∧ includesChair ∧ includesChiefExecutive ∧ includesDeputyOrRepresentative ∧ includesEngineer

/-- Section 14. Bars non-domiciled candidates and covered convictions without pardon or proceedings. -/
def boardCandidateDisqualified
    (domiciledInQuebec listedConviction pardoned listedProceedings : Prop) : Prop :=
  ¬ domiciledInQuebec ∨ (listedConviction ∧ ¬ pardoned) ∨ listedProceedings

/-- Section 15. Government appoints vice-presidents for renewable terms up to five years. -/
def vicePresidentTermGate
    (governmentAppoints : Prop) (termYears : Nat) : Prop :=
  governmentAppoints ∧ termYears ≤ 5

/-- Section 16. President and CEO and vice-presidents exercise functions exclusively and full-time. -/
def executiveFunctionsExclusiveAndFullTime
    (presidentOrVicePresident exclusive fullTime : Prop) : Prop :=
  presidentOrVicePresident ∧ exclusive ∧ fullTime

/-- Section 17. Board may designate vice-president during absence or inability for maximum 24 months. -/
def actingChiefExecutiveGate
    (chiefExecutiveAbsentOrUnable boardDesignates vicePresident : Prop) (months : Nat) : Prop :=
  chiefExecutiveAbsentOrUnable ∧ boardDesignates ∧ vicePresident ∧ months ≤ 24

/-- Section 18. Government determines remuneration, benefits and conditions of vice-presidents. -/
def governmentSetsVicePresidentialEmployment
    (vicePresident governmentDeterminesPayBenefitsConditions : Prop) : Prop :=
  vicePresident ∧ governmentDeterminesPayBenefitsConditions

/-- Section 19. Board establishes portfolio committee with two specified roles. -/
def portfolioCommitteeDuties
    (boardEstablishesCommittee followsProjectOfficeActivity managesPortfolioForOptimization : Prop) : Prop :=
  boardEstablishesCommittee ∧ followsProjectOfficeActivity ∧ managesPortfolioForOptimization

/-- Section 20. By-laws posted within thirty days after board adoption. -/
def bylawWebsitePublicationTimely
    (postedOnWebsite : Prop) (daysAfterBoardAdoption : Nat) : Prop :=
  postedOnWebsite ∧ daysAfterBoardAdoption ≤ 30

/-- Section 21. Quorum is majority including chair or CEO. Separate majority decision test. -/
def meetingQuorum
    (members present : Nat) (chairOrChiefExecutivePresent : Prop) : Prop :=
  present ≤ members ∧ members < 2 * present ∧ chairOrChiefExecutivePresent

/-- Section 22. Attaining by-law absences in defined circumstances triggers vacancy. -/
def bylawAbsenceCreatesVacancy
    (absenceCountReached qualifyingCasesAndCircumstances : Prop) : Prop :=
  absenceCountReached ∧ qualifyingCasesAndCircumstances

/-- Section 23. Board approval and authorized certification authenticate minutes. -/
def authenticBoardMinutes
    (boardApproved certifiedByChairOrChiefExecutiveOrAuthorizedPerson : Prop) : Prop :=
  boardApproved ∧ certifiedByChairOrChiefExecutiveOrAuthorizedPerson

/-- Section 24. Binding or attribution requires signature by chair or CEO, or personnel within by-law scope. -/
def bindingDocumentSignatureGate
    (signedByChairOrChiefExecutive signedByPersonnel withinBylawScope : Prop) : Prop :=
  signedByChairOrChiefExecutive ∨ (signedByPersonnel ∧ withinBylawScope)

/-- Section 25. Owner-equivalent powers and obligations for property within covered project and ownership scope. -/
def ownerLikeRightsGate
    (entrustedPlanningOrDelivery propertyConcerned stateOrCoveredEntityProperty : Prop) : Prop :=
  entrustedPlanningOrDelivery ∧ propertyConcerned ∧ stateOrCoveredEntityProperty

/-- Section 26. Existing statutory maintenance responsibility continues while property is usable unless changed by agreement. -/
def ordinaryMaintenanceStaysWithStatutoryOwner
    (coveredProjectProperty usableByUsers contractualVariation : Prop) : Prop :=
  coveredProjectProperty ∧ usableByUsers ∧ ¬ contractualVariation

/-- Section 27. Built or rebuilt road ordinarily vests in local territorial municipality. -/
def roadVestsInLocalMunicipality
    (roadBuiltOrRebuilt territoryMunicipality governmentDesignatesOtherOwner : Prop) : Prop :=
  roadBuiltOrRebuilt ∧ territoryMunicipality ∧ ¬ governmentDesignatesOtherOwner

/-- Section 28. Website notice ends owner's powers after minimum prior notice to owner. -/
def deemedOwnerPowersCeaseByNotice
    (publishedOnWebsite noticePreviouslySentToOwner : Prop) (daysBeforePublication : Nat) : Prop :=
  publishedOnWebsite ∧ noticePreviouslySentToOwner ∧ 15 ≤ daysBeforePublication

/-- Section 29. Entrusted planning or delivery must consider operating and maintenance costs. -/
def projectCostConsiderationGate
    (coveredProject takesAccountOfOperationAndMaintenanceCosts : Prop) : Prop :=
  coveredProject ∧ takesAccountOfOperationAndMaintenanceCosts

/-- Section 30. Relevant listed bodies must be consulted to identify land use planning and development needs. -/
def mobilityPlanningConsultationGate
    (planningUnder5_1 relevantListedBody : Prop) : Prop :=
  planningUnder5_1 ∧ relevantListedBody

/-- Section 31. Concerned municipality has public-road jurisdiction and is affected by entrusted project. -/
def municipalityConcernedGate
    (localOrRegionalCountyMunicipality publicRoadJurisdiction impactedByEntrustedProject : Prop) : Prop :=
  localOrRegionalCountyMunicipality ∧ publicRoadJurisdiction ∧ impactedByEntrustedProject

/-- Section 32. Agreement can address listed road occupation, modification, connected reconfiguration and document exchange. -/
def agreementSubjectGate
    (qualifyingProject concernedMunicipality temporaryRoadOccupation roadModification nearbyReconfiguration documentExchange : Prop) : Prop :=
  qualifyingProject ∧ concernedMunicipality ∧ (temporaryRoadOccupation ∨ roadModification ∨ nearbyReconfiguration ∨ documentExchange)

/-- Section 33. Treats covered local agreement as concern of all related municipalities. -/
def agglomerationAgreementCollectiveMatter
    (localMunicipalityConcerned inAgglomeration agreementUnder32 : Prop) : Prop :=
  localMunicipalityConcerned ∧ inAgglomeration ∧ agreementUnder32

/-- Section 34. Notice prerequisites for intervention absent agreement, including legally required disclosure. Separate 30-day document limit. -/
def roadInterventionNoticeGate
    (noAgreement noticeBeforeIntervention listsRoadsDurationAndProjectedChanges dangerousSubstanceListLegallyRequired listIncluded : Prop) : Prop :=
  noAgreement ∧ noticeBeforeIntervention ∧ listsRoadsDurationAndProjectedChanges ∧ (dangerousSubstanceListLegallyRequired → listIncluded)

/-- Section 35. Copy of notice promptly sent to Minister. -/
def ministerCopyNoticeDuty
    (sentNoticeUnder34 sentCopyWithoutDelay : Prop) : Prop :=
  sentNoticeUnder34 → sentCopyWithoutDelay

/-- Section 9. The registration duty applies on one of these statutory events. -/
def requiredServitudePublication (servitudeExists managementDevolvesUnderRoadsAct
    permanentlyClosed disposedOutsideRoadRightOfWay : Prop) : Prop :=
  servitudeExists ∧
    (managementDevolvesUnderRoadsAct ∨ permanentlyClosed ∨ disposedOutsideRoadRightOfWay)

/-- Section 11. Ordinary partnership control uses a strict majority of shares. -/
def controlsOrdinaryPartnership (ownershipBasisPoints : Nat) : Prop :=
  5000 < ownershipBasisPoints

/-- Section 11. A limited partnership is controlled by the general partner route. -/
def controlsLimitedPartnership (organizationIsGeneralPartner controlledPersonIsGeneralPartner :
    Prop) : Prop :=
  organizationIsGeneralPartner ∨ controlledPersonIsGeneralPartner

/-- Section 21. Decisions require a majority among present members. -/
def boardDecisionMajority (favorable present : Nat) : Prop :=
  favorable ≤ present ∧ present < 2 * favorable

/-- Section 34. Supporting documents are sent within 30 days after municipal receipt. -/
def followupDocumentsTimely (daysSinceMunicipalReceipt : Nat) : Prop :=
  daysSinceMunicipalReceipt ≤ 30

end QuebecLaw.MobiliteInfraQuebec.Provisions001To035
