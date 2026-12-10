namespace QuebecLaw.HealthSystemGovernance.Provisions279To556

/-- Independently verify the applicable consolidation, commencement, transitional rules and facts. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 278. Midwife submits the service-contract application to the president and executive director. -/
def midwifeApplicationRoute (c : Context) (submittedToPresidentExecutiveDirector : Prop) : Prop :=
  c.sectionApplies "278" ∧
    (submittedToPresidentExecutiveDirector)

/-- Section 279. Obtain qualification recommendations before deciding a midwife application. -/
def midwifeRecommendationsBeforeDecision (c : Context) (qualificationsRecommendationsReceivedBeforeDecision : Prop) : Prop :=
  c.sectionApplies "279" ∧
    (qualificationsRecommendationsReceivedBeforeDecision)

/-- Section 280. Acceptance or refusal relies on the prescribed administrative, professional and scientific criteria. -/
def midwifeDecisionGrounds (c : Context) (supportedByAdministrativeProfessionalScientificCriteria : Prop) : Prop :=
  c.sectionApplies "280" ∧
    (supportedByAdministrativeProfessionalScientificCriteria)

/-- Section 281. Service contract must set out rights and obligations attached to practice. -/
def midwifeContractTerms (c : Context) (specifiesRightsAndObligationsOfPractice : Prop) : Prop :=
  c.sectionApplies "281" ∧
    (specifiesRightsAndObligationsOfPractice)

/-- Section 282. Written application decision sent within 90 days of receipt. -/
def midwifeDecisionNotice (c : Context) (writtenDecisionSent : Prop) (daysFromReceipt : Nat) : Prop :=
  c.sectionApplies "282" ∧
    (writtenDecisionSent ∧ daysFromReceipt ≤ 90)

/-- Section 283. Practising midwife under a covered service contract must hold valid accepted liability insurance. -/
def midwifeInsurance (c : Context) (practisesUnderCoveredContract validAcceptedLiabilityInsurance : Prop) : Prop :=
  c.sectionApplies "283" ∧
    (practisesUnderCoveredContract ∧ validAcceptedLiabilityInsurance)

/-- Section 284. President and executive director is one statutory disciplinary authority. -/
def midwifeDisciplinaryAuthority (c : Context) (actorIsPresidentExecutiveDirector : Prop) : Prop :=
  c.sectionApplies "284" ∧
    (actorIsPresidentExecutiveDirector)

/-- Section 285. Notify the midwife before taking a disciplinary measure. -/
def midwifeProposedDisciplineNotice (c : Context) (disciplineProposed priorNoticeToMidwife : Prop) : Prop :=
  c.sectionApplies "285" ∧
    (disciplineProposed ∧ priorNoticeToMidwife)

/-- Section 286. Send the Order of Midwives a copy of a decision that imposes discipline. -/
def midwifeDisciplineOrderCopy (c : Context) (imposesDisciplinaryMeasure copySentToProfessionalOrder : Prop) : Prop :=
  c.sectionApplies "286" ∧
    (imposesDisciplinaryMeasure ∧ copySentToProfessionalOrder)

/-- Section 287. Disciplinary measure gives reasons based solely on statutory grounds. -/
def midwifeDisciplineReasons (c : Context) (givesReasons basedSolelyOnStatutoryGrounds : Prop) : Prop :=
  c.sectionApplies "287" ∧
    (givesReasons ∧ basedSolelyOnStatutoryGrounds)

/-- Section 288. Disciplinary authority may send a complaint against a midwife to the professional council. -/
def midwifeComplaintReferral (c : Context) (disciplinaryAuthority complaintAgainstMidwife referralToProfessionalCouncil : Prop) : Prop :=
  c.sectionApplies "288" ∧
    (disciplinaryAuthority ∧ complaintAgainstMidwife ∧ referralToProfessionalCouncil)

/-- Section 289. Reprimand and resiliation are the statutory endpoints of the disciplinary scale. -/
def midwifeDisciplinaryMeasures (c : Context) (reprimand contractResiliation : Prop) : Prop :=
  c.sectionApplies "289" ∧
    (reprimand ∨ contractResiliation)

/-- Section 290. Emergency temporary suspension by an authorized actor cannot exceed 20 days. -/
def emergencyMidwifeSuspensionLimit (c : Context) (emergency legallyAuthorizedActor : Prop) (days : Nat) : Prop :=
  c.sectionApplies "290" ∧
    (emergency ∧ legallyAuthorizedActor ∧ days ≤ 20)

/-- Section 291. Good-faith bar to judicial proceedings for covered actors performing statutory functions. -/
def midwifeGoodFaithImmunityGate (c : Context) (personOrEntityListed exerciseOfCoveredFunction goodFaith : Prop) : Prop :=
  c.sectionApplies "291" ∧
    (personOrEntityListed ∧ exerciseOfCoveredFunction ∧ goodFaith)

/-- Section 292. Midwife may contest a qualifying decision within 60 days of notice before the Administrative Tribunal of Québec. -/
def midwifeDecisionContestation (c : Context) (dissatisfied qualifyingDecision : Prop) (daysSinceNotice : Nat) : Prop :=
  c.sectionApplies "292" ∧
    (dissatisfied ∧ qualifyingDecision ∧ daysSinceNotice ≤ 60)

/-- Section 293. Minister may make an agreement with a representative body with Treasury Board approval. -/
def midwifeCollectiveAgreementAuthority (c : Context) (agreementWithRepresentativeBody treasuryBoardApproval : Prop) : Prop :=
  c.sectionApplies "293" ∧
    (agreementWithRepresentativeBody ∧ treasuryBoardApproval)

/-- Section 294. Terms of the section 293 agreement continue after expiry pending successor effect. -/
def midwifeAgreementContinuation (c : Context) (expiredAgreement replacementNotYetInForce : Prop) : Prop :=
  c.sectionApplies "294" ∧
    (expiredAgreement ∧ replacementNotYetInForce)

/-- Section 295. Section 293 agreement binds midwives practising under section 277 regardless of membership. -/
def midwifeAgreementCoverage (c : Context) (practisesUnderSection277 : Prop) : Prop :=
  c.sectionApplies "295" ∧
    (practisesUnderSection277)

/-- Section 296. President and executive director appoints the public institution’s nursing director. -/
def publicNursingDirectorAppointment (c : Context) (santeQuebecInstitution appointedByPresidentExecutiveDirector : Prop) : Prop :=
  c.sectionApplies "296" ∧
    (santeQuebecInstitution ∧ appointedByPresidentExecutiveDirector)

/-- Section 297. Public nursing director is under immediate authority of the president and executive director. -/
def publicNursingDirectorReportingLine (c : Context) (underImmediateAuthorityOfPresidentExecutiveDirector : Prop) : Prop :=
  c.sectionApplies "297" ∧
    (underImmediateAuthorityOfPresidentExecutiveDirector)

/-- Section 298. Either discipline or incompetence supports restricting or suspending a nursing authorization. -/
def publicNursingAuthorizationRestriction (c : Context) (disciplinaryReason incompetence : Prop) : Prop :=
  c.sectionApplies "298" ∧
    (disciplinaryReason ∨ incompetence)

/-- Section 299. Nursing director’s organizational functions subject to bylaws and immediate executive authority. -/
def publicNursingOrganizationalAuthority (c : Context) (withinInstitutionBylaws underImmediateExecutiveAuthority : Prop) : Prop :=
  c.sectionApplies "299" ∧
    (withinInstitutionBylaws ∧ underImmediateExecutiveAuthority)

/-- Section 300. Every Santé Québec institution has a council of nurses. -/
def publicNursingCouncil (c : Context) (santeQuebecInstitution councilOfNursesEstablished : Prop) : Prop :=
  c.sectionApplies "300" ∧
    (santeQuebecInstitution ∧ councilOfNursesEstablished)

/-- Section 301. Nursing evaluation accountability to the interdisciplinary council follows institution bylaws. -/
def nursingCouncilInterdisciplinaryAccountability (c : Context) (withinBylaws nursingEvaluationReportsToInterdisciplinaryCouncil : Prop) : Prop :=
  c.sectionApplies "301" ∧
    (withinBylaws ∧ nursingEvaluationReportsToInterdisciplinaryCouncil)

/-- Section 302. General assessment accountability to nursing director follows institution bylaws. -/
def nursingCouncilDirectorAccountability (c : Context) (withinBylaws generalAssessmentForNursingDirector : Prop) : Prop :=
  c.sectionApplies "302" ∧
    (withinBylaws ∧ generalAssessmentForNursingDirector)

/-- Section 303. Nursing council may use an expert to assist its work with executive authorization. -/
def nursingCouncilExpert (c : Context) (executiveAuthorization expertAssistsCouncilFunction : Prop) : Prop :=
  c.sectionApplies "303" ∧
    (executiveAuthorization ∧ expertAssistsCouncilFunction)

/-- Section 304. Nursing council may form a committee of nursing assistants. -/
def nursingCouncilAssistantCommittee (c : Context) (nursingAssistantCommitteeFormedByCouncil : Prop) : Prop :=
  c.sectionApplies "304" ∧
    (nursingAssistantCommitteeFormedByCouncil)

/-- Section 305. Executive committee has at least four nurses including a specialized nurse practitioner. -/
def nursingExecutiveMinimum (c : Context) (nurses : Nat) (specializedNursePractitionerIncluded : Prop) : Prop :=
  c.sectionApplies "305" ∧
    (4 ≤ nurses ∧ specializedNursePractitionerIncluded)

/-- Section 306. Nursing council may adopt internal management bylaws. -/
def nursingCouncilInternalBylaw (c : Context) (internalManagementBylawAdoptedByCouncil : Prop) : Prop :=
  c.sectionApplies "306" ∧
    (internalManagementBylawAdoptedByCouncil)

/-- Section 307. Rejected section 304 recommendation is forwarded with reasons to the president and executive director. -/
def nursingCommitteeRejectedRecommendation (c : Context) (committeeUnder304 recommendationRejected forwardedToExecutive withReasons : Prop) : Prop :=
  c.sectionApplies "307" ∧
    (committeeUnder304 ∧ recommendationRejected ∧ forwardedToExecutive ∧ withReasons)

/-- Section 308. Annual nursing council report to nursing director and institution board. -/
def nursingCouncilAnnualReport (c : Context) (submittedAnnually toNursingDirector toInstitutionBoard : Prop) : Prop :=
  c.sectionApplies "308" ∧
    (submittedAnnually ∧ toNursingDirector ∧ toInstitutionBoard)

/-- Section 309. Executive appointment of multidisciplinary health services director. -/
def healthServicesDirectorAppointment (c : Context) (appointedByPresidentExecutiveDirector : Prop) : Prop :=
  c.sectionApplies "309" ∧
    (appointedByPresidentExecutiveDirector)

/-- Section 310. Multidisciplinary health director acts subject to bylaws and immediate executive authority. -/
def healthServicesDirectorAuthority (c : Context) (withinBylaws underImmediateExecutiveAuthority : Prop) : Prop :=
  c.sectionApplies "310" ∧
    (withinBylaws ∧ underImmediateExecutiveAuthority)

/-- Section 311. Each Santé Québec institution has a multidisciplinary health services council. -/
def healthServicesCouncil (c : Context) (santeQuebecInstitution councilEstablished : Prop) : Prop :=
  c.sectionApplies "311" ∧
    (santeQuebecInstitution ∧ councilEstablished)

/-- Section 312. Specified council functions are accountable to interdisciplinary council under bylaws. -/
def healthServicesCouncilInterdisciplinary (c : Context) (withinBylaws accountableToInterdisciplinaryCouncil : Prop) : Prop :=
  c.sectionApplies "312" ∧
    (withinBylaws ∧ accountableToInterdisciplinaryCouncil)

/-- Section 313. Specified council functions are accountable to multidisciplinary health director under bylaws. -/
def healthServicesCouncilDirector (c : Context) (withinBylaws accountableToMultidisciplinaryHealthDirector : Prop) : Prop :=
  c.sectionApplies "313" ∧
    (withinBylaws ∧ accountableToMultidisciplinaryHealthDirector)

/-- Section 314. Health services council expert assistance requires executive authorization. -/
def healthServicesCouncilExpert (c : Context) (executiveAuthorization expertAssistsCouncilFunction : Prop) : Prop :=
  c.sectionApplies "314" ∧
    (executiveAuthorization ∧ expertAssistsCouncilFunction)

/-- Section 315. Health services council executive committee minimum of three. -/
def healthServicesExecutiveMinimum (c : Context) (members : Nat) : Prop :=
  c.sectionApplies "315" ∧
    (3 ≤ members)

/-- Section 316. Health services council may adopt internal management bylaws. -/
def healthServicesInternalBylaw (c : Context) (councilAdoptsInternalManagementBylaw : Prop) : Prop :=
  c.sectionApplies "316" ∧
    (councilAdoptsInternalManagementBylaw)

/-- Section 317. Health services council annual report to director and board. -/
def healthServicesAnnualReport (c : Context) (submittedAnnually toMultidisciplinaryHealthDirector toInstitutionBoard : Prop) : Prop :=
  c.sectionApplies "317" ∧
    (submittedAnnually ∧ toMultidisciplinaryHealthDirector ∧ toInstitutionBoard)

/-- Section 318. Executive appointment of multidisciplinary social services director. -/
def socialServicesDirectorAppointment (c : Context) (appointedByPresidentExecutiveDirector : Prop) : Prop :=
  c.sectionApplies "318" ∧
    (appointedByPresidentExecutiveDirector)

/-- Section 319. Social services director acts subject to bylaws and immediate executive authority. -/
def socialServicesDirectorAuthority (c : Context) (withinBylaws underImmediateExecutiveAuthority : Prop) : Prop :=
  c.sectionApplies "319" ∧
    (withinBylaws ∧ underImmediateExecutiveAuthority)

/-- Section 320. Each Santé Québec institution has a multidisciplinary social services council. -/
def socialServicesCouncil (c : Context) (santeQuebecInstitution councilEstablished : Prop) : Prop :=
  c.sectionApplies "320" ∧
    (santeQuebecInstitution ∧ councilEstablished)

/-- Section 321. Specified council functions accountable to interdisciplinary council under institution bylaws. -/
def socialServicesCouncilInterdisciplinary (c : Context) (withinBylaws accountableToInterdisciplinaryCouncil : Prop) : Prop :=
  c.sectionApplies "321" ∧
    (withinBylaws ∧ accountableToInterdisciplinaryCouncil)

/-- Section 322. Specified council functions accountable to multidisciplinary social director under institution bylaws. -/
def socialServicesCouncilDirector (c : Context) (withinBylaws accountableToMultidisciplinarySocialDirector : Prop) : Prop :=
  c.sectionApplies "322" ∧
    (withinBylaws ∧ accountableToMultidisciplinarySocialDirector)

/-- Section 323. Social services council expert assistance requires executive authorization. -/
def socialServicesCouncilExpert (c : Context) (executiveAuthorization expertAssistsCouncilFunction : Prop) : Prop :=
  c.sectionApplies "323" ∧
    (executiveAuthorization ∧ expertAssistsCouncilFunction)

/-- Section 324. Social services council executive committee minimum of three. -/
def socialServicesExecutiveMinimum (c : Context) (members : Nat) : Prop :=
  c.sectionApplies "324" ∧
    (3 ≤ members)

/-- Section 325. Social services council may adopt internal management bylaws. -/
def socialServicesInternalBylaw (c : Context) (councilAdoptsInternalManagementBylaw : Prop) : Prop :=
  c.sectionApplies "325" ∧
    (councilAdoptsInternalManagementBylaw)

/-- Section 326. Social services council annual report to director and board. -/
def socialServicesAnnualReport (c : Context) (submittedAnnually toMultidisciplinarySocialDirector toInstitutionBoard : Prop) : Prop :=
  c.sectionApplies "326" ∧
    (submittedAnnually ∧ toMultidisciplinarySocialDirector ∧ toInstitutionBoard)

/-- Section 327. Annual management report for preceding fiscal year filed with president and chief executive officer by June 30. -/
def annualManagementFiling (c : Context) (precedingFiscalYear sentToPresidentChiefExecutive : Prop) (monthDay : Nat) : Prop :=
  c.sectionApplies "327" ∧
    (precedingFiscalYear ∧ sentToPresidentChiefExecutive ∧ monthDay ≤ 630)

/-- Section 328. Listing in Schedule II identifies grouped public institutions. -/
def groupedPublicInstitution (c : Context) (listedInScheduleII : Prop) : Prop :=
  c.sectionApplies "328" ∧
    (listedInScheduleII)

/-- Section 329. Santé Québec board administers grouped institutions. -/
def groupedAdministration (c : Context) (groupedInstitution administeredBySanteQuebecBoard : Prop) : Prop :=
  c.sectionApplies "329" ∧
    (groupedInstitution ∧ administeredBySanteQuebecBoard)

/-- Section 330. Grouped institution uses structure of its attached Santé Québec institution. -/
def groupedOrganizationalStructure (c : Context) (groupedInstitution usesAttachedInstitutionStructure : Prop) : Prop :=
  c.sectionApplies "330" ∧
    (groupedInstitution ∧ usesAttachedInstitutionStructure)

/-- Section 331. Term of representative designated by applicable foundation or foundations cannot exceed four years. -/
def groupedInstitutionFoundationRepresentativeTerm (c : Context) (representativeDesignatedByApplicableFoundation : Prop) (termYears : Nat) : Prop :=
  c.sectionApplies "331" ∧
    (representativeDesignatedByApplicableFoundation ∧ termYears ≤ 4)

/-- Section 332. Resource allocation mechanism provides for a single envelope. -/
def groupedResourceEnvelope (c : Context) (allocationUnder115 singleResourceEnvelope : Prop) : Prop :=
  c.sectionApplies "332" ∧
    (allocationUnder115 ∧ singleResourceEnvelope)

/-- Section 333. Authorized ordinary contracting purposes relate to conservation, administration or disposition of immovables. -/
def groupedImmovableContractPurpose (c : Context) (conservation administration disposition : Prop) : Prop :=
  c.sectionApplies "333" ∧
    (conservation ∨ administration ∨ disposition)

/-- Section 334. Santé Québec board ensures member adoption of the conditions bylaw. -/
def groupedMembersBylaw (c : Context) (boardEnsuresMembersAdoptConditionsBylaw : Prop) : Prop :=
  c.sectionApplies "334" ∧
    (boardEnsuresMembersAdoptConditionsBylaw)

/-- Section 335. Members may appoint a representative board of governors or delegates by bylaw. -/
def groupedRepresentationBylaw (c : Context) (approvedByBylaw governors delegates : Prop) : Prop :=
  c.sectionApplies "335" ∧
    (approvedByBylaw ∧ (governors ∨ delegates))

/-- Section 336. Attached institution records member name, address and occupation. -/
def groupedMemberRegister (c : Context) (attachedInstitutionRecordsNameAddressOccupation : Prop) : Prop :=
  c.sectionApplies "336" ∧
    (attachedInstitutionRecordsNameAddressOccupation)

/-- Section 337. Member consent threshold of at least two-thirds of votes cast. -/
def groupedTwoThirdsConsent (c : Context) (votesFor cast : Nat) : Prop :=
  c.sectionApplies "337" ∧
    (0 < cast ∧ votesFor ≤ cast ∧ 2 * cast ≤ 3 * votesFor)

/-- Section 338. Required favourable recommendations include two-thirds of member votes cast, national committee support and two-thirds of regional committee members. -/
def groupedRecognitionWithdrawalAttachments (c : Context) (nationalFavourableRecommendation : Prop) (institutionVotesFor totalVotes regionalFor regionalMembers : Nat) : Prop :=
  c.sectionApplies "338" ∧
    (nationalFavourableRecommendation ∧ 0 < totalVotes ∧ institutionVotesFor ≤ totalVotes ∧ 2 * totalVotes ≤ 3 * institutionVotesFor ∧ 0 < regionalMembers ∧ regionalFor ≤ regionalMembers ∧ 2 * regionalMembers ≤ 3 * regionalFor)

/-- Section 339. Ordinary alteration, revocation or abandonment of grouped constituting instrument requires written ministerial authority. -/
def groupedConstitutingActChange (c : Context) (ministerWrittenAuthorization : Prop) : Prop :=
  c.sectionApplies "339" ∧
    (ministerWrittenAuthorization)

/-- Section 340. Registrar may issue supplementary letters patent for a special-Act grouped institution upon Santé Québec application authorized by Minister. -/
def groupedSupplementaryLettersPatent (c : Context) (groupedSpecialActInstitution applicationBySanteQuebec ministerAuthorized : Prop) : Prop :=
  c.sectionApplies "340" ∧
    (groupedSpecialActInstitution ∧ applicationBySanteQuebec ∧ ministerAuthorized)

/-- Section 341. Board notice to grouped institution members of a measure that may reduce property value. -/
def groupedPropertyValueNotice (c : Context) (measureMayReducePropertyValue membersNotifiedByBoard : Prop) : Prop :=
  c.sectionApplies "341" ∧
    (measureMayReducePropertyValue ∧ membersNotifiedByBoard)

/-- Section 342. Surplus grouped immovable and qualifying funding trigger special disposition rules. -/
def groupedSurplusImmovableFundingGate (c : Context) (groupedImmovableSurplus acquisitionConstructionOrWorksQualifyingFunding : Prop) : Prop :=
  c.sectionApplies "342" ∧
    (groupedImmovableSurplus ∧ acquisitionConstructionOrWorksQualifyingFunding)

/-- Section 343. Workers and professionals at a facility may form a requesting group. -/
def groupedFacilityRequestByWorkers (c : Context) (requestByFacilityEmployeesOrProfessionals : Prop) : Prop :=
  c.sectionApplies "343" ∧
    (requestByFacilityEmployeesOrProfessionals)

/-- Section 344. Private institution determines its administrative, professional and scientific organization. -/
def privateOrganization (c : Context) (determinesAdministrativeProfessionalScientificOrganization : Prop) : Prop :=
  c.sectionApplies "344" ∧
    (determinesAdministrativeProfessionalScientificOrganization)

/-- Section 345. Section 46 applies to private institutions with necessary modifications. -/
def privateSection46Adaptation (c : Context) (necessaryModificationsMade : Prop) (source : String) : Prop :=
  c.sectionApplies "345" ∧
    (necessaryModificationsMade ∧ source = "46")

/-- Section 346. One private institution duty is to create a watchdog committee. -/
def privateWatchdogCommittee (c : Context) (watchdogCommitteeCreated : Prop) : Prop :=
  c.sectionApplies "346" ∧
    (watchdogCommitteeCreated)

/-- Section 347. At least five watchdog committee members, including senior officer, complaints commissioner and Santé Québec designee. -/
def privateWatchdogComposition (c : Context) (members : Nat) (seniorOfficerIncluded complaintsCommissionerIncluded santeQuebecDesigneeIncluded : Prop) : Prop :=
  c.sectionApplies "347" ∧
    (5 ≤ members ∧ seniorOfficerIncluded ∧ complaintsCommissionerIncluded ∧ santeQuebecDesigneeIncluded)

/-- Section 348. Private institution’s section 346 risk management committee is subject to prescribed composition rules. -/
def privateRiskCommitteeComposition (c : Context) (qualifyingCommittee compositionSetUnderSection : Prop) : Prop :=
  c.sectionApplies "348" ∧
    (qualifyingCommittee ∧ compositionSetUnderSection)

/-- Section 349. Multi-region long-term lodging may use one users’ committee per region or a shared committee covering multiple regions. -/
def multiRegionLongTermLodgingGate (c : Context) (privateLongTermLodgingInMultipleRegions separateCommittees regionalJointCommittee : Prop) : Prop :=
  c.sectionApplies "349" ∧
    (privateLongTermLodgingInMultipleRegions ∧ (separateCommittees ∨ regionalJointCommittee))

/-- Section 350. Private institution adopts ethics code including user rights and expected practices and conduct. -/
def privateEthicsCode (c : Context) (adoptedCode statesUserRights statesExpectedConduct : Prop) : Prop :=
  c.sectionApplies "350" ∧
    (adoptedCode ∧ statesUserRights ∧ statesExpectedConduct)

/-- Section 351. Private institution appoints a person responsible for service quality. -/
def privateQualityOfficer (c : Context) (appointedServicesQualityOfficer : Prop) : Prop :=
  c.sectionApplies "351" ∧
    (appointedServicesQualityOfficer)

/-- Section 352. Duty to appoint nursing director for qualifying centre subject to statutory exemption. -/
def privateNursingDirectorNeed (c : Context) (qualifyingCentreOperated exemptionApplies : Prop) : Prop :=
  c.sectionApplies "352" ∧
    (qualifyingCentreOperated ∧ ¬ exemptionApplies)

/-- Section 353. Private institution nursing director acts under senior officer’s immediate authority. -/
def privateNursingDirectorAuthority (c : Context) (underMostSeniorOfficerImmediateAuthority : Prop) : Prop :=
  c.sectionApplies "353" ∧
    (underMostSeniorOfficerImmediateAuthority)

/-- Section 354. Discipline or incompetence supports private nursing restriction or suspension. -/
def privateNurseDisciplinaryRestriction (c : Context) (disciplinaryReason incompetence : Prop) : Prop :=
  c.sectionApplies "354" ∧
    (disciplinaryReason ∨ incompetence)

/-- Section 355. Application gate for alternate nursing oversight where section 352 exemption used. -/
def privateExemptNursingArrangement (c : Context) (usesSection352Exemption : Prop) : Prop :=
  c.sectionApplies "355" ∧
    (usesSection352Exemption)

/-- Section 356. Either nursing lead qualifies for the additional authorized functions. -/
def privateNursingAdditionalRole (c : Context) (appointedNursingDirector appointedPersonResponsibleForNursing : Prop) : Prop :=
  c.sectionApplies "356" ∧
    (appointedNursingDirector ∨ appointedPersonResponsibleForNursing)

/-- Section 357. Private institution sets service range within Santé Québec authorization. -/
def privateServiceRangeAuthorization (c : Context) (serviceRangeConformsToSanteQuebecAuthorization : Prop) : Prop :=
  c.sectionApplies "357" ∧
    (serviceRangeConformsToSanteQuebecAuthorization)

/-- Section 358. Public-interest determination gates Santé Québec power to require private activities. -/
def privateServicePublicInterestOrder (c : Context) (santeQuebecConsidersPublicInterest : Prop) : Prop :=
  c.sectionApplies "358" ∧
    (santeQuebecConsidersPublicInterest)

/-- Section 372. Private institution may receive specified voluntary contributions. -/
def privateVoluntaryContribution (c : Context) (privateInstitution donationLegacySubsidyOrVoluntaryContribution : Prop) : Prop :=
  c.sectionApplies "372" ∧
    (privateInstitution ∧ donationLegacySubsidyOrVoluntaryContribution)

/-- Section 373. Prior Santé Québec authorization for foundation administration of contributions. -/
def privateFoundationAdministration (c : Context) (santeQuebecPriorAuthorization entrustedToFoundation : Prop) : Prop :=
  c.sectionApplies "373" ∧
    (santeQuebecPriorAuthorization ∧ entrustedToFoundation)

/-- Section 374. Insurance obligations apply where network insurance manager does not represent the institution. -/
def privateInsuranceDutyGate (c : Context) (privateInstitution notRepresentedByNetworkInsuranceManager : Prop) : Prop :=
  c.sectionApplies "374" ∧
    (privateInstitution ∧ notRepresentedByNetworkInsuranceManager)

/-- Section 375. Private institution keeps a record for each recipient of covered services, subject to statutory qualifications. -/
def privateUserRecord (c : Context) (userReceivedServices lawfulException : Prop) : Prop :=
  c.sectionApplies "375" ∧
    (userReceivedServices ∧ ¬ lawfulException)

/-- Section 376. Private activity reporting to Santé Québec follows prescribed form, content and interval. -/
def privateActivityReport (c : Context) (sentToSanteQuebec conformsToSpecifiedFormContentAndInterval : Prop) : Prop :=
  c.sectionApplies "376" ∧
    (sentToSanteQuebec ∧ conformsToSpecifiedFormContentAndInterval)

/-- Section 377. Prescribed biennial attestation to Santé Québec. -/
def privateBiennialStatement (c : Context) (submittedInPrescribedForm : Prop) (intervalYears : Nat) : Prop :=
  c.sectionApplies "377" ∧
    (submittedInPrescribedForm ∧ intervalYears = 2)

/-- Section 378. Private institution participates in system performance assessment when requested. -/
def privateSystemPerformanceAssessment (c : Context) (requestedBySanteQuebec takesPartInAssessment : Prop) : Prop :=
  c.sectionApplies "378" ∧
    (requestedBySanteQuebec ∧ takesPartInAssessment)

/-- Section 379. Core institutional service mandate includes safety, continuity, accessibility and quality. -/
def institutionServiceMandate (c : Context) (safe continuous accessible quality : Prop) : Prop :=
  c.sectionApplies "379" ∧
    (safe ∧ continuous ∧ accessible ∧ quality)

/-- Section 380. Governance is an area subject to recognized practices. -/
def institutionRecognizedGovernance (c : Context) (recognizedGovernancePracticesFollowed : Prop) : Prop :=
  c.sectionApplies "380" ∧
    (recognizedGovernancePracticesFollowed)

/-- Section 381. Senior officer ensures adoption of the covered recognized practices. -/
def seniorOfficerRecognizedPractices (c : Context) (mostSeniorOfficer ensuresCoveredRecognizedPractices : Prop) : Prop :=
  c.sectionApplies "381" ∧
    (mostSeniorOfficer ∧ ensuresCoveredRecognizedPractices)

/-- Section 383. Institution receives and assesses needs and treats service users with courtesy, fairness and understanding. -/
def needsAssessmentAndRespect (c : Context) (personRequiresCoveredServices receivesAndAssessesNeeds courteousFairUnderstandingTreatment : Prop) : Prop :=
  c.sectionApplies "383" ∧
    (personRequiresCoveredServices ∧ receivesAndAssessesNeeds ∧ courteousFairUnderstandingTreatment)

/-- Section 384. Remote provision of an institutional service requires a verified statutory exception. -/
def remoteCareAuthorization (c : Context) (serviceSuppliedByOrForInstitution statutoryRemoteException : Prop) : Prop :=
  c.sectionApplies "384" ∧
    (serviceSuppliedByOrForInstitution ∧ statutoryRemoteException)

/-- Section 385. Selected local service access responsibility of a community service centre operator. -/
def communityCentreAccess (c : Context) (operatesLocalCommunityServiceCentre requiredPreventiveOrCurativeLocalService : Prop) : Prop :=
  c.sectionApplies "385" ∧
    (operatesLocalCommunityServiceCentre ∧ requiredPreventiveOrCurativeLocalService)

/-- Section 386. Santé Québec sets covered user admission and related procedures by regulation. -/
def userAdmissionRegulatoryAuthority (c : Context) (regulationMadeBySanteQuebec concernsCoveredAdmissionProcedure : Prop) : Prop :=
  c.sectionApplies "386" ∧
    (regulationMadeBySanteQuebec ∧ concernsCoveredAdmissionProcedure)

/-- Section 387. Senior officer ensures statutory standards in institutions with an emergency medicine department. -/
def emergencyDepartmentStandards (c : Context) (hasEmergencyMedicineDepartment mostSeniorOfficerEnsuresStandards : Prop) : Prop :=
  c.sectionApplies "387" ∧
    (hasEmergencyMedicineDepartment ∧ mostSeniorOfficerEnsuresStandards)

/-- Section 388. Institutions must comply with standards established or approved under section 387. -/
def approvedStandardsCompliance (c : Context) (approvedOrEstablishedUnder387 compliedWith : Prop) : Prop :=
  c.sectionApplies "388" ∧
    (approvedOrEstablishedUnder387 ∧ compliedWith)

/-- Section 389. Regulation specifies the user class and extent of intervention-plan duty. -/
def interventionPlanDuty (c : Context) (userInClassSpecifiedByRegulation planRequiredByRegulation : Prop) : Prop :=
  c.sectionApplies "389" ∧
    (userInClassSpecifiedByRegulation ∧ planRequiredByRegulation)

/-- Section 390. Extended-period services to prescribed user class gate the coordinated plan duty. -/
def extendedServicesPlanGate (c : Context) (userInPrescribedClass extendedCare meetsOtherStatutoryConditions : Prop) : Prop :=
  c.sectionApplies "390" ∧
    (userInPrescribedClass ∧ extendedCare ∧ meetsOtherStatutoryConditions)

/-- Section 391. Section 389 and 390 plans require statutory user participation. -/
def userPlanParticipation (c : Context) (planUnder389Or390 userParticipatesAsRequired : Prop) : Prop :=
  c.sectionApplies "391" ∧
    (planUnder389Or390 ∧ userParticipatesAsRequired)

/-- Section 392. Institution staff assigned to tasks are one class covered by the statutory duties. -/
def institutionAssignedPersonGate (c : Context) (personAssignedTasksInInstitution : Prop) : Prop :=
  c.sectionApplies "392" ∧
    (personAssignedTasksInInstitution)

/-- Section 393. Control measures are restricted to harm prevention and must be minimal, exceptional and adapted to the individual. -/
def controlMeasureLegalGate (c : Context) (preventsHarmToSelfOrOthers minimal exceptional tailoredToCondition : Prop) : Prop :=
  c.sectionApplies "393" ∧
    (preventsHarmToSelfOrOthers ∧ minimal ∧ exceptional ∧ tailoredToCondition)

/-- Section 394. Identifies institutions covered by the cross-reference to the protective confinement statute. -/
def protectiveConfinementInstitutionGate (c : Context) (institutionReferredToInSection6Or9 : Prop) : Prop :=
  c.sectionApplies "394" ∧
    (institutionReferredToInSection6Or9)

/-- Section 395. Ordinary medication provision gate uses regulatory notice and statutory list. -/
def listedMedicationOrdinaryGate (c : Context) (noticeOfCompliance onApplicableList : Prop) : Prop :=
  c.sectionApplies "395" ∧
    (noticeOfCompliance ∧ onApplicableList)

/-- Section 396. Off-list provision for specific medical necessity requires additional statutory authorization. -/
def specificNecessityMedicationGate (c : Context) (specificMedicalNecessity offList additionalAuthorizationVerified : Prop) : Prop :=
  c.sectionApplies "396" ∧
    (specificMedicalNecessity ∧ offList ∧ additionalAuthorizationVerified)

/-- Section 397. Authorized prescriber generally obtains prior written pharmacology committee authorization for section 396 medication. -/
def pharmacologyCommitteePriorWrittenApproval (c : Context) (prescriberAuthorized medicationCoveredBy396 priorWrittenCommitteeAuthorization : Prop) : Prop :=
  c.sectionApplies "397" ∧
    (prescriberAuthorized ∧ medicationCoveredBy396 ∧ priorWrittenCommitteeAuthorization)

/-- Section 398. Exceptional committee authorization uses verified statutory risk and reasoned professional attestation. -/
def pharmacologyExceptionAttestation (c : Context) (statutoryUrgencyRisk professionalAttestsAndDemonstratesNecessity : Prop) : Prop :=
  c.sectionApplies "398" ∧
    (statutoryUrgencyRisk ∧ professionalAttestsAndDemonstratesNecessity)

/-- Section 399. Send anonymized section 398 authorization decision to INESSS. -/
def pharmacologyAnonymizedDecisionTransmission (c : Context) (authorizationUnder398 decisionAnonymized sentToINESSS : Prop) : Prop :=
  c.sectionApplies "399" ∧
    (authorizationUnder398 ∧ decisionAnonymized ∧ sentToINESSS)

/-- Section 400. Emergency prior-approval exception includes prompt committee notice and justification. -/
def emergencyCommitteeNotice (c : Context) (verifiedEmergency authorizedPrescriber committeePromptlyInformed urgencyAndDecisionJustified : Prop) : Prop :=
  c.sectionApplies "400" ∧
    (verifiedEmergency ∧ authorizedPrescriber ∧ committeePromptlyInformed ∧ urgencyAndDecisionJustified)

/-- Section 401. Minister periodically updates the list after considering Institute recommendations. -/
def medicationListUpdate (c : Context) (periodicallyUpdatedByMinister considersInstituteRecommendations : Prop) : Prop :=
  c.sectionApplies "401" ∧
    (periodicallyUpdatedByMinister ∧ considersInstituteRecommendations)

/-- Section 402. List and updates take effect when published on the Régie website. -/
def medicationListPublicationDate (c : Context) (publishedOnRegieWebsite : Prop) (publicationDate effectiveDate : Nat) : Prop :=
  c.sectionApplies "402" ∧
    (publishedOnRegieWebsite ∧ effectiveDate = publicationDate)

/-- Section 403. Minister may enter a manufacturer agreement before adding a medication to the list. -/
def prelistingManufacturerAgreement (c : Context) (beforeEntryOnList agreementWithManufacturer : Prop) : Prop :=
  c.sectionApplies "403" ∧
    (beforeEntryOnList ∧ agreementWithManufacturer)

/-- Section 404. Temporary exclusion from section 396 is tied to making a listing agreement. -/
def listingTemporaryExclusion (c : Context) (purposeIsMakingListingAgreement exclusionTemporary : Prop) : Prop :=
  c.sectionApplies "404" ∧
    (purposeIsMakingListingAgreement ∧ exclusionTemporary)

/-- Section 405. Annual aggregate publication requires at least three active agreements with different manufacturers. -/
def aggregateListingPaymentsPublication (c : Context) (agreementsWithDifferentManufacturers : Nat) : Prop :=
  c.sectionApplies "405" ∧
    (3 ≤ agreementsWithDifferentManufacturers)

/-- Section 406. Ministerial designation is drawn from institutions recognized under French language charter. -/
def designatedLanguageServices (c : Context) (recognizedUnderCharter29_1 designatedByMinister : Prop) : Prop :=
  c.sectionApplies "406" ∧
    (recognizedUnderCharter29_1 ∧ designatedByMinister)

/-- Section 407. New services within specified resource or equipment criteria require ministerial authorization. -/
def newSpecializedServiceGate (c : Context) (newServiceRequiresResourcesSpecifiedByMinister ministerialAuthorization : Prop) : Prop :=
  c.sectionApplies "407" ∧
    (newServiceRequiresResourcesSpecifiedByMinister ∧ ministerialAuthorization)

/-- Section 408. Public institution’s language accessibility duty takes resources into account. -/
def publicLanguageAccessibility (c : Context) (publicInstitution takesAvailableResourcesIntoAccount : Prop) : Prop :=
  c.sectionApplies "408" ∧
    (publicInstitution ∧ takesAvailableResourcesIntoAccount)

/-- Section 409. Territorial institutions have responsibility for local network territories in their region. -/
def territorialInstitutionResponsibility (c : Context) (localNetworkInInstitutionsRegion : Prop) : Prop :=
  c.sectionApplies "409" ∧
    (localNetworkInInstitutionsRegion)

/-- Section 410. Territorial institution informs local users of offered services. -/
def territorialUserInformation (c : Context) (usersInTerritory informedOfOfferedServices : Prop) : Prop :=
  c.sectionApplies "410" ∧
    (usersInTerritory ∧ informedOfOfferedServices)

/-- Section 411. President and executive director has territorial planning responsibility for each assigned territory. -/
def territorialPlanningDuty (c : Context) (territoryUnderInstitutionResponsibility executiveResponsibleForTerritorialPlan : Prop) : Prop :=
  c.sectionApplies "411" ∧
    (territoryUnderInstitutionResponsibility ∧ executiveResponsibleForTerritorialPlan)

/-- Section 412. Executive ensures service supply responsive to local health and social needs. -/
def territorialServiceSupply (c : Context) (servicesRequiredGivenTerritorialNeeds executiveEnsuresSupply : Prop) : Prop :=
  c.sectionApplies "412" ∧
    (servicesRequiredGivenTerritorialNeeds ∧ executiveEnsuresSupply)

/-- Section 413. Function of acting on determinants of health and well-being to improve offered services. -/
def territorialDeterminantsMandate (c : Context) (measuresAddressHealthAndWellbeingDeterminants : Prop) : Prop :=
  c.sectionApplies "413" ∧
    (measuresAddressHealthAndWellbeingDeterminants)

/-- Section 414. Executive makes the plan implementation report public. -/
def territorialImplementationReport (c : Context) (reportOnSpecifiedPlan implementationReportPublished : Prop) : Prop :=
  c.sectionApplies "414" ∧
    (reportOnSpecifiedPlan ∧ implementationReportPublished)

/-- Section 415. Santé Québec develops English-language access program for population served. -/
def englishAccessProgram (c : Context) (developedBySanteQuebec servesEnglishSpeakingPopulation : Prop) : Prop :=
  c.sectionApplies "415" ∧
    (developedBySanteQuebec ∧ servesEnglishSpeakingPopulation)

/-- Section 416. National access committee formed by regulation to advise government. -/
def nationalEnglishAccessCommittee (c : Context) (formedUnderGovernmentRegulation providesGovernmentOpinion : Prop) : Prop :=
  c.sectionApplies "416" ∧
    (formedUnderGovernmentRegulation ∧ providesGovernmentOpinion)

/-- Section 417. Regional access committees formed under regulation within Santé Québec. -/
def regionalAccessCommittees (c : Context) (formedUnderSanteQuebecRegulation establishedWithinSanteQuebec : Prop) : Prop :=
  c.sectionApplies "417" ∧
    (formedUnderSanteQuebecRegulation ∧ establishedWithinSanteQuebec)

/-- Section 418. Regional committee has 7–11 representative members. -/
def regionalAccessCommitteeSize (c : Context) (members : Nat) (representative : Prop) : Prop :=
  c.sectionApplies "418" ∧
    (7 ≤ members ∧ members ≤ 11 ∧ representative)

/-- Section 419. Public institution facilitates ethnocultural access with representatives and regional institutions. -/
def ethnoculturalAccessCollaboration (c : Context) (publicInstitution worksWithCommunityBodiesAndRegionalInstitutions : Prop) : Prop :=
  c.sectionApplies "419" ∧
    (publicInstitution ∧ worksWithCommunityBodiesAndRegionalInstitutions)

/-- Section 420. Ministerial regulation provides national committee advising the Minister. -/
def nationalEthnoculturalAdvisoryCommittee (c : Context) (ministerRegulation formsNationalCommittee advisingMinister : Prop) : Prop :=
  c.sectionApplies "420" ∧
    (ministerRegulation ∧ formsNationalCommittee ∧ advisingMinister)

/-- Section 421. Santé Québec promotes teaching, research and innovation. -/
def researchTeachingMandate (c : Context) (santeQuebecPromotesTeachingResearchInnovation : Prop) : Prop :=
  c.sectionApplies "421" ∧
    (santeQuebecPromotesTeachingResearchInnovation)

/-- Section 422. Institution executive needs the prescribed approvals for the covered contract. -/
def institutionExecutiveEducationContract (c : Context) (boardAuthorization ministerialAuthorization : Prop) : Prop :=
  c.sectionApplies "422" ∧
    (boardAuthorization ∧ ministerialAuthorization)

/-- Section 423. Section 422 contract rule extends with necessary adaptations to grouped or private institutions. -/
def educationContractsAdapted (c : Context) (groupedOrPrivateInstitution necessaryModificationsMade : Prop) : Prop :=
  c.sectionApplies "423" ∧
    (groupedOrPrivateInstitution ∧ necessaryModificationsMade)

/-- Section 424. Education contract terms conform to established principles and general rules. -/
def educationContractConsistency (c : Context) (section422Contract consistentWithEstablishedPrinciplesAndRules : Prop) : Prop :=
  c.sectionApplies "424" ∧
    (section422Contract ∧ consistentWithEstablishedPrinciplesAndRules)

/-- Section 425. Senior officer of university-affiliated institution assigns status for qualifying doctoral degree holder. -/
def medicalResidentStatusActor (c : Context) (affiliatedInstitution mostSeniorOfficerAssignsStatus qualifyingDegree : Prop) : Prop :=
  c.sectionApplies "425" ∧
    (affiliatedInstitution ∧ mostSeniorOfficerAssignsStatus ∧ qualifyingDegree)

/-- Section 426. Designation power follows consultation with economic and higher education ministers. -/
def universityDesignationConsultations (c : Context) (consultedEconomicMinister consultedHigherEducationMinister : Prop) : Prop :=
  c.sectionApplies "426" ∧
    (consultedEconomicMinister ∧ consultedHigherEducationMinister)

/-- Section 427. Ministerial designation power requires economic and higher education minister consultations. -/
def affiliationDesignationConsultations (c : Context) (consultedEconomicMinister consultedHigherEducationMinister : Prop) : Prop :=
  c.sectionApplies "427" ∧
    (consultedEconomicMinister ∧ consultedHigherEducationMinister)

/-- Section 428. Scope defined by premises carrying on designated services. -/
def designatedSpecializedPremises (c : Context) (premisesProvideServicesCoveredByDesignation : Prop) : Prop :=
  c.sectionApplies "428" ∧
    (premisesProvideServicesCoveredByDesignation)

/-- Section 429. University designation or approved research centre management can bring institution within the provision. -/
def designatedResearchInstitutionGate (c : Context) (isUniversityInstitute isUniversityHospitalCentre managesApprovedResearchCentre : Prop) : Prop :=
  c.sectionApplies "429" ∧
    (isUniversityInstitute ∨ isUniversityHospitalCentre ∨ managesApprovedResearchCentre)

/-- Section 430. Chapter extends to both territories cross-referenced in S-4.2. -/
def universityNetworkTerritorialExtension (c : Context) (territoryUnder530_1 territoryUnder530_89 : Prop) : Prop :=
  c.sectionApplies "430" ∧
    (territoryUnder530_1 ∨ territoryUnder530_89)

/-- Section 431. Territorial division by Minister in collaboration with higher education minister. -/
def ministerUniversityNetworkDivision (c : Context) (higherEducationMinisterCollaborates territorialDivisionMade : Prop) : Prop :=
  c.sectionApplies "431" ∧
    (higherEducationMinisterCollaborates ∧ territorialDivisionMade)

/-- Section 432. Public institution with facilities in network territory is a member class. -/
def universityNetworkPublicInstitutionMembership (c : Context) (publicInstitution facilitiesInNetworkTerritory : Prop) : Prop :=
  c.sectionApplies "432" ∧
    (publicInstitution ∧ facilitiesInNetworkTerritory)

/-- Section 433. Management committee directs integrated university network activities. -/
def universityNetworkCommitteeDirection (c : Context) (networkActivitiesDirectedByManagementCommittee : Prop) : Prop :=
  c.sectionApplies "433" ∧
    (networkActivitiesDirectedByManagementCommittee)

/-- Section 434. Executive role turns on the designated Santé Québec institution in the network. -/
def universityNetworkExecutiveRole (c : Context) (presidentExecutiveDirectorOfDesignatedInstitution : Prop) : Prop :=
  c.sectionApplies "434" ∧
    (presidentExecutiveDirectorOfDesignatedInstitution)

/-- Section 435. Committee president calls and chairs meetings. -/
def networkMeetingChairDuties (c : Context) (presidentCallsAndChairsMeetings : Prop) : Prop :=
  c.sectionApplies "435" ∧
    (presidentCallsAndChairsMeetings)

/-- Section 436. Network management committee may adopt bylaws governing its meetings. -/
def networkCommitteeMeetingsBylaw (c : Context) (managementCommittee adoptsMeetingsBylaw : Prop) : Prop :=
  c.sectionApplies "436" ∧
    (managementCommittee ∧ adoptsMeetingsBylaw)

/-- Section 437. Network proposals go to Santé Québec or Minister according to subject. -/
def universityNetworkProposals (c : Context) (proposalToSanteQuebec proposalToMinister : Prop) : Prop :=
  c.sectionApplies "437" ∧
    (proposalToSanteQuebec ∨ proposalToMinister)

/-- Section 438. Selected gate combines network participation and designation. -/
def universityNetworkDesignatedInstitutionGate (c : Context) (networkMember eligibleUniversityDesignation : Prop) : Prop :=
  c.sectionApplies "438" ∧
    (networkMember ∧ eligibleUniversityDesignation)

/-- Section 439. Santé Québec forms territorial family and specialized medicine departments for each region. -/
def regionalTerritorialDepartments (c : Context) (santeQuebecFormsFamilyDepartment formsSpecializedDepartment : Prop) : Prop :=
  c.sectionApplies "439" ∧
    (santeQuebecFormsFamilyDepartment ∧ formsSpecializedDepartment)

/-- Section 440. Parity committee appoints physician director from the statutory slate of three. -/
def territorialDepartmentDirectorSelection (c : Context) (physicianAmongThreeCandidates appointedByParityCommittee : Prop) : Prop :=
  c.sectionApplies "440" ∧
    (physicianAmongThreeCandidates ∧ appointedByParityCommittee)

/-- Section 441. Three Santé Québec designees on the parity committee. -/
def parityCommitteeDelegation (c : Context) (santeQuebecDesignates : Nat) : Prop :=
  c.sectionApplies "441" ∧
    (santeQuebecDesignates = 3)

/-- Section 442. Santé Québec representative on the supervisory committee ensures department carries out its responsibilities. -/
def santeQuebecSupervisorMonitoring (c : Context) (representativeMemberOfSupervisoryCommittee ensuresDepartmentFunctions : Prop) : Prop :=
  c.sectionApplies "442" ∧
    (representativeMemberOfSupervisoryCommittee ∧ ensuresDepartmentFunctions)

/-- Section 443. Physician director is responsible for exercise of department functions. -/
def territorialDirectorResponsibility (c : Context) (physicianDirectsDepartment ensuresExerciseOfFunctions : Prop) : Prop :=
  c.sectionApplies "443" ∧
    (physicianDirectsDepartment ∧ ensuresExerciseOfFunctions)

/-- Section 444. Territorial department functions exercised by supervisory committee. -/
def territorialSupervisoryCommitteeFunctions (c : Context) (territorialDepartmentFunctionsExercisedBySupervisoryCommittee : Prop) : Prop :=
  c.sectionApplies "444" ∧
    (territorialDepartmentFunctionsExercisedBySupervisoryCommittee)

/-- Section 445. Supervisory committee may make internal management bylaws. -/
def territorialCommitteeInternalBylaw (c : Context) (supervisoryCommitteeAdoptsInternalBylaw : Prop) : Prop :=
  c.sectionApplies "445" ∧
    (supervisoryCommitteeAdoptsInternalBylaw)

/-- Section 445.1. Executive may designate a replacement actor for persistent committee failure where service access or quality depends on it. -/
def territorialCommitteeInterventionGate (c : Context) (attachedInstitutionExecutive repeatedOrContinuousFailure serviceAccessOrQualityDependsOnIntervention : Prop) : Prop :=
  c.sectionApplies "445.1" ∧
    (attachedInstitutionExecutive ∧ repeatedOrContinuousFailure ∧ serviceAccessOrQualityDependsOnIntervention)

/-- Section 446. One-department rule for territorial family medicine membership. -/
def singleFamilyMedicineDepartmentGate (c : Context) (regionalFamilyDepartments : Nat) : Prop :=
  c.sectionApplies "446" ∧
    (regionalFamilyDepartments = 1)

/-- Section 447. Department develops and submits organization of family medicine to Santé Québec representative. -/
def familyMedicineOrganizationSubmission (c : Context) (developedByTerritorialDepartment submittedToSanteQuebecRepresentative : Prop) : Prop :=
  c.sectionApplies "447" ∧
    (developedByTerritorialDepartment ∧ submittedToSanteQuebecRepresentative)

/-- Section 448. Family medicine department sets implementation measurement objectives. -/
def familyMedicineObjectives (c : Context) (departmentSetsImplementationMeasurementObjectives : Prop) : Prop :=
  c.sectionApplies "448" ∧
    (departmentSetsImplementationMeasurementObjectives)

/-- Section 449. Territorial family department carries out statutory functions. -/
def familyMedicineStatutoryFunctions (c : Context) (territorialFamilyDepartment exercisingListedFunction : Prop) : Prop :=
  c.sectionApplies "449" ∧
    (territorialFamilyDepartment ∧ exercisingListedFunction)

/-- Section 450. Three elected physicians on family medicine supervisory committee. -/
def familySupervisoryElectedPhysicians (c : Context) (electedPhysicians : Nat) : Prop :=
  c.sectionApplies "450" ∧
    (electedPhysicians = 3)

/-- Section 451. Supervisory composition subject to rules additional to section 450. -/
def familySupervisorAdditionalRules (c : Context) (familyMedicineCommittee additionalCompositionRulesVerified : Prop) : Prop :=
  c.sectionApplies "451" ∧
    (familyMedicineCommittee ∧ additionalCompositionRulesVerified)

/-- Section 452. One-department rule for territorial specialized medicine membership. -/
def singleSpecializedMedicineDepartmentGate (c : Context) (regionalSpecializedDepartments : Nat) : Prop :=
  c.sectionApplies "452" ∧
    (regionalSpecializedDepartments = 1)

/-- Section 453. Specialized department develops organization of services offered by its physicians. -/
def specializedMedicineOrganization (c : Context) (territorialSpecializedDepartment developsOrganizationForDepartmentPhysicians : Prop) : Prop :=
  c.sectionApplies "453" ∧
    (territorialSpecializedDepartment ∧ developsOrganizationForDepartmentPhysicians)

/-- Section 454. Specialized medicine department sets implementation measurement objectives. -/
def specializedMedicineObjectives (c : Context) (departmentSetsImplementationMeasurementObjectives : Prop) : Prop :=
  c.sectionApplies "454" ∧
    (departmentSetsImplementationMeasurementObjectives)

/-- Section 454.1. Specialized department reports specified service-needs assessment to Santé Québec. -/
def specializedNeedsAssessmentReport (c : Context) (reportOnSpecifiedNeedsAssessment deliveredToSanteQuebec : Prop) : Prop :=
  c.sectionApplies "454.1" ∧
    (reportOnSpecifiedNeedsAssessment ∧ deliveredToSanteQuebec)

/-- Section 455. Territorial specialized department carries out statutory functions. -/
def specializedMedicineStatutoryFunctions (c : Context) (territorialSpecializedDepartment exercisingListedFunction : Prop) : Prop :=
  c.sectionApplies "455" ∧
    (territorialSpecializedDepartment ∧ exercisingListedFunction)

/-- Section 456. Three elected physicians on specialized medicine supervisory committee. -/
def specializedSupervisoryElectedPhysicians (c : Context) (electedPhysicians : Nat) : Prop :=
  c.sectionApplies "456" ∧
    (electedPhysicians = 3)

/-- Section 457. Supervisory composition subject to rules additional to section 456. -/
def specializedSupervisorAdditionalRules (c : Context) (specializedMedicineCommittee additionalCompositionRulesVerified : Prop) : Prop :=
  c.sectionApplies "457" ∧
    (specializedMedicineCommittee ∧ additionalCompositionRulesVerified)

/-- Section 458. Santé Québec forms territorial pharmaceutical committee for each region. -/
def regionalPharmaceuticalCommittee (c : Context) (committeeFormedBySanteQuebec forHealthRegion : Prop) : Prop :=
  c.sectionApplies "458" ∧
    (committeeFormedBySanteQuebec ∧ forHealthRegion)

/-- Section 459. Default committee territory is the health region. -/
def pharmaceuticalCommitteeDefaultTerritory (c : Context) (singleCommittee territoryCorrespondsToHealthRegion : Prop) : Prop :=
  c.sectionApplies "459" ∧
    (singleCommittee ∧ territoryCorrespondsToHealthRegion)

/-- Section 460. Territorial owner pharmacists are represented on committee. -/
def pharmaceuticalCommitteeOwnerRepresentation (c : Context) (ownerPharmacistsInTerritoryRepresented : Prop) : Prop :=
  c.sectionApplies "460" ∧
    (ownerPharmacistsInTerritoryRepresented)

/-- Section 461. Committee appointment, tenure and specified operational rules are prescribed. -/
def pharmaceuticalCommitteeAppointmentProcedure (c : Context) (appointmentTermAndOperationRulesVerified : Prop) : Prop :=
  c.sectionApplies "461" ∧
    (appointmentTermAndOperationRulesVerified)

/-- Section 462. Territorial pharmaceutical committee acts under president and executive director. -/
def pharmaceuticalCommitteeReportingAuthority (c : Context) (committeeActsUnderExecutiveAuthority : Prop) : Prop :=
  c.sectionApplies "462" ∧
    (committeeActsUnderExecutiveAuthority)

/-- Section 463. Annual reporting responsibility lies with executive of attached institution. -/
def pharmaceuticalCommitteeAnnualReportingActor (c : Context) (executiveOfPublicInstitutionToWhichCommitteeAttached annualReport : Prop) : Prop :=
  c.sectionApplies "463" ∧
    (executiveOfPublicInstitutionToWhichCommitteeAttached ∧ annualReport)

/-- Section 464. Government annually determines postgraduate medical residency positions. -/
def annualMedicalResidentPositions (c : Context) (determinedByGovernment annually postDoctoral : Prop) : Prop :=
  c.sectionApplies "464" ∧
    (determinedByGovernment ∧ annually ∧ postDoctoral)

/-- Section 465. Government annually determines medical school seats. -/
def annualMedicalSchoolSeats (c : Context) (governmentDeterminesSeats annually doctoralProgram : Prop) : Prop :=
  c.sectionApplies "465" ∧
    (governmentDeterminesSeats ∧ annually ∧ doctoralProgram)

/-- Section 466. Section governs residential positions and doctoral seats from sections 464 and 465. -/
def medicalTrainingAllocationGate (c : Context) (postdoctoralPositionsUnder464 doctoralSeatsUnder465 : Prop) : Prop :=
  c.sectionApplies "466" ∧
    (postdoctoralPositionsUnder464 ∨ doctoralSeatsUnder465)

/-- Section 467. Prior authorization gate for family physician’s participation in a covered agreement. -/
def familyPhysicianAgreementApproval (c : Context) (familyPhysicianSeekingParticipation agreementCoveredByHealthInsuranceAct19 requiredAuthorization : Prop) : Prop :=
  c.sectionApplies "467" ∧
    (familyPhysicianSeekingParticipation ∧ agreementCoveredByHealthInsuranceAct19 ∧ requiredAuthorization)

/-- Section 468. Santé Québec establishes the specified activities by family medicine territory. -/
def familyTerritorialActivities (c : Context) (santeQuebecEstablishesSpecificActivities forFamilyDistrict : Prop) : Prop :=
  c.sectionApplies "468" ∧
    (santeQuebecEstablishesSpecificActivities ∧ forFamilyDistrict)

/-- Section 469. Application submitted to Santé Québec which sends the applicant a list of activities. -/
def physicianAgreementApplicationRoute (c : Context) (physicianAppliesToSanteQuebec santeQuebecProvidesActivityList : Prop) : Prop :=
  c.sectionApplies "469" ∧
    (physicianAppliesToSanteQuebec ∧ santeQuebecProvidesActivityList)

/-- Section 470. Written undertaking to carry out selected activities for authorization to participate. -/
def physicianWrittenUndertaking (c : Context) (writtenUndertakingForSpecifiedActivities : Prop) : Prop :=
  c.sectionApplies "470" ∧
    (writtenUndertakingForSpecifiedActivities)

/-- Section 471. Continuing undertaking while complied with and before discharge. -/
def physicianContinuingUndertaking (c : Context) (undertakingRespected discharged : Prop) : Prop :=
  c.sectionApplies "471" ∧
    (undertakingRespected ∧ ¬ discharged)

/-- Section 472. Santé Québec may periodically review the undertaking in accordance with the agreement. -/
def physicianUndertakingReview (c : Context) (reviewBySanteQuebec meetsAgreementTerms : Prop) : Prop :=
  c.sectionApplies "472" ∧
    (reviewBySanteQuebec ∧ meetsAgreementTerms)

/-- Section 473. Termination trigger when Santé Québec considers undertaking no longer respected. -/
def physicianUndertakingTermination (c : Context) (santeQuebecConsidersUndertakingNoLongerRespected : Prop) : Prop :=
  c.sectionApplies "473" ∧
    (santeQuebecConsidersUndertakingNoLongerRespected)

/-- Section 474. Refusal or termination may be submitted to arbitration by dissatisfied physicians. -/
def physicianParticipationArbitration (c : Context) (physicianDissatisfied refusal termination : Prop) : Prop :=
  c.sectionApplies "474" ∧
    (physicianDissatisfied ∧ (refusal ∨ termination))

/-- Section 475. Specialists in covered specialty fall within statutory participation requirements. -/
def specialistAgreementApprovalGate (c : Context) (medicalSpecialist inSpecialtyCoveredByAgreement : Prop) : Prop :=
  c.sectionApplies "475" ∧
    (medicalSpecialist ∧ inSpecialtyCoveredByAgreement)

/-- Section 476. Santé Québec establishes specified activities by specialized medicine territory. -/
def specializedTerritorialActivities (c : Context) (santeQuebecEstablishesSpecificActivities forSpecializedDistrict : Prop) : Prop :=
  c.sectionApplies "476" ∧
    (santeQuebecEstablishesSpecificActivities ∧ forSpecializedDistrict)

/-- Section 477. Sections 469–474 apply to covered specialists with necessary adaptations. -/
def specialistParticipationAdaptations (c : Context) (specialistUnder475 necessaryAdaptationsMade : Prop) (source : Nat) : Prop :=
  c.sectionApplies "477" ∧
    (specialistUnder475 ∧ necessaryAdaptationsMade ∧ 469 ≤ source ∧ source ≤ 474)

/-- Section 478. Santé Québec establishes a staffing plan for each territory covered by section 446 or 452. -/
def territorialStaffingPlanDuty (c : Context) (coveredDepartmentTerritory planPreparedBySanteQuebec : Prop) : Prop :=
  c.sectionApplies "478" ∧
    (coveredDepartmentTerritory ∧ planPreparedBySanteQuebec)

/-- Section 479. Territorial medical staffing plan submitted for ministerial approval with or without amendment. -/
def territorialStaffingMinisterialReview (c : Context) (submittedToMinister approvedByMinister : Prop) : Prop :=
  c.sectionApplies "479" ∧
    (submittedToMinister ∧ approvedByMinister)

/-- Section 480. Ministerial directives concerning territorial medical staffing bind Santé Québec. -/
def bindingTerritorialStaffingDirectives (c : Context) (ministerIssued concernsTerritorialStaffingPlan : Prop) : Prop :=
  c.sectionApplies "480" ∧
    (ministerIssued ∧ concernsTerritorialStaffingPlan)

/-- Section 481. RAMQ-paid physician practising in a regional private facility bound by the specified Health Insurance Act agreement. -/
def regionalPhysicianAgreementApplication (c : Context) (physicianInRegion ramqRemunerated practisesInPrivateFacility : Prop) : Prop :=
  c.sectionApplies "481" ∧
    (physicianInRegion ∧ ramqRemunerated ∧ practisesInPrivateFacility)

/-- Section 482. Institution staffing plans are approved by chief executive after minister approves territorial plan. -/
def institutionStaffingPlanApprovalSequence (c : Context) (ministerApprovedTerritorialPlan chiefExecutiveApprovesLocalPlan : Prop) : Prop :=
  c.sectionApplies "482" ∧
    (ministerApprovedTerritorialPlan ∧ chiefExecutiveApprovesLocalPlan)

/-- Section 483. Covered appointment departure authorization entails corresponding departure from territorial plan. -/
def authorizedStaffingDeparture (c : Context) (authorizedInstitutionStaffingDepartureUnder250 : Prop) : Prop :=
  c.sectionApplies "483" ∧
    (authorizedInstitutionStaffingDepartureUnder250)

/-- Section 483.1. National plan required for each specialty with services identified for each local network territory. -/
def nationalSpecialtyCoveragePlan (c : Context) (planPerSpecialty identifiesServicesByLocalTerritory : Prop) : Prop :=
  c.sectionApplies "483.1" ∧
    (planPerSpecialty ∧ identifiesServicesByLocalTerritory)

/-- Section 483.2. Ministerial approval of national specialty coverage plan with or without amendments. -/
def nationalSpecialtyPlanReview (c : Context) (submittedToMinister approvedByMinister : Prop) : Prop :=
  c.sectionApplies "483.2" ∧
    (submittedToMinister ∧ approvedByMinister)

/-- Section 483.3. Ministerial directives on national specialty coverage plans bind Santé Québec. -/
def bindingNationalSpecialtyDirectives (c : Context) (ministerIssued concernsNationalSpecialtyCoverage : Prop) : Prop :=
  c.sectionApplies "483.3" ∧
    (ministerIssued ∧ concernsNationalSpecialtyCoverage)

/-- Section 484. Part extends with modifications to territory under Part IV.3 of S-4.2. -/
def partTerritorialExtension (c : Context) (territoryUnderPartIV3 necessaryModificationsMade : Prop) : Prop :=
  c.sectionApplies "484" ∧
    (territoryUnderPartIV3 ∧ necessaryModificationsMade)

/-- Section 485. Santé Québec may contract with private institution where it considers regional needs justify it. -/
def privateServiceAgreementThreshold (c : Context) (privateInstitution needsOfRegionJustifyAgreement : Prop) : Prop :=
  c.sectionApplies "485" ∧
    (privateInstitution ∧ needsOfRegionJustifyAgreement)

/-- Section 486. General private financing terms determined by Minister with Treasury Board approval. -/
def generalPrivateFundingTerms (c : Context) (determinedByMinister treasuryBoardApproval : Prop) : Prop :=
  c.sectionApplies "486" ∧
    (determinedByMinister ∧ treasuryBoardApproval)

/-- Section 487. Section 59 applies with modifications to private institutions under agreement. -/
def privateAgreementSection59Adaptation (c : Context) (privateInstitutionUnderAgreement necessaryModificationsMade : Prop) (source : Nat) : Prop :=
  c.sectionApplies "487" ∧
    (privateInstitutionUnderAgreement ∧ necessaryModificationsMade ∧ source = 59)

/-- Section 488. Prior Santé Québec authorization for acquisition, alienation or hypothecation of immovable by institution under agreement. -/
def privateAgreementRealtyAuthorization (c : Context) (privateInstitutionUnderAgreement acquiresAlienatesOrHypothecatesImmovable priorAuthorization : Prop) : Prop :=
  c.sectionApplies "488" ∧
    (privateInstitutionUnderAgreement ∧ acquiresAlienatesOrHypothecatesImmovable ∧ priorAuthorization)

/-- Section 489. Treasury Board delegation takes effect on fifteenth day after publication in Québec Gazette. -/
def delegationEffectiveDate (c : Context) (gazettePublished : Prop) (daysAfterPublication : Nat) : Prop :=
  c.sectionApplies "489" ∧
    (gazettePublished ∧ daysAfterPublication = 15)

/-- Section 490. Asset maintenance exempt from section 488 regardless of cost or financing. -/
def assetMaintenanceException (c : Context) (workMeetsAssetMaintenanceDefinition : Prop) : Prop :=
  c.sectionApplies "490" ∧
    (workMeetsAssetMaintenanceDefinition)

/-- Section 491. Contract lacks required authorization and is absolutely null. -/
def privateAgreementAbsoluteNullity (c : Context) (privateInstitutionUnderAgreement authorizationRequired priorAuthorizationObtained : Prop) : Prop :=
  c.sectionApplies "491" ∧
    (privateInstitutionUnderAgreement ∧ authorizationRequired ∧ ¬ priorAuthorizationObtained)

/-- Section 492. Covered contribution conditioned on a project requires prior Santé Québec authorization. -/
def privateAgreementConditionalContribution (c : Context) (qualifyingProjectCondition priorAuthorization : Prop) : Prop :=
  c.sectionApplies "492" ∧
    (qualifyingProjectCondition ∧ priorAuthorization)

/-- Section 493. Santé Québec publishes and keeps a common financial management manual current. -/
def privateAgreementFinancialManual (c : Context) (santeQuebecPublishesAndUpdatesManual : Prop) : Prop :=
  c.sectionApplies "493" ∧
    (santeQuebecPublishesAndUpdatesManual)

/-- Section 494. Next fiscal year's operating budget sent before April 1. -/
def privateAgreementBudgetDeadline (c : Context) (nextFiscalYearBudgetSent : Prop) (monthDay : Nat) : Prop :=
  c.sectionApplies "494" ∧
    (nextFiscalYearBudgetSent ∧ monthDay < 401)

/-- Section 495. Fiscal year end is March 31. -/
def privateAgreementFiscalYearEnd (c : Context) (monthDay : Nat) : Prop :=
  c.sectionApplies "495" ∧
    (monthDay = 331)

/-- Section 496. Budget use and operations reports sent with the form and frequency fixed by Santé Québec. -/
def privateAgreementBudgetReports (c : Context) (sentToSanteQuebec prescribedFormAndIntervals budgetUseAndOperationCovered : Prop) : Prop :=
  c.sectionApplies "496" ∧
    (sentToSanteQuebec ∧ prescribedFormAndIntervals ∧ budgetUseAndOperationCovered)

/-- Section 497. Annual audit of books and accounts. -/
def privateAgreementYearlyAudit (c : Context) (privateInstitutionUnderAgreement booksAndAccountsAuditedAnnually : Prop) : Prop :=
  c.sectionApplies "497" ∧
    (privateInstitutionUnderAgreement ∧ booksAndAccountsAuditedAnnually)

/-- Section 498. Appoint current-year auditor before September 30. -/
def privateAgreementAuditorAppointment (c : Context) (authorizedActor appointsCurrentYearAuditor : Prop) (monthDay : Nat) : Prop :=
  c.sectionApplies "498" ∧
    (authorizedActor ∧ appointsCurrentYearAuditor ∧ monthDay < 930)

/-- Section 499. Fill early vacancy at next sitting. -/
def privateAgreementAuditorVacancy (c : Context) (auditorLeavesBeforeTermEnd vacancyFilledAtNextSitting : Prop) : Prop :=
  c.sectionApplies "499" ∧
    (auditorLeavesBeforeTermEnd ∧ vacancyFilledAtNextSitting)

/-- Section 500. Custodian facilitates auditor’s examination of covered accounting documents. -/
def privateAgreementAuditorRecordsAccess (c : Context) (auditorActingInFunctions custodianFacilitatesExamination : Prop) : Prop :=
  c.sectionApplies "500" ∧
    (auditorActingInFunctions ∧ custodianFacilitatesExamination)

/-- Section 501. Financial report audit covers the fiscal year of appointment. -/
def privateAgreementAuditedPeriod (c : Context) (auditedFiscalYear appointmentFiscalYear : Nat) : Prop :=
  c.sectionApplies "501" ∧
    (auditedFiscalYear = appointmentFiscalYear)

/-- Section 502. Audit report goes to the board or authorization holder according to legal status. -/
def privateAgreementAuditReportRecipient (c : Context) (institutionIsLegalPerson : Bool) (sentToBoard sentToAuthorizationHolder : Prop) : Prop :=
  c.sectionApplies "502" ∧
    (if institutionIsLegalPerson then sentToBoard else sentToAuthorizationHolder)

/-- Section 503. Prior fiscal year annual financial report submitted to Santé Québec by June 30. -/
def privateAgreementAnnualFinancialReport (c : Context) (priorYearFinancialReportSentToSanteQuebec : Prop) (monthDay : Nat) : Prop :=
  c.sectionApplies "503" ∧
    (priorYearFinancialReportSentToSanteQuebec ∧ monthDay ≤ 630)

/-- Section 504. Santé Québec subsidy uses allocated funds and a section 114 program for an eligible recipient. -/
def communitySubsidyAuthority (c : Context) (approvedAssistanceProgram fundsAllocatedByMinister recipientStatutorilyEligible : Prop) : Prop :=
  c.sectionApplies "504" ∧
    (approvedAssistanceProgram ∧ fundsAllocatedByMinister ∧ recipientStatutorilyEligible)

/-- Section 505. Community subsidy recipients retain autonomy over orientation, policies and approaches. -/
def communitySubsidyAutonomy (c : Context) (recipientOfChapterSubsidy : Prop) : Prop :=
  c.sectionApplies "505" ∧
    (recipientOfChapterSubsidy)

/-- Section 506. Activity and financial reports due within four months after fiscal year-end. -/
def communitySubsidyReporting (c : Context) (qualifyingSubsidy reportsActivityAndFinances : Prop) (monthsAfterFiscalEnd : Nat) : Prop :=
  c.sectionApplies "506" ∧
    (qualifyingSubsidy ∧ reportsActivityAndFinances ∧ monthsAfterFiscalEnd ≤ 4)

/-- Section 507. For Minister-issued subsidy the retained reporting obligations run to the Minister. -/
def ministerialCommunitySubsidyReporting (c : Context) (ministerSubsidyToSection504Recipient reportsSentToMinister : Prop) : Prop :=
  c.sectionApplies "507" ∧
    (ministerSubsidyToSection504Recipient ∧ reportsSentToMinister)

/-- Section 508. Allowance supports obtaining services by section 520 agreement or directly supplying covered services. -/
def communityAllowancePurpose (c : Context) (communityOrganization allowanceObtainsCoveredServicesUnder520 allowanceEnablesProvisionOfCoveredServices : Prop) : Prop :=
  c.sectionApplies "508" ∧
    (communityOrganization ∧ (allowanceObtainsCoveredServicesUnder520 ∨ allowanceEnablesProvisionOfCoveredServices))

/-- Section 509. Only chapter-accredited community organization may receive section 508 allowance. -/
def communityAllowanceAccreditationGate (c : Context) (organizationHoldsChapterAccreditation : Prop) : Prop :=
  c.sectionApplies "509" ∧
    (organizationHoldsChapterAccreditation)

/-- Section 510. Community organization satisfying ministerial requirements is eligible for accreditation. -/
def communityAccreditationEligibility (c : Context) (communityOrganization meetsMinisterialRequirements : Prop) : Prop :=
  c.sectionApplies "510" ∧
    (communityOrganization ∧ meetsMinisterialRequirements)

/-- Section 511. Apply to Santé Québec for discretionary issuance upon satisfaction of ministerial requirements. -/
def communityAccreditationApplication (c : Context) (applicationSentToSanteQuebec ministerialRequirementsMet : Prop) : Prop :=
  c.sectionApplies "511" ∧
    (applicationSentToSanteQuebec ∧ ministerialRequirementsMet)

/-- Section 512. Ordinary continuation requires compliance with the Act and both authorities' requirements. -/
def communityAccreditationContinuation (c : Context) (holderCompliesWithAct meetsMinisterialRequirements meetsSanteQuebecConditions : Prop) : Prop :=
  c.sectionApplies "512" ∧
    (holderCompliesWithAct ∧ meetsMinisterialRequirements ∧ meetsSanteQuebecConditions)

/-- Section 513. Prior written notice for specified changes affecting an accreditation holder. -/
def communityAccreditationChangeNotice (c : Context) (coveredChange noticeInWriting noticeBeforeChange : Prop) : Prop :=
  c.sectionApplies "513" ∧
    (coveredChange ∧ noticeInWriting ∧ noticeBeforeChange)

/-- Section 514. Santé Québec may cancel accreditation when holder requests it. -/
def communityAccreditationCancellation (c : Context) (holderRequestsCancellation : Prop) : Prop :=
  c.sectionApplies "514" ∧
    (holderRequestsCancellation)

/-- Section 515. Holder receives written reasons for suspension or revocation. -/
def communityAccreditationReasonedNotice (c : Context) (suspendedOrRevoked decisionNotifiedInWriting givesReasons : Prop) : Prop :=
  c.sectionApplies "515" ∧
    (suspendedOrRevoked ∧ decisionNotifiedInWriting ∧ givesReasons)

/-- Section 516. Section 508 organization accounts for management at prescribed intervals and manner. -/
def communityAccreditationManagementAccount (c : Context) (organizationUnder508 accountSentToSanteQuebec prescribedMannerAndIntervals : Prop) : Prop :=
  c.sectionApplies "516" ∧
    (organizationUnder508 ∧ accountSentToSanteQuebec ∧ prescribedMannerAndIntervals)

/-- Section 517. Accredited-organization title restricted to chapter accreditation holders. -/
def accreditedOrganizationTitle (c : Context) (chapterAccreditationHeld : Prop) : Prop :=
  c.sectionApplies "517" ∧
    (chapterAccreditationHeld)

/-- Section 518. Agreement may cover institutional user services or specified professional-service provision or exchange. -/
def institutionServiceAgreementPurpose (c : Context) (servicesOnBehalfOfCoveredInstitution professionalServicesProvisionOrExchange : Prop) : Prop :=
  c.sectionApplies "518" ∧
    (servicesOnBehalfOfCoveredInstitution ∨ professionalServicesProvisionOrExchange)

/-- Section 519. Section 518 agreement excluded from Labour Standards Act section 95 subcontractor or intermediary contract classification. -/
def institutionServiceAgreementClassification (c : Context) (agreementUnder518 : Prop) (subcontractorOrIntermediaryUnder95 : Bool) : Prop :=
  c.sectionApplies "519" ∧
    (agreementUnder518 ∧ subcontractorOrIntermediaryUnder95 = false)

/-- Section 520. Service agreement with section 508 allowance recipient for services required by its clientele. -/
def communityClienteleServiceAgreement (c : Context) (communityOrganizationReceivedAllowance508 suppliesServicesForClientele : Prop) : Prop :=
  c.sectionApplies "520" ∧
    (communityOrganizationReceivedAllowance508 ∧ suppliesServicesForClientele)

/-- Section 521. Ministerial approval required before agreements with covered nonparticipating providers. -/
def nonparticipatingProviderPriorApproval (c : Context) (coveredNonparticipatingCounterparty ministerialAuthorizationBeforeAgreement : Prop) : Prop :=
  c.sectionApplies "521" ∧
    (coveredNonparticipatingCounterparty ∧ ministerialAuthorizationBeforeAgreement)

/-- Section 522. Binding physician and dentist requires agreement effective at application and disclosure in the notice. -/
def physicianDentistAgreementBindingGate (c : Context) (agreementEffectiveAtApplication communicatedInAcknowledgmentNotice : Prop) : Prop :=
  c.sectionApplies "522" ∧
    (agreementEffectiveAtApplication ∧ communicatedInAcknowledgmentNotice)

/-- Section 523. Ordinary section 518 agreements cannot significantly change hospital specialized-service organization. -/
def section518SpecializedServiceLimit (c : Context) (coveredSection518Agreement significantlyModifiesHospitalSpecializedServices : Prop) : Prop :=
  c.sectionApplies "523" ∧
    (coveredSection518Agreement ∧ ¬ significantlyModifiesHospitalSpecializedServices)

/-- Section 524. Section 518 community agreement must respect organization orientation, policies and approaches. -/
def communityServiceAgreementAutonomy (c : Context) (section518CommunityOrganization agreementConsistentWithOrientationPoliciesApproaches : Prop) : Prop :=
  c.sectionApplies "524" ∧
    (section518CommunityOrganization ∧ agreementConsistentWithOrientationPoliciesApproaches)

/-- Section 525. Sections 518–524, except section 523, extend with adaptations to private institutions. -/
def privateServiceChapterAdaptation (c : Context) (privateInstitution adaptationsMade : Prop) (source : Nat) : Prop :=
  c.sectionApplies "525" ∧
    (privateInstitution ∧ adaptationsMade ∧ 518 ≤ source ∧ source ≤ 524 ∧ source ≠ 523)

/-- Section 526. Santé Québec proposal to associate a hospital-activity institution with eligible operator to improve access. -/
def specializedClinicProposalPurpose (c : Context) (improvesSpecializedAccess hospitalActivities qualifyingOperator : Prop) : Prop :=
  c.sectionApplies "526" ∧
    (improvesSpecializedAccess ∧ hospitalActivities ∧ qualifyingOperator)

/-- Section 527. Minister’s proposal acceptance requires access improvement potential and no public-network capacity effect. -/
def ministerialAssociatedClinicCriteria (c : Context) (ministerConsidersAccessCouldImprove publicCapacityWouldNotBeAffected : Prop) : Prop :=
  c.sectionApplies "527" ∧
    (ministerConsidersAccessCouldImprove ∧ publicCapacityWouldNotBeAffected)

/-- Section 528. After statutory procedure and authorization Santé Québec must contract with associated clinic operator. -/
def associatedClinicContractDuty (c : Context) (section527ProcedureCompleted ministerialAuthorization contractWithOperator : Prop) : Prop :=
  c.sectionApplies "528" ∧
    (section527ProcedureCompleted ∧ ministerialAuthorization ∧ contractWithOperator)

/-- Section 529. Section 528 agreement excluded from Labour Standards Act section 95 subcontractor or intermediary contract classification. -/
def clinicAgreementClassification (c : Context) (agreementUnder528 : Prop) (subcontractorOrIntermediaryUnder95 : Bool) : Prop :=
  c.sectionApplies "529" ∧
    (agreementUnder528 ∧ subcontractorOrIntermediaryUnder95 = false)

/-- Section 530. Associated clinic physicians subject to Health Insurance Act section 19 agreement. -/
def clinicPhysicianAgreementApplication (c : Context) (practisesInAssociatedClinic subjectToHealthInsuranceAgreement : Prop) : Prop :=
  c.sectionApplies "530" ∧
    (practisesInAssociatedClinic ∧ subjectToHealthInsuranceAgreement)

/-- Section 531. An otherwise chargeable institution fee is the permitted category for covered services. -/
def associatedClinicUserChargeLimit (c : Context) (qualifyingAssociatedClinicService feeMatchesOtherwiseChargedInstitutionFee : Prop) : Prop :=
  c.sectionApplies "531" ∧
    (qualifyingAssociatedClinicService ∧ feeMatchesOtherwiseChargedInstitutionFee)

/-- Section 532. Physicians need status and privileges at the associated hospital centre. -/
def associatedClinicHospitalPrivileges (c : Context) (physicianProvidesCoveredSpecializedServices holdsStatusAndPrivilegesAtAssociatedHospital : Prop) : Prop :=
  c.sectionApplies "532" ∧
    (physicianProvidesCoveredSpecializedServices ∧ holdsStatusAndPrivilegesAtAssociatedHospital)

/-- Section 533. Operator gives associated institution physician list at signing. -/
def associatedClinicPhysicianList (c : Context) (agreementSigned operatorProvidesPhysicianListToInstitution : Prop) : Prop :=
  c.sectionApplies "533" ∧
    (agreementSigned ∧ operatorProvidesPhysicianListToInstitution)

/-- Section 534. Unsatisfactory quality or safety on reasonable grounds is a termination branch. -/
def associatedClinicQualityTermination (c : Context) (reasonableGroundsQualityUnsatisfactory reasonableGroundsSafetyUnsatisfactory : Prop) : Prop :=
  c.sectionApplies "534" ∧
    (reasonableGroundsQualityUnsatisfactory ∨ reasonableGroundsSafetyUnsatisfactory)

/-- Section 535. Access difficulty may justify covering services normally insured only at an institutional facility. -/
def associatedClinicCoverageAccessDifficulties (c : Context) (agreementUnder528 insuredOnlyInInstitution santeQuebecConsidersAccessDifficult : Prop) : Prop :=
  c.sectionApplies "535" ∧
    (agreementUnder528 ∧ insuredOnlyInInstitution ∧ santeQuebecConsidersAccessDifficult)

/-- Section 536. Santé Québec institution may use intermediate and family-type resources. -/
def institutionMayUseCommunityResource (c : Context) (santeQuebecInstitution intermediate familyType : Prop) : Prop :=
  c.sectionApplies "536" ∧
    (santeQuebecInstitution ∧ (intermediate ∨ familyType))

/-- Section 537. Two or more institutions may share a resource with Santé Québec authorization. -/
def sharedCommunityResource (c : Context) (santeQuebecAuthorizes : Prop) (institutions : Nat) : Prop :=
  c.sectionApplies "537" ∧
    (santeQuebecAuthorizes ∧ 2 ≤ institutions)

/-- Section 538. Intermediate resource definition includes eligible operator, Santé Québec agreement and community-placement purpose. -/
def intermediateResourceDefinitionGate (c : Context) (eligibleOperator agreementWithSanteQuebec communityIntegrationPurpose : Prop) : Prop :=
  c.sectionApplies "538" ∧
    (eligibleOperator ∧ agreementWithSanteQuebec ∧ communityIntegrationPurpose)

/-- Section 539. Ordinary rule excludes resource premises from facility classification outside Youth Protection Act purposes. -/
def communityResourceOrdinaryPremisesClassification (c : Context) (intermediateResourcePremises youthProtectionPurpose : Prop) : Prop :=
  c.sectionApplies "539" ∧
    (intermediateResourcePremises ∧ ¬ youthProtectionPurpose)

/-- Section 540. Minister classifies services by required support or assistance level. -/
def intermediateResourceServiceClassification (c : Context) (ministerialRegulation basedOnUserSupportOrAssistance : Prop) : Prop :=
  c.sectionApplies "540" ∧
    (ministerialRegulation ∧ basedOnUserSupportOrAssistance)

/-- Section 541. Minister may agree with eligible resource representative subject to Treasury Board authorization. -/
def intermediateResourceRepresentativeAgreement (c : Context) (treasuryBoardAuthorization eligibleResourceRepresentative : Prop) : Prop :=
  c.sectionApplies "541" ∧
    (treasuryBoardAuthorization ∧ eligibleResourceRepresentative)

/-- Section 542. One representative-body branch uses at least 20% membership province-wide. -/
def intermediateResourceNumericalRepresentation (c : Context) (groupsResourcesQuebecWide : Prop) (members total : Nat) : Prop :=
  c.sectionApplies "542" ∧
    (groupsResourcesQuebecWide ∧ 0 < total ∧ members ≤ total ∧ total ≤ 5 * members)

/-- Section 543. Sole ground of intermediate resource occupation cannot justify permit refusal or bylaw proceeding. -/
def municipalPermitResourceUseProtection (c : Context) (soleGroundIntermediateResourceOccupation : Prop) : Prop :=
  c.sectionApplies "543" ∧
    (soleGroundIntermediateResourceOccupation)

/-- Section 544. Resource staff and responsible persons subject to appropriately adapted ethics requirements. -/
def intermediateResourceEthics (c : Context) (coveredResourcePersonnel necessaryModificationsMade : Prop) : Prop :=
  c.sectionApplies "544" ∧
    (coveredResourcePersonnel ∧ necessaryModificationsMade)

/-- Section 545. Initial provisional administration of eligible resource limited to 180 days. -/
def intermediateProvisionalAdministrationTerm (c : Context) (statutoryGround resourceEligible : Prop) (days : Nat) : Prop :=
  c.sectionApplies "545" ∧
    (statutoryGround ∧ resourceEligible ∧ days ≤ 180)

/-- Section 546. Prompt preliminary findings and recommendations to Santé Québec. -/
def intermediatePreliminaryReport (c : Context) (preparedPromptly includesRecommendations sentToSanteQuebec : Prop) : Prop :=
  c.sectionApplies "546" ∧
    (preparedPromptly ∧ includesRecommendations ∧ sentToSanteQuebec)

/-- Section 547. Operator given opportunity to comment before report and submitted comments summarized. -/
def intermediateOperatorObservations (c : Context) (opportunityBeforeReport observationsSubmitted summaryAttached : Prop) : Prop :=
  c.sectionApplies "547" ∧
    (opportunityBeforeReport ∧ (observationsSubmitted → summaryAttached))

/-- Section 548. Suspended operator powers exercised by provisional administrator. -/
def intermediateSuspendedPowers (c : Context) (powerSuspended administratorExercisesPower : Prop) : Prop :=
  c.sectionApplies "548" ∧
    (powerSuspended ∧ administratorExercisesPower)

/-- Section 549. Good-faith judicial proceedings immunity for acts or omissions in exercise of administrator’s functions. -/
def intermediateAdministratorGoodFaithImmunity (c : Context) (provisionalAdministrator coveredFunction goodFaith : Prop) : Prop :=
  c.sectionApplies "549" ∧
    (provisionalAdministrator ∧ coveredFunction ∧ goodFaith)

/-- Section 550. Confirmed statutory situation in preliminary report gates corrective-order power. -/
def intermediateCorrectiveOrderGate (c : Context) (preliminaryReportConfirmsSection545Situation : Prop) : Prop :=
  c.sectionApplies "550" ∧
    (preliminaryReportConfirmsSection545Situation)

end QuebecLaw.HealthSystemGovernance.Provisions279To556
