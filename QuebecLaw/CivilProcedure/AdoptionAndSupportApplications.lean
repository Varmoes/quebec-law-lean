namespace QuebecLaw.CivilProcedure

inductive AdoptionEligibilityServiceRecipient where
  | knownParents
  | tutorIfAny
  | child
  deriving Repr, DecidableEq

def article435AdoptionEligibilityServiceRecipients (parentsKnown hasTutor judgeOrdersChildService :
    Bool) (childCompletedYears : Nat) : List AdoptionEligibilityServiceRecipient :=
  (if parentsKnown then [.knownParents] else []) ++
    (if hasTutor then [.tutorIfAny] else []) ++
    (if 14 ≤ childCompletedYears || (10 ≤ childCompletedYears && judgeOrdersChildService)
      then [.child] else [])

inductive AdoptionPlacementApplicationActor where
  | adopterAndYouthProtectionDirector
  | adopterAlone
  | parentOrSpouseWhoAppliedAloneUnderCivilCode560
  | other
  deriving Repr, DecidableEq

def article436PlacementApplicantPermitted (adoptionBasedOnSpecialConsent : Bool) :
    AdoptionPlacementApplicationActor → Bool
  | .adopterAndYouthProtectionDirector | .parentOrSpouseWhoAppliedAloneUnderCivilCode560 => true
  | .adopterAlone => adoptionBasedOnSpecialConsent
  | .other => false

def article436_1ParentOfOriginDocumentRequired (placementOrTransferApplication
    adoptionBasedOnSpecialConsent childSubjectToReport : Bool) : Bool :=
  placementOrTransferApplication && adoptionBasedOnSpecialConsent && !childSubjectToReport

def article436_1ParentOfOriginDocumentRequirementMet (documentRequired
    documentWithRequiredInformationFiledWithApplication : Bool) : Bool :=
  !documentRequired || documentWithRequiredInformationFiledWithApplication

inductive AdoptionPlacementNoticeSender where
  | directorOfYouthProtection
  | applicantForSpecialConsent
  deriving Repr, DecidableEq

/-- The ordinary assignment to the Director expressly covers notice to qualifying
parents or tutor. For a special-consent adoption the applicant gives notice. -/
def article437PlacementNoticeSender (adoptionBasedOnSpecialConsent : Bool) :
    AdoptionPlacementNoticeSender :=
  if adoptionBasedOnSpecialConsent then .applicantForSpecialConsent else .directorOfYouthProtection

def article437NotifyChildWithApplicantsNameAndDomicile (childCompletedYears : Nat) : Bool :=
  decide (10 ≤ childCompletedYears)

def article437NotifyParentOrTutor (domiciledInQuebec consentedInYearPrecedingApplication : Bool) :
    Bool :=
  domiciledInQuebec && consentedInYearPrecedingApplication

inductive PlacementRevocationServiceRecipient where
  | adopter
  | child
  deriving Repr, DecidableEq

/-- The Director receives notice and advises prior recipients. The special-consent
branch separately specifies recipients of formal service. -/
def article438SpecialConsentRevocationServiceRecipients (specialConsent : Bool)
    (childCompletedYears : Nat) : List PlacementRevocationServiceRecipient :=
  if !specialConsent then []
  else if 10 ≤ childCompletedYears then [.adopter, .child]
  else [.adopter]

inductive AdoptionReportNoticeToChild where
  | noRouteEstablishedUnderThisRule
  | discretionary
  | required
  deriving Repr, DecidableEq

/-- The adverse report and contestation deadline are sent to the adopter and, if
applicable, the child's tutor or lawyer. -/
def article439NotifyAdopterAndApplicableTutorOrLawyer (adverseAdaptationReportFiled : Bool) :
    Bool :=
  adverseAdaptationReportFiled

def article439ReportNoticeToChild (adverseAdaptationReportFiled courtIntendsToDismissBasedOnReport :
    Bool) (childCompletedYears : Nat) : AdoptionReportNoticeToChild :=
  if !adverseAdaptationReportFiled || childCompletedYears < 14 then .noRouteEstablishedUnderThisRule
  else if courtIntendsToDismissBasedOnReport then .required
  else .discretionary

def article440AdoptionApplicationProperlyMade (adopterApplies : Bool) (adopterCount : Nat)
    (applicationMadeJointly : Bool) : Bool :=
  adopterApplies && (adopterCount == 1 || (adopterCount == 2 && applicationMadeJointly))

inductive AdultAdoptionProcessRecipient where
  | adultAdopteeServed
  | marriedOrCivilUnionSpouseNotified
  | childrenAgedFourteenOrOverNotified
  | ascendantsNotified
  deriving Repr, DecidableEq

def article441Recipients (hasSpouseCovered hasChildrenAgedFourteenOrOver hasAscendants : Bool) :
    List AdultAdoptionProcessRecipient :=
  [.adultAdopteeServed] ++ (if hasSpouseCovered then [.marriedOrCivilUnionSpouseNotified] else []) ++
    (if hasChildrenAgedFourteenOrOver then [.childrenAgedFourteenOrOverNotified] else []) ++
    (if hasAscendants then [.ascendantsNotified] else [])

/-- The applicant may also attach ancillary applications such as a change of the adoptee's name. -/
def article442ForeignAdoptionRecognitionDocumentsMet
    (certifiedAdoptionOrderAndForeignLegislationFiledWithApplication : Bool) : Bool :=
  certifiedAdoptionOrderAndForeignLegislationFiledWithApplication

/-- Articles 617 to 619 apply to the mediation. No court application is required for this route. -/
def article442_1PartiesMayUseAccreditedMediator (civilCode579Agreement
    negotiatingOrReviewingAfterPlacementOrder disputeAboutApplicationOfAgreement
    mediatorCertifiedUnderArticle619Regulations : Bool) : Bool :=
  civilCode579Agreement &&
    (negotiatingOrReviewingAfterPlacementOrder || disputeAboutApplicationOfAgreement) &&
    mediatorCertifiedUnderArticle619Regulations

inductive ChildSupportDeterminationStandardInput where
  | parentsCombinedBasicContribution
  | childcareExpenses
  | postsecondaryEducationExpenses
  | specialChildExpenses
  | eachParentsCustodialTime
  deriving Repr, DecidableEq

def article443ListedStandardInputs : List ChildSupportDeterminationStandardInput :=
  [.parentsCombinedBasicContribution, .childcareExpenses, .postsecondaryEducationExpenses,
    .specialChildExpenses, .eachParentsCustodialTime]

structure ChildSupportRegulatoryInstrumentsFacts where
  standardsEstablishedByRegulation : Bool
  statementAndDeterminationFormEstablishedAndPublishedInGazette : Bool
  basicContributionTablePublishedUsingDisposableIncomeAndNumberOfChildren : Bool
  accompanyingDocumentsIdentified : Bool
  deriving Repr

def ChildSupportRegulatoryInstrumentsFacts.article443RequirementsMet
    (facts : ChildSupportRegulatoryInstrumentsFacts) : Bool :=
  facts.standardsEstablishedByRegulation && facts.statementAndDeterminationFormEstablishedAndPublishedInGazette &&
    facts.basicContributionTablePublishedUsingDisposableIncomeAndNumberOfChildren &&
    facts.accompanyingDocumentsIdentified

def article444PartysDocumentsComplete (statementFiled parentalChildSupportCase
    completedDeterminationFormAndOtherPrescribedDocumentsFiled : Bool) : Bool :=
  statementFiled &&
    (!parentalChildSupportCase || completedDeterminationFormAndOtherPrescribedDocumentsFiled)

inductive SupportRulingRoute where
  | plaintiffDocumentsIncomplete
  | ordinaryRouteAvailable
  | defenceNotHeardCourtMayRuleAfterHearingPlaintiffAndExaminingDocuments
  | conditionalReliefFromDefaultRoute
  deriving Repr, DecidableEq

def article444RulingRoute (plaintiffDocumentsComplete defendantDocumentsComplete
    courtRelievesDefendantBeforeRuling : Bool) : SupportRulingRoute :=
  if !plaintiffDocumentsComplete then .plaintiffDocumentsIncomplete
  else if defendantDocumentsComplete then .ordinaryRouteAvailable
  else if courtRelievesDefendantBeforeRuling then .conditionalReliefFromDefaultRoute
  else .defenceNotHeardCourtMayRuleAfterHearingPlaintiffAndExaminingDocuments

/-- The statements are confidential and collected only for administering the support payment statute. -/
def article444StatementsDestroyed (judgmentGrantedNoSupport
    yearSinceFilingElapsedWithoutJudgment : Bool) : Bool :=
  judgmentGrantedNoSupport || yearSinceFilingElapsedWithoutJudgment

def article445DefaultMutualNotificationRulesApply (agreementOnDocumentDelivery : Bool) : Bool :=
  !agreementOnDocumentDelivery

/-- The prescribed documents sent by the applicant do not include article 444 statements. -/
def article445DefaultNotificationRequirementsMet (applicationAndRequiredNonStatementDocumentsSent
    otherParentSentRequiredDocumentsAfterReceivingApplication : Bool)
    (daysOtherParentNotifiedBeforePresentation : Nat) : Bool :=
  applicationAndRequiredNonStatementDocumentsSent && otherParentSentRequiredDocumentsAfterReceivingApplication &&
    decide (5 ≤ daysOtherParentNotifiedBeforePresentation)

def article446CourtMaySupplementInformation (incompleteOrContested
    courtOtherwiseConsidersItNecessary : Bool) : Bool :=
  incompleteOrContested || courtOtherwiseConsidersItNecessary

/-- Asset values and actual or potential income are non-exhaustive considerations. -/
def article446CourtMayConsiderAssetsAndIncome (determinesParentalIncome : Bool) : Bool :=
  determinesParentalIncome

structure ChildSupportJudgmentFacts where
  childSupportDeterminedWithoutConsideringSpousalClaim : Bool
  judgmentAwardsBoth : Bool
  amountsClearlyDistinguished : Bool
  determinationFormUsedByCourtAttached : Bool
  deriving Repr

def ChildSupportJudgmentFacts.article447RequirementsMet (facts : ChildSupportJudgmentFacts) :
    Bool :=
  facts.childSupportDeterminedWithoutConsideringSpousalClaim &&
    (!facts.judgmentAwardsBoth || facts.amountsClearlyDistinguished) &&
    facts.determinationFormUsedByCourtAttached

def article448AgreementRequirementsMet (agreedAmountDiffersFromRules
    preciseReasonsInAgreementAndDeterminationForm : Bool) : Bool :=
  !agreedAmountDiffersFromRules || preciseReasonsInAgreementAndDeterminationForm

def article448JudgmentRequirementsMet (differsFromParentsAgreement
    contestedAndDiffersFromFiledForms preciseReasonsStatedReferringToRelevantFormSectionsIfApplicable :
      Bool) : Bool :=
  !(differsFromParentsAgreement || contestedAndDiffersFromFiledForms) ||
    preciseReasonsStatedReferringToRelevantFormSectionsIfApplicable

/-- Qualifying benefits are from statutory social assistance, social solidarity or basic income programs. -/
def article449BenefitsMustBeDeclaredInAgreement (agreementOnSupportApplication
    currentlyReceivesQualifyingBenefits receivedQualifyingBenefitsDuringCoveredPeriod : Bool) :
    Bool :=
  agreementOnSupportApplication &&
    (currentlyReceivesQualifyingBenefits || receivedQualifyingBenefitsDuringCoveredPeriod)

end QuebecLaw.CivilProcedure
