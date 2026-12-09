namespace QuebecLaw.CollectiveAgreementDecrees

def section1DefaultDefinitionsApply (contextRequiresOtherwise : Bool) : Bool :=
  !contextRequiresOtherwise

def section1AgriculturalExploitation (farm developedByFarmerOrEmployees : Bool) : Bool :=
  farm && developedByFarmerOrEmployees

def section1CertifiedAssociation
    (recognizedByTribunalUnderLabourCode representsAllOrSomeOfEmployersEmployees : Bool) : Bool :=
  recognizedByTribunalUnderLabourCode && representsAllOrSomeOfEmployersEmployees

def section1EmployersAssociation
    (groupOfEmployers studiesAndSafeguardsMembersEconomicInterests
      assistsCollectiveAgreementNegotiationAndApplication : Bool) : Bool :=
  groupOfEmployers && studiesAndSafeguardsMembersEconomicInterests &&
    assistsCollectiveAgreementNegotiationAndApplication

def section1EmployeeAssociation
    (organizedEmployeeGroup studiesSafeguardsAndDevelopsEconomicSocialEducationalInterests
      negotiatesAndAppliesCollectiveAgreements : Bool) : Bool :=
  organizedEmployeeGroup && studiesSafeguardsAndDevelopsEconomicSocialEducationalInterests &&
    negotiatesAndAppliesCollectiveAgreements

def section1Committee (parityCommittee constitutedAsResultOfDecree : Bool) : Bool :=
  parityCommittee && constitutedAsResultOfDecree

def section1CollectiveAgreement
    (collectiveAgreementUnderLabourCode writtenEmploymentConditionsAgreement
      basedOnAtLeastOneCollectiveAgreement betweenQualifyingEmployeeAndEmployerParties : Bool) :
    Bool :=
  collectiveAgreementUnderLabourCode || (writtenEmploymentConditionsAgreement &&
    basedOnAtLeastOneCollectiveAgreement && betweenQualifyingEmployeeAndEmployerParties)

def section1Employer (personPartnershipOrAssociation hasWorkDoneByEmployee : Bool) : Bool :=
  personPartnershipOrAssociation && hasWorkDoneByEmployee

def section1ProfessionalEmployer (employer hasEmployeeWithinDecreeScope : Bool) : Bool :=
  employer && hasEmployeeWithinDecreeScope

def section1Minister : String := "Minister of Labour"

inductive RemunerationKind where
  | money
  | pecuniaryCompensationOrBenefit
  | other
  deriving DecidableEq

def section1DecreeWage (kind : RemunerationKind)
    (determinedInDecree forLabourGovernedByDecree : Bool) : Bool :=
  decide (kind ≠ .other) && determinedInDecree && forLabourGovernedByDecree

inductive CoveredEmployeeWork where
  | apprentice
  | unskilledLabourerOrWorkman
  | skilledWorkmanOrJourneyman
  | artisan
  | clerkOrEmployee
  | other
  deriving DecidableEq

inductive WorkingArrangement where
  | individually
  | inCrew
  | inPartnership

def section1Employee (work : CoveredEmployeeWork) (_arrangement : WorkingArrangement) : Bool :=
  decide (work ≠ .other)

inductive ExtensionTerritory where
  | quebec
  | designatedRegionOfQuebec

def section2ExtensionDecreePermitted (agreementCoversTradeIndustryCommerceOrOccupation : Bool)
    (_territory : ExtensionTerritory) : Bool :=
  agreementCoversTradeIndustryCommerceOrOccupation

def section2ExtensionBinds (effectiveDecree employeeOrProfessionalEmployer withinDecreeScope
    withinDesignatedTerritory : Bool) : Bool :=
  effectiveDecree && employeeOrProfessionalEmployer && withinDecreeScope && withinDesignatedTerritory

def section3MayApplyForDecree (partyToAgreement : Bool) : Bool :=
  partyToAgreement

def section4ApplicationComplies
    (addressedToMinister trueCopyOfAgreement submittedTrueCopyOfAnySupportingCollectiveAgreement :
      Bool) : Bool :=
  addressedToMinister && trueCopyOfAgreement && submittedTrueCopyOfAnySupportingCollectiveAgreement

def section4SingleDecreeForSeveralAgreementsPermitted (multipleAgreementsReceived : Bool) : Bool :=
  multipleAgreementsReceived

def section4_1MinisterMayRequireMaterial
    (partyOrMember ministerConsidersMaterialNecessaryForAssessment : Bool) : Bool :=
  partyOrMember && ministerConsidersMaterialNecessaryForAssessment

def section4_2ApplicationAdmissible
    (ministerConsidersSections3_4And4_1CompliedWith criteriaUnder6_9And9_1MetOnInitialExamination :
      Bool) : Bool :=
  ministerConsidersSections3_4And4_1CompliedWith && criteriaUnder6_9And9_1MetOnInitialExamination

def section4_2MayDecideInadmissible
    (informedApplicantOfIntentionAndReasons allowedObservations allowedCompletionDocumentsIfAppropriate :
      Bool) : Bool :=
  informedApplicantOfIntentionAndReasons && allowedObservations &&
    allowedCompletionDocumentsIfAppropriate

def section5PublicationComplies
    (gazetteNoticeAndDraftDecree frenchLanguageNewspaperNotice englishLanguageNewspaperNotice :
      Bool) : Bool :=
  gazetteNoticeAndDraftDecree && frenchLanguageNewspaperNotice && englishLanguageNewspaperNotice

def section5ApplicantBearsNewspaperPublicationAndTranslationCosts : Bool := true

def section5NewspaperNoticeDeadlineComplies (noticeSpecifiesObjectionDeadline
    ministerConsidersShorterPeriodUrgent noticeStatesReasonForShortening : Bool)
    (specifiedDaysAfterPublication : Nat) : Bool :=
  noticeSpecifiesObjectionDeadline &&
    (decide (specifiedDaysAfterPublication = 45) ||
      (decide (specifiedDaysAfterPublication < 45) &&
        ministerConsidersShorterPeriodUrgent && noticeStatesReasonForShortening))

structure ExtensionRecommendationCriteria where
  publishedPeriodExpired : Bool
  ministerConsidersProposedFieldAppropriate : Bool
  agreementTermsPreponderantInEstablishingEmploymentConditions : Bool
  noSeriousInconvenienceToEnterprisesCompetingWithBusinessesEstablishedOutsideQuebec : Bool
  noSignificantImpairmentToEmploymentPreservationAndDevelopment : Bool
  classificationsDoNotUndulyBurdenManagementIfApplicable : Bool
  consideredWorkProductsServicesMarketAndOtherDecrees : Bool
  consideredRegionalConditionsIfApplicable : Bool

def section6MinisterMayRecommendExtension (criteria : ExtensionRecommendationCriteria) : Bool :=
  criteria.publishedPeriodExpired && criteria.ministerConsidersProposedFieldAppropriate &&
    criteria.agreementTermsPreponderantInEstablishingEmploymentConditions &&
    criteria.noSeriousInconvenienceToEnterprisesCompetingWithBusinessesEstablishedOutsideQuebec &&
    criteria.noSignificantImpairmentToEmploymentPreservationAndDevelopment &&
    criteria.classificationsDoNotUndulyBurdenManagementIfApplicable &&
    criteria.consideredWorkProductsServicesMarketAndOtherDecrees &&
    criteria.consideredRegionalConditionsIfApplicable

def section6MinisterMayRecommendAppropriateChanges (extensionRecommendationPermitted : Bool) :
    Bool :=
  extensionRecommendationPermitted

inductive DecreeAmendmentKind where
  | ordinary
  | designateAddOrSubstituteContractingParty
  | correctWritingCalculationOrOtherClericalError
  deriving DecidableEq

inductive AmendmentProcedureSection where
  | section4
  | section4_1
  | section4_2
  | section5
  | section6
  deriving DecidableEq

def section6_1ProcedureApplies (kind : DecreeAmendmentKind) (provision : AmendmentProcedureSection) :
    Bool :=
  decide (kind = .ordinary ∨ provision = .section4_1 ∨ provision = .section5)

def section6_1CommitteeBearsNewspaperPublicationAndTranslationCosts : Bool := true

def section6_2BroaderReviewPermitted (kind : DecreeAmendmentKind)
    (ministerConsidersNecessary basedOnSection6Criteria : Bool) : Bool :=
  decide (kind = .ordinary) && ministerConsidersNecessary && basedOnSection6Criteria

def section6_2MinisterMayDemandMaterialForBroaderReview
    (broaderReviewUnderSection6_2 ministerConsidersMaterialNecessary : Bool) : Bool :=
  broaderReviewUnderSection6_2 && ministerConsidersMaterialNecessary

def section6_2BroaderRevisionRecommendationPermitted
    (broaderReviewPermitted consultedContractingPartiesOrCommittee section5PublicationCompleted :
      Bool) : Bool :=
  broaderReviewPermitted && consultedContractingPartiesOrCommittee && section5PublicationCompleted

def section6_3NonrecommendationNoticeComplies
    (ministerDidNotRecommendApproval informedApplicantInWriting specifiesReasons : Bool) : Bool :=
  !ministerDidNotRecommendApproval || (informedApplicantInWriting && specifiesReasons)

end QuebecLaw.CollectiveAgreementDecrees
