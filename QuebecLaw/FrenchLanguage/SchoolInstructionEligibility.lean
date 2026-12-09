namespace QuebecLaw.FrenchLanguage

def section74_mayRequest (parentWithParentalAuthority deFactoCustodian
    parentalAuthorityHolderObjects : Prop) : Prop :=
  parentWithParentalAuthority ∨ (deFactoCustodian ∧ ¬ parentalAuthorityHolderObjects)

def section74_temporarySuspensionPermitted (parentMadeRequest otherParentObjectsInWriting : Prop) :
    Prop :=
  parentMadeRequest ∧ otherParentObjectsInWriting

inductive EligibilityDecisionSource where
  | section73 | section81 | section85 | section86_1

def section75_designatedDecisionAuthority (_source : EligibilityDecisionSource)
    (ministerEmpoweredDesignee : Prop) : Prop := ministerEmpoweredDesignee

def section75_relevantMaterialMayBeRequired
    (requestedByDesignee relevantToVerification : Prop) : Prop :=
  requestedByDesignee ∧ relevantToVerification

def section75_designeesInformationRequirements (relevantMaterialRequired providedWithinSetTime
    affidavitRequired verifiedByAccompanyingAffidavit : Prop) : Prop :=
  relevantMaterialRequired → providedWithinSetTime ∧ (affidavitRequired → verifiedByAccompanyingAffidavit)

def section76_frenchAttendanceDoesNotBarVerification (otherwiseWithinDesigneesPower : Prop)
    (_receivingOrAboutToReceiveFrenchInstruction : Prop) : Prop :=
  otherwiseWithinDesigneesPower

def section76_parentHistoricalEligibilityRoute (parentAttendedAfterAugust26Of1977
    attendedBeforeApril17Of1982 eligibleUnderApplicableCurrentSection73
    eligibleUnderFormerSection73WithAddedQuebecPrimaryInstructionCondition : Prop) : Prop :=
  parentAttendedAfterAugust26Of1977 ∧
    ((attendedBeforeApril17Of1982 ∧ eligibleUnderFormerSection73WithAddedQuebecPrimaryInstructionCondition) ∨
      (¬ attendedBeforeApril17Of1982 ∧ eligibleUnderApplicableCurrentSection73))

inductive DeemedEnglishInstructionSource where
  | section73 | section76 | section86_1

def section76_1_deemedInstructionForSection73 (_source : DeemedEnglishInstructionSource)
    (declaredEligible : Prop) : Prop := declaredEligible

def section77_certificateAbsolutelyNull (obtainedFraudulently orByFalseRepresentation : Prop) :
    Prop :=
  obtainedFraudulently ∨ orByFalseRepresentation

def section78_ministerMayRevokeCertificate (issuedInError : Prop) : Prop := issuedInError

def section78_1_permittingInstructionProhibited (permitsOrToleratesEnglishInstruction
    childIneligible : Prop) : Prop := permitsOrToleratesEnglishInstruction ∧ childIneligible

def section78_2_circumventionProhibited (createsOperatesPrivateSchoolOrChangesInstruction
    intendsToCircumventEligibilityRules operatesPrivateSchoolPrincipallyToCreateOtherwiseUnavailableEligibility :
    Prop) : Prop :=
  (createsOperatesPrivateSchoolOrChangesInstruction ∧ intendsToCircumventEligibilityRules) ∨
    operatesPrivateSchoolPrincipallyToCreateOtherwiseUnavailableEligibility

def section78_3_conductProhibited (falseOrMisleadingStatementToMinisterOrDesignee
    refusesMaterialTheyMayObtain : Prop) : Prop :=
  falseOrMisleadingStatementToMinisterOrDesignee ∨ refusesMaterialTheyMayObtain

def section79_newEnglishInstructionAuthorization
    (alreadyOffersEnglishInstruction priorExpressMinisterialAuthorization : Prop) : Prop :=
  alreadyOffersEnglishInstruction ∨ priorExpressMinisterialAuthorization

def section79_schoolBodyArrangementDuty (eligibleChild arrangementsNecessary
    arrangementsMadeUnderEducationAct213 : Prop) : Prop :=
  (eligibleChild ∧ arrangementsNecessary) → arrangementsMadeUnderEducationAct213

def section79_authorizationGrantDuty (ministerFindsEligiblePupilCountWarrants
    authorizationGranted : Prop) : Prop :=
  ministerFindsEligiblePupilCountWarrants → authorizationGranted

inductive EligibilityRegulationSubject where
  | schoolBodyRole | filingAndReviewFees | filingDeadline | supportingMaterial

def section80_procedureMayBeRegulated (_subject : EligibilityRegulationSubject)
    (underSection73Or86_1 : Prop) : Prop := underSection73Or86_1

def section81_learningDisabilityExemption (parentRequests seriousLearningDisability
    englishInstructionNeededToFacilitateLearning : Prop) : Prop :=
  parentRequests ∧ seriousLearningDisability ∧ englishInstructionNeededToFacilitateLearning

def section81_siblingMayBeExempted (siblingGrantedLearningDisabilityExemption : Prop) : Prop :=
  siblingGrantedLearningDisabilityExemption

inductive EligibilityReviewDecision where
  | section73 | section76 | section77 | section78 | section81 | section84_1 | section85 | section86_1

def section83_4_mayContestBeforeAdministrativeTribunal (_decision : EligibilityReviewDecision)
    (daysFromNotification : Nat) : Prop := daysFromNotification ≤ 60

def section84_secondaryCertificateFrenchCondition (spokenFrenchMeetsCurriculum
    writtenFrenchMeetsCurriculum : Prop) : Prop :=
  spokenFrenchMeetsCurriculum ∧ writtenFrenchMeetsCurriculum

def section84_1_temporaryForeignChildExemption (foreignNational temporarilyInQuebec parentRequests
    qualifyingWorkOrStudyPermit dependentOfQualifyingPermitHolder
    exemptFromStayConsentAndAuthorityHolderTemporaryForeignWorkerOrStudent
    regulatoryConditionsSatisfied : Prop) : Prop :=
  foreignNational ∧ temporarilyInQuebec ∧ parentRequests ∧ regulatoryConditionsSatisfied ∧
    (qualifyingWorkOrStudyPermit ∨ dependentOfQualifyingPermitHolder ∨
      exemptFromStayConsentAndAuthorityHolderTemporaryForeignWorkerOrStudent)

def section84_1_initialTermAndRenewalRequirements (termAtMostThreeYears renewal : Prop) : Prop :=
  termAtMostThreeYears ∧ ¬ renewal

def section84_1_extendedEndDate (initialEnd june30OfEndingSchoolYear : Nat) : Nat :=
  max initialEnd june30OfEndingSchoolYear

def section85_otherTemporaryStayExemption (temporarilyInQuebec parentRequests
    couldBenefitUnder84_1 regulatoryCasesAndConditionsSatisfied : Prop) : Prop :=
  temporarilyInQuebec ∧ parentRequests ∧ ¬ couldBenefitUnder84_1 ∧ regulatoryCasesAndConditionsSatisfied

def section85_1_humanitarianEligibilityGround
    (designeeRefused seriousFamilyOrHumanitarianSituation reasonedRequest committeeRecommends : Prop)
    (daysFromUnfavorableNotification : Nat) : Prop :=
  designeeRefused ∧ seriousFamilyOrHumanitarianSituation ∧ reasonedRequest ∧ committeeRecommends ∧
    daysFromUnfavorableNotification ≤ 30

def section85_1_committeeAndMinisterReporting
    (threeMinisterDesignatedMembers committeeReportsObservationsAndRecommendation
      ministerReportsNumberAndGrounds : Prop) : Prop :=
  threeMinisterDesignatedMembers ∧ committeeReportsObservationsAndRecommendation ∧
    ministerReportsNumberAndGrounds

def section86_reciprocityRegulationPower (personCoveredByQuebecAgreementWithAnotherProvince : Prop) :
    Prop := personCoveredByQuebecAgreementWithAnotherProvince

def section86_1_orderRoute (parentRequests governmentOrder
    parentReceivedMajorityEnglishElementaryElsewhereInCanadaAndPriorDomicileInComparableJurisdiction
    parentEstablishesQuebecDomicileAndChildReceivedRecentEnglishInstructionInNamedJurisdiction
    youngerSiblingOfEligibleChild : Prop) : Prop :=
  parentRequests ∧ governmentOrder ∧
    (parentReceivedMajorityEnglishElementaryElsewhereInCanadaAndPriorDomicileInComparableJurisdiction ∨
      parentEstablishesQuebecDomicileAndChildReceivedRecentEnglishInstructionInNamedJurisdiction ∨
      youngerSiblingOfEligibleChild)

def section86_1_sections76Through79Apply (personCovered : Prop) : Prop := personCovered

def section87_actDoesNotPreventIndigenousInstruction
    (indigenousLanguageInstructionToFirstNations inuktitutInstructionToInuit : Prop) : Prop :=
  indigenousLanguageInstructionToFirstNations ∨ inuktitutInstructionToInuit

inductive IndigenousSchoolBoard where
  | cree | kativik

inductive IndigenousBoardLanguage where
  | cree | inuktitut | anotherLanguageUsedByRelevantCommunityOnNovember11Of1975

def section88_languageRecognized (board : IndigenousSchoolBoard) :
    IndigenousBoardLanguage → Prop
  | .anotherLanguageUsedByRelevantCommunityOnNovember11Of1975 => True
  | .cree => match board with | .cree => True | .kativik => False
  | .inuktitut => match board with | .cree => False | .kativik => True

def section88_boardDuties (pursuesFrenchInstructionObjective
    commissionersSetPaceAfterConsultingAppropriateCommittee
    takesMeasuresWithMinistryForApplicationOfSections72Through86ToOtherChildren : Prop) : Prop :=
  pursuesFrenchInstructionObjective ∧ commissionersSetPaceAfterConsultingAppropriateCommittee ∧
    takesMeasuresWithMinistryForApplicationOfSections72Through86ToOtherChildren

def section88_educationActCrossReferenceForSection79 : Nat := 450

def section88_adaptedApplicationToNaskapiOfSchefferville : Prop := True

end QuebecLaw.FrenchLanguage
