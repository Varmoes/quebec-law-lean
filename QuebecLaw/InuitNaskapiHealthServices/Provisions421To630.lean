namespace QuebecLaw.InuitNaskapiHealthServices.Provisions421To630

/-- Verify the legal edition, territorial scope and applicable statutory or transitional rules. -/
def inApplicableEdition (editionVerified territoryAndRegimeVerified scopedRule : Prop) : Prop :=
  editionVerified ∧ territoryAndRegimeVerified ∧ scopedRule

/-- S-4.2, s. 273. Agency verification of information on a project submitted under §272. -/
def section273 (submittedProject informationUnderReview : Prop) : Prop :=
  submittedProject ∧ informationUnderReview

/-- S-4.2, s. 274. Acceptance of covered benefits by senior public institution officials is prohibited. -/
def section274 (officerOrSeniorAdministrator coveredBenefitAccepted : Prop) : Prop :=
  officerOrSeniorAdministrator ∧ coveredBenefitAccepted

/-- S-4.2, s. 275. Alternative grounds of nullity for a gift during service or residence. -/
def section275 (institutionOwnerDirectorOrEmployee unrelatedRecipient donorReceivingServices giftToFamilyResourceMember donorResidingThere : Prop) : Prop :=
  (institutionOwnerDirectorOrEmployee ∧ unrelatedRecipient ∧ donorReceivingServices) ∨ (giftToFamilyResourceMember ∧ donorResidingThere)

/-- S-4.2, s. 276. Alternative grounds of nullity for legacy made during service or residence. -/
def section276 (institutionOwnerDirectorOrEmployee unrelatedRecipient testatorReceivingServices legacyToFamilyResourceMember testatorResidingThere : Prop) : Prop :=
  (institutionOwnerDirectorOrEmployee ∧ unrelatedRecipient ∧ testatorReceivingServices) ∨ (legacyToFamilyResourceMember ∧ testatorResidingThere)

/-- S-4.2, s. 277. Gift and legacy restrictions extended to three named professions practising in a centre. -/
def section277 (practisingInCentre physicianDentistOrPharmacist : Prop) : Prop :=
  practisingInCentre ∧ physicianDentistOrPharmacist

/-- S-4.2, s. 278. Activities report to agency within three months of fiscal year-end. -/
def section278 (monthsAfterYearEnd : Nat) (reportToAgency : Prop) : Prop :=
  monthsAfterYearEnd ≤ 3 ∧ reportToAgency

/-- S-4.2, s. 279. Agency-demand response must comply with prescribed form and time. -/
def section279 (agencyRequestsData requiredFormatAndDeadlineObserved : Prop) : Prop :=
  agencyRequestsData → requiredFormatAndDeadlineObserved

/-- S-4.2, s. 280. Publication principle subject to personal information protection. -/
def section280 (coveredReport personalInformation : Prop) : Prop :=
  coveredReport ∧ ¬ personalInformation

/-- S-4.2, s. 281. Covered payment classification for sums in lieu of property charges. -/
def section281 (governmentPayment standsInLieuOfCharges institutionOwnsImmovable : Prop) : Prop :=
  governmentPayment ∧ standsInLieuOfCharges ∧ institutionOwnsImmovable

/-- S-4.2, s. 282. Public institution fiscal year ends March 31. -/
def section282 (month day : Nat) : Prop :=
  month = 3 ∧ day = 31

/-- S-4.2, s. 283. Annual institutional resource allocation rules and procedures. -/
def section283 (annualRulesAndProcedures coverResourceAllocation : Prop) : Prop :=
  annualRulesAndProcedures ∧ coverResourceAllocation

/-- S-4.2, s. 284. Next year operating estimates submitted to institution board. -/
def section284 (executiveDirectorSubmitsEstimates boardReceivesNextYearBudget : Prop) : Prop :=
  executiveDirectorSubmitsEstimates ∧ boardReceivesNextYearBudget

/-- S-4.2, s. 285. Agency budget notification to specified institution board before April 1. -/
def section285 (communicationDate year : Nat) (coveredInstitution : Prop) : Prop :=
  coveredInstitution ∧ communicationDate < year * 10000 + 401

/-- S-4.2, s. 286. Agency budget notification before April 1 for institution outside §285. -/
def section286 (communicationDate year : Nat) (outsideSection285 : Prop) : Prop :=
  outsideSection285 ∧ communicationDate < year * 10000 + 401

/-- S-4.2, s. 287. April 1 trigger for interim budget rules. -/
def section287 (operatingBudgetNotCommunicatedByApril1 : Prop) : Prop :=
  operatingBudgetNotCommunicatedByApril1

/-- S-4.2, s. 288. Institution’s periodic budget-use reporting to agency. -/
def section288 (agencySpecifiedDatesAndForm periodicBudgetReportsSent : Prop) : Prop :=
  agencySpecifiedDatesAndForm ∧ periodicBudgetReportsSent

/-- S-4.2, s. 289. Books and accounts audited annually. -/
def section289 (annualBooksAndAccountsAudit : Prop) : Prop :=
  annualBooksAndAccountsAudit

/-- S-4.2, s. 290. Institution board appoints current auditor before September 30. -/
def section290 (appointmentDate year : Nat) : Prop :=
  appointmentDate < year * 10000 + 930

/-- S-4.2, s. 291. Next board sitting deadline for replacement auditor. -/
def section291 (auditorLeftBeforeTermEnd vacancyFilledAtNextBoardSitting : Prop) : Prop :=
  auditorLeftBeforeTermEnd → vacancyFilledAtNextBoardSitting

/-- S-4.2, s. 292. Audit access to covered books and supporting records. -/
def section292 (auditorPerformingDuties accountingRecordOrVoucher : Prop) : Prop :=
  auditorPerformingDuties ∧ accountingRecordOrVoucher

/-- S-4.2, s. 293. Auditor audits financial statements for appointment year. -/
def section293 (appointedForYear auditsFinancialStatements : Prop) : Prop :=
  appointedForYear → auditsFinancialStatements

/-- S-4.2, s. 294. Audit report recipient is the institution board. -/
def section294 (auditReportSubmittedToInstitutionBoard : Prop) : Prop :=
  auditReportSubmittedToInstitutionBoard

/-- S-4.2, s. 295. Annual financial report to agency by June 30. -/
def section295 (filingDate year : Nat) (sentToAgency : Prop) : Prop :=
  filingDate ≤ year * 10000 + 630 ∧ sentToAgency

/-- S-4.2, s. 296. Institution borrowing in the agency-authorized branch subject to prior authorization and terms. -/
def section296 (agencyAuthorizedInAdvance compliesWithTerms verifiedCoveredBorrowing : Prop) : Prop :=
  agencyAuthorizedInAdvance ∧ compliesWithTerms ∧ verifiedCoveredBorrowing

/-- S-4.2, s. 297. Duty to furnish requested financial information to statutory requester. -/
def section297 (agencyOrMinisterRequests institutionalFinancialInformationSupplied : Prop) : Prop :=
  agencyOrMinisterRequests → institutionalFinancialInformationSupplied

/-- S-4.2, s. 298. March 31 year-end for private institution under agreement. -/
def section298 (month day : Nat) : Prop :=
  month = 3 ∧ day = 31

/-- S-4.2, s. 299. Private institution under agreement receives following budget before April 1. -/
def section299 (communicationDate year : Nat) (privateInstitutionUnderAgreement : Prop) : Prop :=
  privateInstitutionUnderAgreement ∧ communicationDate < year * 10000 + 401

/-- S-4.2, s. 300. Import of §§288–295 for reporting and audit by covered private institutions. -/
def section300 (sectionNumber : Nat) (privateInstitutionUnderAgreement : Prop) : Prop :=
  privateInstitutionUnderAgreement ∧ 288 ≤ sectionNumber ∧ sectionNumber ≤ 295

/-- S-4.2, s. 301. Public institution may use intermediate resource for the centre’s mission. -/
def section301 (publicInstitutionIdentifiedByAgency resourceUseForCentreMission : Prop) : Prop :=
  publicInstitutionIdentifiedByAgency ∧ resourceUseForCentreMission

/-- S-4.2, s. 302. Intermediate resource operator categories and recognition gate. -/
def section302 (individualSelfEmployed legalPerson partnership agencyRecognizes : Prop) : Prop :=
  (individualSelfEmployed ∨ legalPerson ∨ partnership) ∧ agencyRecognizes

/-- S-4.2, s. 303. Regional scope of intermediate resource framework. -/
def section303 (regionalIntermediateResourceFramework : Prop) : Prop :=
  regionalIntermediateResourceFramework

/-- S-4.2, s. 303.1. Ministerial agreement with representative bodies authorized by Treasury Board. -/
def section303_1 (treasuryBoardAuthorization treasuryBoardConditions agreementWithRepresentativeBody : Prop) : Prop :=
  treasuryBoardAuthorization ∧ treasuryBoardConditions ∧ agreementWithRepresentativeBody

/-- S-4.2, s. 303.2. Québec-wide membership and statutory representativeness classification. -/
def section303_2 (quebecWideMembership verifiedRepresentationCriteria : Prop) : Prop :=
  quebecWideMembership ∧ verifiedRepresentationCriteria

/-- S-4.2, s. 304. Regional agency establishes access rules and procedures. -/
def section304 (regionalAccessRulesForIntermediateServices : Prop) : Prop :=
  regionalAccessRulesForIntermediateServices

/-- S-4.2, s. 305. Designated institution recruits and assesses for agency recognition. -/
def section305 (agencyIdentifiesInstitution recruitsAndAssesses : Prop) : Prop :=
  agencyIdentifiesInstitution → recruitsAndAssesses

/-- S-4.2, s. 305.1. Sixty-day Tribunal challenge window for recognition suspension or revocation. -/
def section305_1 (daysAfterNotice : Nat) (recognitionSuspendedOrRevoked : Prop) : Prop :=
  recognitionSuspendedOrRevoked ∧ daysAfterNotice ≤ 60

/-- S-4.2, s. 305.2. Contested agency is a party under §101 of the administrative justice Act. -/
def section305_2 (agencyDecisionContested agencyIsParty : Prop) : Prop :=
  agencyDecisionContested → agencyIsParty

/-- S-4.2, s. 305.3. Covered resource may be assisted or represented by its recognized association. -/
def section305_3 (proceedingInProgress associationRecognizedForUnit : Prop) : Prop :=
  proceedingInProgress ∧ associationRecognizedForUnit

/-- S-4.2, s. 306. Agency authorization for institutions to share a resource. -/
def section306 (severalInstitutionsUseSameResource agencyAuthorizes : Prop) : Prop :=
  severalInstitutionsUseSameResource → agencyAuthorizes

/-- S-4.2, s. 307. Agency review gateway for responsible person challenging covered institution decision. -/
def section307 (personResponsibleForCoveredResource institutionDecisionSubjectToReview : Prop) : Prop :=
  personResponsibleForCoveredResource ∧ institutionDecisionSubjectToReview

/-- S-4.2, s. 308. Resource use alone cannot justify permit refusal or by-law proceedings. -/
def section308 (soleReasonIsIntermediateResourceUse : Prop) : Prop :=
  soleReasonIsIntermediateResourceUse

/-- S-4.2, s. 309. Imported duties apply to the covered resource operator or employee with modifications. -/
def section309 (responsiblePersonOrEmployee relevantImportedProvision : Prop) : Prop :=
  responsiblePersonOrEmployee ∧ relevantImportedProvision

/-- S-4.2, s. 309.1. Initial provisional administration up to 120 days for covered intermediate resources. -/
def section309_1 (days : Nat) (agreementInScope statutoryGround : Prop) : Prop :=
  agreementInScope ∧ statutoryGround ∧ days ≤ 120

/-- S-4.2, s. 309.2. Preliminary findings reported promptly to the institution. -/
def section309_2 (provisionalAdministrator submitsPromptPreliminaryReportToInstitution : Prop) : Prop :=
  provisionalAdministrator → submitsPromptPreliminaryReportToInstitution

/-- S-4.2, s. 309.3. Operator’s opportunity to present observations and report summary. -/
def section309_3 (operatorHeardBeforeReport observationsSummarizedInReport : Prop) : Prop :=
  operatorHeardBeforeReport ∧ observationsSummarizedInReport

/-- S-4.2, s. 309.4. Designation specifies operator powers affected. -/
def section309_4 (provisionalAdministratorDesignated specifiesPowersAffected : Prop) : Prop :=
  provisionalAdministratorDesignated → specifiesPowersAffected

/-- S-4.2, s. 309.5. Immunity for acts in good faith within provisional administrator duties. -/
def section309_5 (provisionalAdministrator goodFaith withinFunctions : Prop) : Prop :=
  provisionalAdministrator ∧ goodFaith ∧ withinFunctions

/-- S-4.2, s. 309.6. Preliminary confirmation gate to institutional intervention. -/
def section309_6 (preliminaryReportConfirmsStatutorySituation : Prop) : Prop :=
  preliminaryReportConfirmsStatutorySituation

/-- S-4.2, s. 309.7. Final report receipt precedes choices available to institution. -/
def section309_7 (institutionReceivedFinalReport : Prop) : Prop :=
  institutionReceivedFinalReport

/-- S-4.2, s. 310. Family-type resource may serve adult and seniors placements. -/
def section310 (identifiedPublicInstitution placementOfAdultOrElderlyPerson : Prop) : Prop :=
  identifiedPublicInstitution ∧ placementOfAdultOrElderlyPerson

/-- S-4.2, s. 311. Two family-type resource categories. -/
def section311 (fosterFamily fosterHome : Prop) : Prop :=
  fosterFamily ∨ fosterHome

/-- S-4.2, s. 312. Ordinary foster family branch has one or two persons and at most nine children at principal residence. -/
def section312 (caregivers children : Nat) (principalResidence : Prop) : Prop :=
  (caregivers = 1 ∨ caregivers = 2) ∧ children ≤ 9 ∧ principalResidence

/-- S-4.2, s. 313. Activities deemed neither commercial enterprise nor profit-making means. -/
def section313 (withinFamilyTypeResourceActivitiesOrServices : Prop) : Prop :=
  withinFamilyTypeResourceActivitiesOrServices

/-- S-4.2, s. 314. Lists imported whole-number provisions for family-type resources. -/
def section314 (sectionNumber : Nat) : Prop :=
  sectionNumber = 303 ∨ (304 ≤ sectionNumber ∧ sectionNumber ≤ 306) ∨ sectionNumber = 308

/-- S-4.2, s. 315. Enumerated forms of constituting instrument. -/
def section315 (specialConstitutingAct lettersPatent supplementaryLettersPatent articlesOfConstitution : Prop) : Prop :=
  specialConstitutingAct ∨ lettersPatent ∨ supplementaryLettersPatent ∨ articlesOfConstitution

/-- S-4.2, s. 316. Written ministerial authorization for listed changes to constituting instrument. -/
def section316 (instrumentGrantedAmendedRevokedOrAbandoned ministerialWrittenAuthorization : Prop) : Prop :=
  instrumentGrantedAmendedRevokedOrAbandoned → ministerialWrittenAuthorization

/-- S-4.2, s. 317. From October 1, 1992 public institution constitution must be under the Act. -/
def section317 (constitutionDate : Nat) (constitutedUnderAct : Prop) : Prop :=
  19921001 ≤ constitutionDate → constitutedUnderAct

/-- S-4.2, s. 318. Creation of public institution through covered reorganization. -/
def section318 (qualifyingAmalgamationConversionOrExpansion newPublicInstitution : Prop) : Prop :=
  qualifyingAmalgamationConversionOrExpansion ∧ newPublicInstitution

/-- S-4.2, s. 319. Required name, head office and mission particulars in letters patent. -/
def section319 (statesName statesHeadOffice statesMissions : Prop) : Prop :=
  statesName ∧ statesHeadOffice ∧ statesMissions

/-- S-4.2, s. 320. Institution has legal personality from issuance of letters patent. -/
def section320 (issueDate queryDate : Nat) : Prop :=
  issueDate ≤ queryDate

/-- S-4.2, s. 321. Registrar correction of qualifying uncontested error. -/
def section321 (misnomerMisdescriptionOrClericalError noContestation : Prop) : Prop :=
  misnomerMisdescriptionOrClericalError ∧ noContestation

/-- S-4.2, s. 322. Registrar role in amendment of non-excluded public institution instruments. -/
def section322 (coveredPublicInstitution enterpriseRegistrarAmendment : Prop) : Prop :=
  coveredPublicInstitution ∧ enterpriseRegistrarAmendment

/-- S-4.2, s. 322.1. Special registrar power triggered by covered institution’s application. -/
def section322_1 (coveredPublicInstitution appliedToRegistrar : Prop) : Prop :=
  coveredPublicInstitution ∧ appliedToRegistrar

/-- S-4.2, s. 323. Two public institutions may amalgamate under the Act. -/
def section323 (twoPublicInstitutions filingToFormPublicInstitutionUnderAct : Prop) : Prop :=
  twoPublicInstitutions ∧ filingToFormPublicInstitutionUnderAct

/-- S-4.2, s. 324. Specified public institution conversion route. -/
def section324 (publicInstitutionWithinSubparagraph1 conversionToPublicInstitutionUnderAct : Prop) : Prop :=
  publicInstitutionWithinSubparagraph1 ∧ conversionToPublicInstitutionUnderAct

/-- S-4.2, s. 325. Ordinary amalgamation or conversion requires consent, consultation and agreed conditions. -/
def section325 (institutionConsent agencyConsultation agreedConditions : Prop) : Prop :=
  institutionConsent ∧ agencyConsultation ∧ agreedConditions

/-- S-4.2, s. 326. Board resolution requests reorganization. -/
def section326 (amalgamationOrConversion boardAdoptedResolution : Prop) : Prop :=
  amalgamationOrConversion → boardAdoptedResolution

/-- S-4.2, s. 327. Special procedure for legal persons within the referenced sections. -/
def section327 (coveredLegalPersonInvolved : Prop) : Prop :=
  coveredLegalPersonInvolved

/-- S-4.2, s. 328. Government-led compulsory amalgamation path under stated conditions. -/
def section328 (ministerProposes atLeastTwoPublicInstitutions qualifyingPropertyStatus : Prop) : Prop :=
  ministerProposes ∧ atLeastTwoPublicInstitutions ∧ qualifyingPropertyStatus

/-- S-4.2, s. 329. New institution succeeds to predecessor rights and property. -/
def section329 (newInstitutionByAmalgamationOrConversion rightsAndPropertyTransfer : Prop) : Prop :=
  newInstitutionByAmalgamationOrConversion → rightsAndPropertyTransfer

/-- S-4.2, s. 330. Eligible institutions may agree to integrate all property, rights and obligations. -/
def section330 (bothInstitutionsPublic withinObjects agreesToWholeIntegration : Prop) : Prop :=
  bothInstitutionsPublic ∧ withinObjects ∧ agreesToWholeIntegration

/-- S-4.2, s. 331. Integration agreement must be submitted to the Minister. -/
def section331 (integrationAgreement submittedForMinisterApproval : Prop) : Prop :=
  integrationAgreement → submittedForMinisterApproval

/-- S-4.2, s. 332. Successor rights, property and obligations take effect from the integration date. -/
def section332 (integrationDate queriedDate : Nat) : Prop :=
  integrationDate ≤ queriedDate

/-- S-4.2, s. 333. Registrar’s action requires qualifying institution request and authorization. -/
def section333 (coveredPublicInstitution requests registrarAuthorizedByMinister : Prop) : Prop :=
  coveredPublicInstitution ∧ requests ∧ registrarAuthorizedByMinister

/-- S-4.2, s. 333.1. Core specialized medical centre premises and service classification. -/
def section333_1 (outsideInstitutionFacility equippedForSpecifiedSpecializedServices : Prop) : Prop :=
  outsideInstitutionFacility ∧ equippedForSpecifiedSpecializedServices

/-- S-4.2, s. 333.1.1. Non-listed specialized treatment limited to covered institution-operated centre. -/
def section333_1_1 (specializedTreatmentNotListedByRegulation institutionOperatesCoveredCentre : Prop) : Prop :=
  specializedTreatmentNotListedByRegulation → institutionOperatesCoveredCentre

/-- S-4.2, s. 333.2. Only a Collège member physician may operate a centre as a natural person. -/
def section333_2 (naturalPersonOperator physicianMemberOfCollege : Prop) : Prop :=
  naturalPersonOperator → physicianMemberOfCollege

/-- S-4.2, s. 333.3. Permitted centre operating classifications. -/
def section333_3 (agreementPhysiciansModel nonParticipatingPhysiciansModel : Prop) : Prop :=
  agreementPhysiciansModel ∨ nonParticipatingPhysiciansModel

/-- S-4.2, s. 333.4. Recognized accreditation within the verified three-year period from permit issuance. -/
def section333_4 (permitToAccreditationDays verifiedThreeYearDeadlineDays : Nat) (recognizedAccreditation : Prop) : Prop :=
  permitToAccreditationDays ≤ verifiedThreeYearDeadlineDays ∧ recognizedAccreditation

/-- S-4.2, s. 333.4.1. Operator must ensure recognized service quality standards. -/
def section333_4_1 (servicesMeetGenerallyRecognizedQualityStandards : Prop) : Prop :=
  servicesMeetGenerallyRecognizedQualityStandards

/-- S-4.2, s. 333.4.2. Insured remote services in covered centre subject to regulation. -/
def section333_4_2 (insuredDistanceService typeOneCentre regulationAllows : Prop) : Prop :=
  insuredDistanceService ∧ typeOneCentre → regulationAllows

/-- S-4.2, s. 333.5. Centre must appoint a medical director practising at the centre. -/
def section333_5 (appointedMedicalDirector directorPractisesAtCentre : Prop) : Prop :=
  appointedMedicalDirector ∧ directorPractisesAtCentre

/-- S-4.2, s. 333.6. Covered recipient and operator categories for post-treatment service duty. -/
def section333_6 (typeTwoCentre recipientReceivedCoveredTreatment : Prop) : Prop :=
  typeTwoCentre ∧ recipientReceivedCoveredTreatment

/-- S-4.2, s. 333.7. Recognized category of permitted centre services. -/
def section333_7 (necessaryForSurgeryOrOtherAuthorizedSpecializedTreatment : Prop) : Prop :=
  necessaryForSurgeryOrOtherAuthorizedSpecializedTreatment

/-- S-4.2, s. 333.7.1. Annual reporting to Minister and agency by March 31. -/
def section333_7_1 (reportDate year : Nat) (ministerAndRegionalAgencyReceived : Prop) : Prop :=
  reportDate ≤ year * 10000 + 331 ∧ ministerAndRegionalAgencyReceived

/-- S-4.2, s. 333.8. Minister can request professional order advisory opinion. -/
def section333_8 (professionalOrderBoard advisoryOpinionOnQualityOrSafety : Prop) : Prop :=
  professionalOrderBoard ∧ advisoryOpinionOnQualityOrSafety

/-- S-4.2, s. 334. Community organization has Québec legal personality, nonprofit purpose and qualifying board. -/
def section334 (quebecLegalPerson nonprofit boardMeetsRequirements : Prop) : Prop :=
  quebecLegalPerson ∧ nonprofit ∧ boardMeetsRequirements

/-- S-4.2, s. 335. Subsidized community organization retains orientation and policy autonomy. -/
def section335 (communityOrganization receivesTitleSubsidy : Prop) : Prop :=
  communityOrganization ∧ receivesTitleSubsidy

/-- S-4.2, s. 336. Agency funding under applicable eligibility and budgetary rules. -/
def section336 (communityOrganization meetsEligibilityAndAllotmentCriteria consistentBudgetaryRules : Prop) : Prop :=
  communityOrganization ∧ meetsEligibilityAndAllotmentCriteria ∧ consistentBudgetaryRules

/-- S-4.2, s. 337. Minister subsidy branch for advocacy organizations. -/
def section337 (communityOrganizationDefendsRightsOrPromotesInterests consistentBudgetaryRules : Prop) : Prop :=
  communityOrganizationDefendsRightsOrPromotesInterests ∧ consistentBudgetaryRules

/-- S-4.2, s. 338. Three-month reporting threshold after year-end for covered recipients. -/
def section338 (monthsAfterYearEnd : Nat) (subsidizedUnder336Or337 : Prop) : Prop :=
  subsidizedUnder336Or337 ∧ monthsAfterYearEnd ≤ 3

/-- S-4.2, s. 338.1. Qualified premises and statutory conditions for authorized community service. -/
def section338_1 (communityOrganization serviceOnOwnPremises statutoryServiceConditions : Prop) : Prop :=
  communityOrganization ∧ serviceOnOwnPremises ∧ statutoryServiceConditions

/-- S-4.2, s. 338.2. Prohibition on placement services or independent labour absent prescribed exception. -/
def section338_2 (coveredBody usesPlacementAgencyOrIndependentLabour prescribedException : Prop) : Prop :=
  coveredBody ∧ usesPlacementAgencyOrIndependentLabour → prescribedException

/-- S-4.2, s. 338.3. Exceptional circumstances gateway for ministerial intervention. -/
def section338_3 (exceptionalCircumstances coveredBody : Prop) : Prop :=
  exceptionalCircumstances ∧ coveredBody

/-- S-4.2, s. 338.4. Insured remote services in private facility subject to §453.2 regulation. -/
def section338_4 (insuredDistanceService privateHealthFacility regulationAllows : Prop) : Prop :=
  insuredDistanceService ∧ privateHealthFacility → regulationAllows

/-- S-4.2, s. 339. Government establishes an agency for each delimited region. -/
def section339 (regionDelimitedByGovernment agencyEstablished : Prop) : Prop :=
  regionDelimitedByGovernment → agencyEstablished

/-- S-4.2, s. 340. Regional coordination is an agency function. -/
def section340 (coordinatesEstablishmentOfRegionalHealthAndSocialServices : Prop) : Prop :=
  coordinatesEstablishmentOfRegionalHealthAndSocialServices

/-- S-4.2, s. 340.1. Agency takes covered proposals into account. -/
def section340_1 (integratedUniversityNetworkProposal consideredByAgency : Prop) : Prop :=
  integratedUniversityNetworkProposal → consideredByAgency

/-- S-4.2, s. 341. Agency name states prescribed phrase and region. -/
def section341 (containsHealthAndSocialServicesAgency indicatesRegion : Prop) : Prop :=
  containsHealthAndSocialServicesAgency ∧ indicatesRegion

/-- S-4.2, s. 342. Agency is a legal person and State mandatary. -/
def section342 (isLegalPerson actsAsStateMandatary : Prop) : Prop :=
  isLegalPerson ∧ actsAsStateMandatary

/-- S-4.2, s. 342.1. Mandatory agency by-law for matters specified by regulation under §505 and within its competence. -/
def section342_1 (requiredByRegulationUnder505 agencyCompetent bylawAdopted : Prop) : Prop :=
  requiredByRegulationUnder505 ∧ agencyCompetent → bylawAdopted

/-- S-4.2, s. 343. Agency ensures statutory public participation mechanisms. -/
def section343 (statutoryPublicParticipationMechanism agencyEnsuresImplementation : Prop) : Prop :=
  statutoryPublicParticipationMechanism → agencyEnsuresImplementation

/-- S-4.2, s. 343.0.1. Agency public website duty. -/
def section343_0_1 (websiteInformsPublicAboutRegionalServices : Prop) : Prop :=
  websiteInformsPublicAboutRegionalServices

/-- S-4.2, s. 343.1. Optional territorial forum coordinated by executive director. -/
def section343_1 (forumWithinAgencyTerritory executiveDirectorCoordinates : Prop) : Prop :=
  forumWithinAgencyTerritory ∧ executiveDirectorCoordinates

/-- S-4.2, s. 343.2. Forum consultation responsibility toward agency board. -/
def section343_2 (forumConsultsPopulationOnIssues accountableToAgencyBoard : Prop) : Prop :=
  forumConsultsPopulationOnIssues ∧ accountableToAgencyBoard

/-- S-4.2, s. 343.3. Forum sets rules and submits them to agency board. -/
def section343_3 (ownOperatingRules submittedForAgencyBoardApproval : Prop) : Prop :=
  ownOperatingRules ∧ submittedForAgencyBoardApproval

/-- S-4.2, s. 343.4. Forum meets board publicly at least twice per year. -/
def section343_4 (meetingsPerYear : Nat) (openToPublic : Prop) : Prop :=
  2 ≤ meetingsPerYear ∧ openToPublic

/-- S-4.2, s. 343.5. Agency makes resources it considers necessary available to forum. -/
def section343_5 (agencyConsidersResourcesNecessary providesResourcesToForum : Prop) : Prop :=
  agencyConsidersResourcesNecessary → providesResourcesToForum

/-- S-4.2, s. 343.6. Report forum activities and consultation mechanisms. -/
def section343_6 (forumActivitiesReported consultationMechanismsReported : Prop) : Prop :=
  forumActivitiesReported ∧ consultationMechanismsReported

/-- S-4.2, s. 344. Agency informs local users about available health and social services. -/
def section344 (agencyInformsUsersOfServicesInTerritory : Prop) : Prop :=
  agencyInformsUsersOfServicesInTerritory

/-- S-4.2, s. 346. Agency stewardship of health and welfare orientations and priorities. -/
def section346 (observesHealthAndWelfareOrientations observesPriorities : Prop) : Prop :=
  observesHealthAndWelfareOrientations ∧ observesPriorities

/-- S-4.2, s. 346.0.1. Agency establishes and maintains regional private seniors’ residence register. -/
def section346_0_1 (establishesRegister maintainsRegister : Prop) : Prop :=
  establishesRegister ∧ maintainsRegister

/-- S-4.2, s. 346.0.2. Temporary certificate required before beginning operation. -/
def section346_0_2 (beginsPrivateSeniorsResidence temporaryCertificateObtained : Prop) : Prop :=
  beginsPrivateSeniorsResidence → temporaryCertificateObtained

/-- S-4.2, s. 346.0.3. Written temporary certificate application in agency form. -/
def section346_0_3 (writtenApplication agencyFormUsed : Prop) : Prop :=
  writtenApplication ∧ agencyFormUsed

/-- S-4.2, s. 346.0.4. Obtain ordinary compliance certificate within one year from temporary validity start. -/
def section346_0_4 (yearsFromTemporaryValidity : Nat) (holdsComplianceCertificate : Prop) : Prop :=
  yearsFromTemporaryValidity ≤ 1 ∧ holdsComplianceCertificate

/-- S-4.2, s. 346.0.4.1. Agency starts certification as temporary validity begins. -/
def section346_0_4_1 (temporaryValidityBegins agencyInitiatesCertification : Prop) : Prop :=
  temporaryValidityBegins → agencyInitiatesCertification

/-- S-4.2, s. 346.0.4.2. Mandatory refusal at ordinary period end if health and social criteria unmet. -/
def section346_0_4_2 (ordinaryOneYearElapsed healthSocialCriteriaMet : Prop) : Prop :=
  ordinaryOneYearElapsed ∧ ¬ healthSocialCriteriaMet

/-- S-4.2, s. 346.0.4.2.1. Ordinary nonrenewable temporary certificate valid for up to one year. -/
def section346_0_4_2_1 (yearsValid : Nat) (renewed : Prop) : Prop :=
  yearsValid ≤ 1 ∧ ¬ renewed

/-- S-4.2, s. 346.0.4.3. Operator name is a required detail on both types of certificate. -/
def section346_0_4_3 (certificateStatesOperatorName : Prop) : Prop :=
  certificateStatesOperatorName

/-- S-4.2, s. 346.0.5. Public display of ordinary or temporary certificate. -/
def section346_0_5 (holdsEitherCertificate publiclyDisplayed : Prop) : Prop :=
  holdsEitherCertificate → publiclyDisplayed

/-- S-4.2, s. 346.0.5.1. Annual April 1 return to regional agency. -/
def section346_0_5_1 (month day : Nat) (returnToRegionalAgency : Prop) : Prop :=
  month = 4 ∧ day = 1 ∧ returnToRegionalAgency

/-- S-4.2, s. 346.0.5.2. Institution checks operator certificate before directing or proposing a residence. -/
def section346_0_5_2 (institutionDirectsOrProposes verifiesOperatorCertificate : Prop) : Prop :=
  institutionDirectsOrProposes → verifiesOperatorCertificate

/-- S-4.2, s. 346.0.6. Regulatory power over certification criteria. -/
def section346_0_6 (healthOrSocialCertificationCriteria prescribedByGovernmentRegulation : Prop) : Prop :=
  healthOrSocialCertificationCriteria ∧ prescribedByGovernmentRegulation

/-- S-4.2, s. 346.0.7. Government includes minimum presence requirements in its criteria. -/
def section346_0_7 (healthSocialCriteria includeMinimumStaffingRequirement : Prop) : Prop :=
  healthSocialCriteria → includeMinimumStaffingRequirement

/-- S-4.2, s. 346.0.8. Agency inspection authority for statutory or regulatory compliance. -/
def section346_0_8 (privateSeniorsResidence inspectionTestsSubdivisionOrRegulationCompliance : Prop) : Prop :=
  privateSeniorsResidence ∧ inspectionTestsSubdivisionOrRegulationCompliance

/-- S-4.2, s. 346.0.9. Inspector produces identification evidencing authorization when requested. -/
def section346_0_9 (authorizedInspector askedForIdentification producedProofOfAuthority : Prop) : Prop :=
  authorizedInspector ∧ askedForIdentification → producedProofOfAuthority

/-- S-4.2, s. 346.0.9.1. Agency designation and statutory scope for investigator. -/
def section346_0_9_1 (agencyDesignated investigationRelatedToSubdivisionOrRegulations : Prop) : Prop :=
  agencyDesignated ∧ investigationRelatedToSubdivisionOrRegulations

/-- S-4.2, s. 346.0.9.2. Investigator identifies self and produces certificate on request. -/
def section346_0_9_2 (investigator askedForIdentification identifiesSelfAndShowsCertificate : Prop) : Prop :=
  investigator ∧ askedForIdentification → identifiesSelfAndShowsCertificate

/-- S-4.2, s. 346.0.9.3. Protection against proceedings for statutory functions in good faith. -/
def section346_0_9_3 (inspectorOrInvestigator goodFaith withinOfficialFunctions : Prop) : Prop :=
  inspectorOrInvestigator ∧ goodFaith ∧ withinOfficialFunctions

/-- S-4.2, s. 346.0.10. Quality difficulties branch for agency intervention. -/
def section346_0_10 (residenceOperator serviceQualityDifficulties : Prop) : Prop :=
  residenceOperator ∧ serviceQualityDifficulties

/-- S-4.2, s. 346.0.10.1. Agency may designate provisional administrator for up to 120 days on statutory grounds. -/
def section346_0_10_1 (days : Nat) (statutoryTrigger : Prop) : Prop :=
  statutoryTrigger ∧ days ≤ 120

/-- S-4.2, s. 346.0.10.2. Prompt preliminary report of findings to regional agency. -/
def section346_0_10_2 (provisionalAdministrator preliminaryReportPromptlyToAgency : Prop) : Prop :=
  provisionalAdministrator → preliminaryReportPromptlyToAgency

/-- S-4.2, s. 346.0.10.3. Opportunity to present observations before preliminary report. -/
def section346_0_10_3 (operatorOpportunityToBeHeard beforePreliminaryReport : Prop) : Prop :=
  operatorOpportunityToBeHeard ∧ beforePreliminaryReport

/-- S-4.2, s. 346.0.10.4. Agency designation identifies operator powers affected. -/
def section346_0_10_4 (agencyDesignatesProvisionalAdministrator agencySpecifiesPowers : Prop) : Prop :=
  agencyDesignatesProvisionalAdministrator → agencySpecifiesPowers

/-- S-4.2, s. 346.0.10.5. Good-faith protection in exercise of provisional functions. -/
def section346_0_10_5 (provisionalAdministrator goodFaith withinFunctions : Prop) : Prop :=
  provisionalAdministrator ∧ goodFaith ∧ withinFunctions

/-- S-4.2, s. 346.0.10.6. Confirmed situation in preliminary report triggers next-stage agency intervention. -/
def section346_0_10_6 (preliminaryReportConfirmsSpecifiedSituation : Prop) : Prop :=
  preliminaryReportConfirmsSpecifiedSituation

/-- S-4.2, s. 346.0.10.7. Final report receipt precedes agency choices. -/
def section346_0_10_7 (agencyReceivedFinalProvisionalReport : Prop) : Prop :=
  agencyReceivedFinalProvisionalReport

/-- S-4.2, s. 346.0.11. Loss of specified eligibility as a ground for certificate decision. -/
def section346_0_11 (holderNoLongerMeetsSpecifiedStatutoryConditions : Prop) : Prop :=
  holderNoLongerMeetsSpecifiedStatutoryConditions

/-- S-4.2, s. 346.0.12. Agency may impose related requirements when deciding on certificates. -/
def section346_0_12 (coveredCertificateDecision agencyPrescribesComplianceAction : Prop) : Prop :=
  coveredCertificateDecision ∧ agencyPrescribesComplianceAction

/-- S-4.2, s. 346.0.13. Mandatory advance procedure before adverse certification decision. -/
def section346_0_13 (adverseCertificateDecision advanceProcedureFollowed : Prop) : Prop :=
  adverseCertificateDecision → advanceProcedureFollowed

/-- S-4.2, s. 346.0.14. Alternative order instead of revocation or refusal to renew. -/
def section346_0_14 (couldRevokeOrRefuseRenewal ordersInstead : Prop) : Prop :=
  couldRevokeOrRefuseRenewal ∧ ordersInstead

/-- S-4.2, s. 346.0.15. Written notification and reasons for agency decision. -/
def section346_0_15 (agencyDecision reportedInWritingWithReasons : Prop) : Prop :=
  agencyDecision → reportedInWritingWithReasons

/-- S-4.2, s. 346.0.16. Sixty-day challenge before Administrative Tribunal for covered adverse decisions. -/
def section346_0_16 (daysFromNotification : Nat) (coveredAdverseDecision : Prop) : Prop :=
  coveredAdverseDecision ∧ daysFromNotification ≤ 60

/-- S-4.2, s. 346.0.17. Contested agency must comply with §114 first-paragraph obligations. -/
def section346_0_17 (agencyDecisionContested obligationsUnderSection114 : Prop) : Prop :=
  agencyDecisionContested → obligationsUnderSection114

/-- S-4.2, s. 346.0.17.1. Nine-month lead time to send cessation plan including partial closure. -/
def section346_0_17_1 (monthsBeforeCessation : Nat) (operatorIntendsPartialOrTotalCessation : Prop) : Prop :=
  operatorIntendsPartialOrTotalCessation ∧ 9 ≤ monthsBeforeCessation

/-- S-4.2, s. 346.0.17.2. Cessation planning obligations follow to new lessor under stated conditions. -/
def section346_0_17_2 (alienationOrExtinctionOfTitle priorOperatorDidNotSendPlan : Prop) : Prop :=
  alienationOrExtinctionOfTitle ∧ priorOperatorDidNotSendPlan

/-- S-4.2, s. 346.0.18. Agency’s special follow-up duties triggered by adverse certification decision. -/
def section346_0_18 (coveredAdverseCertificationDecision : Prop) : Prop :=
  coveredAdverseCertificationDecision

/-- S-4.2, s. 346.0.19. Voluntary cessation and adverse certification triggers for operator obligations. -/
def section346_0_19 (operatorIntendsCessation adverseCertificateDecision : Prop) : Prop :=
  operatorIntendsCessation ∨ adverseCertificateDecision

/-- S-4.2, s. 346.0.20. Written agency permission required for valid transfer of certificate rights. -/
def section346_0_20 (transferCertificateRights agencyPermissionInWriting : Prop) : Prop :=
  transferCertificateRights → agencyPermissionInWriting

/-- S-4.2, s. 346.0.20.1. Protected name use subject to certification requirement. -/
def section346_0_20_1 (usesProtectedResidenceName verifiedCertificatePermission : Prop) : Prop :=
  usesProtectedResidenceName → verifiedCertificatePermission

/-- S-4.2, s. 346.0.20.2. Reasonable-ground evacuation power with advance notice and observations. -/
def section346_0_20_2 (agencyReasonablyBelievesDanger advanceReasonedWrittenNotice opportunityForObservations : Prop) : Prop :=
  agencyReasonablyBelievesDanger ∧ advanceReasonedWrittenNotice ∧ opportunityForObservations

/-- S-4.2, s. 346.0.20.3. Rent exemption during statutory evacuation. -/
def section346_0_20_3 (evacuatedUnderPreviousSection withinEvacuationPeriod : Prop) : Prop :=
  evacuatedUnderPreviousSection ∧ withinEvacuationPeriod

/-- S-4.2, s. 346.0.20.4. Lease resiliation notice at least fifteen days before departure and no more than sixty days after cessation. -/
def section346_0_20_4 (noticeDays daysAfterCessation : Nat) (coveredLeaseAndCertificateAction : Prop) : Prop :=
  coveredLeaseAndCertificateAction ∧ 15 ≤ noticeDays ∧ daysAfterCessation ≤ 60

/-- S-4.2, s. 346.0.20.5. Ministerial framework agreement with public security counterpart. -/
def section346_0_20_5 (ministerAgreesFrameworkWithPublicSecurityMinister : Prop) : Prop :=
  ministerAgreesFrameworkWithPublicSecurityMinister

/-- S-4.2, s. 346.0.21. Subdivision extends with modifications to designated lodging resources. -/
def section346_0_21 (designatedLodgingResource : Prop) : Prop :=
  designatedLodgingResource

/-- S-4.2, s. 346.1. Regional strategic planning within province-wide orientations and recognized standards. -/
def section346_1 (provinceWideOrientations consideredRecognizedStandards : Prop) : Prop :=
  provinceWideOrientations ∧ consideredRecognizedStandards

/-- S-4.2, s. 346.2. Minister approval required for agency strategic plan. -/
def section346_2 (strategicPlan ministerApproved : Prop) : Prop :=
  strategicPlan → ministerApproved

/-- S-4.2, s. 346.3. Agency coordination committee includes agency executive director. -/
def section346_3 (regionalCoordinationCommittee includesAgencyExecutiveDirector : Prop) : Prop :=
  regionalCoordinationCommittee ∧ includesAgencyExecutiveDirector

/-- S-4.2, s. 347. Agency proposal for modifying integrated regional services. -/
def section347 (agencyProposesChangeToMinister concernsRegionalIntegration : Prop) : Prop :=
  agencyProposesChangeToMinister ∧ concernsRegionalIntegration

/-- S-4.2, s. 348. Agency collaborates with institutions to develop English-language service access program. -/
def section348 (collaboratesWithInstitutions developsEnglishAccessProgram : Prop) : Prop :=
  collaboratesWithInstitutions ∧ developsEnglishAccessProgram

/-- S-4.2, s. 349. Duty to facilitate access in collaboration with cultural communities and institutions. -/
def section349 (worksWithCulturalCommunityBodies worksWithRegionalInstitutions : Prop) : Prop :=
  worksWithCulturalCommunityBodies ∧ worksWithRegionalInstitutions

/-- S-4.2, s. 349.1. Accessibility objective and regional specialist panel consultation. -/
def section349_1 (proposalImprovesSpecializedAccess panelConsulted : Prop) : Prop :=
  proposalImprovesSpecializedAccess ∧ panelConsulted

/-- S-4.2, s. 349.2. Minister must be convinced of accessibility improvement before acceptance. -/
def section349_2 (ministerConvincedOfImprovedAccessibility : Prop) : Prop :=
  ministerConvincedOfImprovedAccessibility

/-- S-4.2, s. 349.3. Procedural and ministerial authorization gates for associated clinic agreement. -/
def section349_3 (priorProcedureComplete ministerAuthorizedAgreement : Prop) : Prop :=
  priorProcedureComplete ∧ ministerAuthorizedAgreement

/-- S-4.2, s. 349.4. Clinic physicians must be subject to the statutory insurance agreement. -/
def section349_4 (practisesInAssociatedClinic subjectToSection19Agreement : Prop) : Prop :=
  practisesInAssociatedClinic → subjectToSection19Agreement

/-- S-4.2, s. 349.5. Prohibition on charging user for covered specialized clinic services. -/
def section349_5 (coveredSpecializedClinicService userCharged : Prop) : Prop :=
  coveredSpecializedClinicService → ¬ userCharged

/-- S-4.2, s. 349.6. Prior appointment required to provide covered clinic services. -/
def section349_6 (physicianProvidesCoveredClinicService appointedBeforehand : Prop) : Prop :=
  physicianProvidesCoveredClinicService → appointedBeforehand

/-- S-4.2, s. 349.7. Clinic operator gives physician list to signatory institution on signing. -/
def section349_7 (agreementSigned operatorGivesPhysicianListToInstitution : Prop) : Prop :=
  agreementSigned → operatorGivesPhysicianListToInstitution

/-- S-4.2, s. 349.8. Termination gateway for quality or safety concerns. -/
def section349_8 (reasonableGroundsRegardingServiceQualityOrSafety : Prop) : Prop :=
  reasonableGroundsRegardingServiceQualityOrSafety

/-- S-4.2, s. 349.9. Covered insured service may be included despite general insurance rules. -/
def section349_9 (agreementUnder349_3 insuredServiceInStatutoryCategory : Prop) : Prop :=
  agreementUnder349_3 ∧ insuredServiceInStatutoryCategory

/-- S-4.2, s. 350. Agency allocates resources for multi-year strategic plan. -/
def section350 (resourcesAtAgencyDisposal allocatedForMultiYearPlan : Prop) : Prop :=
  resourcesAtAgencyDisposal → allocatedForMultiYearPlan

/-- S-4.2, s. 351. Budget and subsidy control under ministerial rules. -/
def section351 (budgetOrSubsidyUnder350 controlledPerMinisterRules : Prop) : Prop :=
  budgetOrSubsidyUnder350 → controlledPerMinisterRules

/-- S-4.2, s. 352. Coordination of institution and community organization work. -/
def section352 (agencyCoordinatesInstitutionsAndCommunityOrganizations : Prop) : Prop :=
  agencyCoordinatesInstitutionsAndCommunityOrganizations

/-- S-4.2, s. 353. Promotion and cooperative implementation of population health activities. -/
def section353 (promotesPopulationHealthAndWellbeing cooperatesInImplementation : Prop) : Prop :=
  promotesPopulationHealthAndWellbeing ∧ cooperatesInImplementation

/-- S-4.2, s. 353.1. Minister may mandate interagency coordination. -/
def section353_1 (ministerialMandate servicesCoordinatedAcrossAgencies : Prop) : Prop :=
  ministerialMandate ∧ servicesCoordinatedAcrossAgencies

/-- S-4.2, s. 354. Agency role in setting supplemental access rules. -/
def section354 (agencyDefinesAdditionalAccessRulesForCoveredServices : Prop) : Prop :=
  agencyDefinesAdditionalAccessRulesForCoveredServices

/-- S-4.2, s. 355. Agency determines procedure for coordinated access mechanisms. -/
def section355 (agencyDeterminesCoordinationMechanismProcedure : Prop) : Prop :=
  agencyDeterminesCoordinationMechanismProcedure

/-- S-4.2, s. 356. Covered institutions submit access criteria. -/
def section356 (institutionCoveredBySection355 submitsAccessCriteria : Prop) : Prop :=
  institutionCoveredBySection355 → submitsAccessCriteria

/-- S-4.2, s. 357. Youth protection centres subject to regional child placement coordination. -/
def section357 (agencyOverseesChildPlacementCoordination institutionOperatesYouthProtectionCentre : Prop) : Prop :=
  agencyOverseesChildPlacementCoordination ∧ institutionOperatesYouthProtectionCentre

/-- S-4.2, s. 358. Agency ensures access functions of reception, assessment and referral. -/
def section358 (institutionsPerformReceptionAssessmentReferral agencyEnsures : Prop) : Prop :=
  institutionsPerformReceptionAssessmentReferral ∧ agencyEnsures

/-- S-4.2, s. 359. Regional coordination purpose for emergency case distribution. -/
def section359 (coordinationForEmergencyCaseDistribution agencyAndRegionalDepartment : Prop) : Prop :=
  coordinationForEmergencyCaseDistribution ∧ agencyAndRegionalDepartment

/-- S-4.2, s. 360. Specific medical activity undertaking required to participate. -/
def section360 (generalPractitionerSeeksParticipation undertakesSpecifiedActivities : Prop) : Prop :=
  generalPractitionerSeeksParticipation → undertakesSpecifiedActivities

/-- S-4.2, s. 361. Agency determines activities on the basis of available recommendations. -/
def section361 (agencyEstablishesActivities considersDepartmentRecommendations : Prop) : Prop :=
  agencyEstablishesActivities ∧ considersDepartmentRecommendations

/-- S-4.2, s. 361.1. Specialist within an agreement-covered specialty. -/
def section361_1 (specialist specialtyWithinInsuranceAgreement : Prop) : Prop :=
  specialist ∧ specialtyWithinInsuranceAgreement

/-- S-4.2, s. 361.2. Agreement may adjust permitted nature and participation level. -/
def section361_2 (coveredAgreement adjustsActivityTypeOrParticipationLevel : Prop) : Prop :=
  coveredAgreement ∧ adjustsActivityTypeOrParticipationLevel

/-- S-4.2, s. 362. Agency sends activity options on application. -/
def section362 (physicianAppliesToAgency agencySendsActivityList : Prop) : Prop :=
  physicianAppliesToAgency → agencySendsActivityList

/-- S-4.2, s. 363. Written qualifying activity undertaking for agency authorization. -/
def section363 (writtenUndertaking specificActivityCovered : Prop) : Prop :=
  writtenUndertaking ∧ specificActivityCovered

/-- S-4.2, s. 364. Continued agreement participation condition. -/
def section364 (undertakingRespected notDischargedUnderAgreement : Prop) : Prop :=
  undertakingRespected ∧ notDischargedUnderAgreement

/-- S-4.2, s. 364.1. Agency may periodically review undertaking under agreement procedure. -/
def section364_1 (periodicAgencyReview conformsToAgreementProcedure : Prop) : Prop :=
  periodicAgencyReview ∧ conformsToAgreementProcedure

/-- S-4.2, s. 365. Noncompliance finding and opportunity to present observations before termination. -/
def section365 (agencyFindsUndertakingNotRespected physicianMayPresentObservations : Prop) : Prop :=
  agencyFindsUndertakingNotRespected ∧ physicianMayPresentObservations

/-- S-4.2, s. 366. Agreement arbitration gateway for participation decision. -/
def section366 (physicianDisagrees refusalOrTerminationOfParticipation : Prop) : Prop :=
  physicianDisagrees ∧ refusalOrTerminationOfParticipation

/-- S-4.2, s. 366.1. Sections 362–366 extend with modifications to covered medical specialists. -/
def section366_1 (sectionNumber : Nat) (coveredSpecialist : Prop) : Prop :=
  coveredSpecialist ∧ 362 ≤ sectionNumber ∧ sectionNumber ≤ 366

/-- S-4.2, s. 370.1. Regional nursing commission exists where agency established. -/
def section370_1 (regionHasAgency nursingCommissionEstablished : Prop) : Prop :=
  regionHasAgency → nursingCommissionEstablished

/-- S-4.2, s. 370.2. Nursing commission designation, term and management determined by agency by-law. -/
def section370_2 (nursingCommissionDesignationTermAndOperation agencyBylawApplies : Prop) : Prop :=
  nursingCommissionDesignationTermAndOperation ∧ agencyBylawApplies

/-- S-4.2, s. 370.3. Nursing commission advises on service organization, distribution or integration. -/
def section370_3 (nursingCommissionAdvisesAgencyBoard onOrganizationDistributionOrIntegration : Prop) : Prop :=
  nursingCommissionAdvisesAgencyBoard ∧ onOrganizationDistributionOrIntegration

/-- S-4.2, s. 370.4. Nursing commission may create committees necessary for its objects. -/
def section370_4 (nursingCommitteeNecessaryForObjects : Prop) : Prop :=
  nursingCommitteeNecessaryForObjects

/-- S-4.2, s. 370.5. Regional multidisciplinary commission exists where agency established. -/
def section370_5 (regionHasAgency multidisciplinaryCommissionEstablished : Prop) : Prop :=
  regionHasAgency → multidisciplinaryCommissionEstablished

/-- S-4.2, s. 370.6. Multidisciplinary commission designation, term and management determined by agency by-law. -/
def section370_6 (multidisciplinaryDesignationTermAndOperation agencyBylawApplies : Prop) : Prop :=
  multidisciplinaryDesignationTermAndOperation ∧ agencyBylawApplies

/-- S-4.2, s. 370.7. Multidisciplinary commission advises on service organization, distribution or integration. -/
def section370_7 (multidisciplinaryCommissionAdvisesAgencyBoard onOrganizationDistributionOrIntegration : Prop) : Prop :=
  multidisciplinaryCommissionAdvisesAgencyBoard ∧ onOrganizationDistributionOrIntegration

/-- S-4.2, s. 370.8. Multidisciplinary commission may create committees necessary for its objects. -/
def section370_8 (multidisciplinaryCommitteeNecessaryForObjects : Prop) : Prop :=
  multidisciplinaryCommitteeNecessaryForObjects

/-- S-4.2, s. 371. Agency creates public health department and safeguards covered personal or confidential information. -/
def section371 (agencyEstablishesPublicHealthDepartment protectsCoveredInformation : Prop) : Prop :=
  agencyEstablishesPublicHealthDepartment ∧ protectsCoveredInformation

/-- S-4.2, s. 372. Public health director appointed by Minister on agency recommendation. -/
def section372 (agencyRecommends ministerAppointsPublicHealthDirector : Prop) : Prop :=
  agencyRecommends ∧ ministerAppointsPublicHealthDirector

/-- S-4.2, s. 372.1. Alternative triggers for Minister’s temporary reassignment of public health powers. -/
def section372_1 (directorUnable graveMisconduct toleratesPopulationHealthThreat : Prop) : Prop :=
  directorUnable ∨ graveMisconduct ∨ toleratesPopulationHealthThreat

end QuebecLaw.InuitNaskapiHealthServices.Provisions421To630
