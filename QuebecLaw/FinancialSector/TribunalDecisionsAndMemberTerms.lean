namespace QuebecLaw.FinancialSector.TribunalDecisionsAndMemberTerms

def continuationAvailable (memberRemoved section115_11Method : Bool) : Bool :=
  memberRemoved && section115_11Method

def submissionsOpportunityRequired (underAdvisement materialRuleOrPrincipleNotDebated : Bool) :
    Bool :=
  underAdvisement && materialRuleOrPrincipleNotDebated

def reopeningDecisionSufficient (reasoned statesNewHearingConditions
    promptlySentToPresidentAndParties : Bool) : Bool :=
  reasoned && statesNewHearingConditions && promptlySentToPresidentAndParties

def finalDecisionSufficient (clearConcise written reasoned signed sentToInterestedParties
    requiredExParteServiceProven : Bool) : Bool :=
  clearConcise && written && reasoned && signed &&
    (sentToInterestedParties || requiredExParteServiceProven)

def bulletinPublicationSufficient (orderPrecludesPublication fullTextInBulletin
    fullTextPublishedBySocietyUnderRegulation bulletinMentionsAndReferences : Bool) : Bool :=
  orderPrecludesPublication || fullTextInBulletin ||
    (fullTextPublishedBySocietyUnderRegulation && bulletinMentionsAndReferences)

def decisionEnforceableByFiling (authenticCopy tribunalOrInterestedFiler filedWithSuperiorCourtClerk
    quebecResidenceOrDomicile existsInFilingDistrict montrealDistrict : Bool) : Bool :=
  authenticCopy && tribunalOrInterestedFiler && filedWithSuperiorCourtClerk &&
    (if quebecResidenceOrDomicile then existsInFilingDistrict else montrealDistrict)

inductive CorrectionGround where
  | clericalCalculationOrOtherMaterialError
  | obviousInadvertenceGrantingExcessOrOmittingIssue
  | other
  deriving DecidableEq

def correctionPermitted (ground : CorrectionGround) (originalMemberActing
    originalUnableOrNoLongerInOffice replacementDesignatedByPresident : Bool) : Bool :=
  ground != .other &&
    (originalMemberActing || (originalUnableOrNoLongerInOffice && replacementDesignatedByPresident))

inductive ReviewGround where
  | materialNewFact
  | sufficientReasonPartyUnableToBeHeard
  | potentiallyInvalidatingDefect
  | other

def reviewOrRevocationPermitted (application originalMember : Bool) (ground : ReviewGround) :
    Bool :=
  application && match ground with
  | .potentiallyInvalidatingDefect => !originalMember
  | .other => false
  | _ => true

def executionSuspendedOnReview (reviewApplication tribunalOrdersSuspension : Bool) : Bool :=
  reviewApplication && tribunalOrdersSuspension

def membershipEligible (legalQualifications : Bool) (relevantYears : Nat) : Bool :=
  legalQualifications && 10 <= relevantYears

def appointmentSelectionSufficient (declaredQualifiedThroughRegulatedRecruitment : Bool) : Bool :=
  declaredQualifiedThroughRegulatedRecruitment

def nameRegistrationRequired (declaredQualified : Bool) : Bool :=
  declaredQualified

def qualificationValidityMonths (regulatoryPeriodMonths : Option Nat) : Nat :=
  regulatoryPeriodMonths.getD 18

def committeeRemunerationPermitted (governmentTermsAllow : Bool) : Bool :=
  governmentTermsAllow

def committeeExpensesReimbursable (incurredInFunctions governmentTermsMet : Bool) : Bool :=
  incurredInFunctions && governmentTermsMet

def committeeImmunity (actPerformedInFunctions goodFaith : Bool) : Bool :=
  actPerformedInFunctions && goodFaith

def fixedTermAvailable (months : Nat) (shorterFixedTermInInstrument
    requestedForSeriousReasons specialCircumstancesRequiredAndStated : Bool) : Bool :=
  months == 60 ||
    (0 < months && months < 60 && shorterFixedTermInInstrument &&
      (requestedForSeriousReasons || specialCircumstancesRequiredAndStated))

def renewalRuleApplies (termExpired timelyContraryNoticeByAuthorizedAgent
    timelyMemberRequestAndNoticeToMinister : Bool) : Bool :=
  termExpired && !timelyContraryNoticeByAuthorizedAgent && !timelyMemberRequestAndNoticeToMinister

def adverseRecommendationProcessSufficient (governmentProcedureFollowed priorNoticeOfIntentionAndReasons
    opportunityForObservations : Bool) : Bool :=
  governmentProcedureFollowed && priorNoticeOfIntentionAndReasons && opportunityForObservations

def regulationEffective (daysAfterGazettePublication : Nat) (specifiedLaterDateReached :
    Option Bool) : Bool :=
  daysAfterGazettePublication >= 15 && specifiedLaterDateReached.getD true

def compensationTermsSufficient (governmentDetermined inAccordanceWithRegulations : Bool) : Bool :=
  governmentDetermined && inAccordanceWithRegulations

def remunerationReductionPermitted (administrativeOfficeEnded
    reductionOnlyCorrespondingAdditionalRemuneration : Bool) : Bool :=
  administrativeOfficeEnded && reductionOnlyCorrespondingAdditionalRemuneration

def managementPensionLawApplies (fullTimeMember : Bool) : Bool :=
  fullTimeMember

def oathSufficient (beforeEnteringOffice statutoryOathTaken memberIsPresident
    beforeTribunalPresident beforeCourtOfQuebecJudge : Bool) : Bool :=
  beforeEnteringOffice && statutoryOathTaken &&
    (if memberIsPresident then beforeCourtOfQuebecJudge else beforeTribunalPresident)

def ethicsCodeAdoptionSufficient (governmentEstablished presidentPreviouslyConsulted
    tribunalPublishesOnWebsite : Bool) : Bool :=
  governmentEstablished && presidentPreviouslyConsulted && tribunalPublishesOnWebsite

def ethicsCodeRequiredContent (conductAndDutiesSpecified identifiesDerogatoryConduct : Bool) : Bool :=
  conductAndDutiesSpecified && identifiesDerogatoryConduct

def conflictingInterestProhibited (directOrIndirectEnterpriseInterest capableOfConflict
    devolvedBySuccessionOrGift promptlyRenouncedOrDisposed : Bool) : Bool :=
  directOrIndirectEnterpriseInterest && capableOfConflict &&
    !(devolvedBySuccessionOrGift && promptlyRenouncedOrDisposed)

def incompatibleConductProhibited (activityOrSituationIncompatibleUnderEthicsCode : Bool) : Bool :=
  activityOrSituationIncompatibleUnderEthicsCode

def fullTimeOutsideActivityPermitted (teaching presidentWrittenConsent governmentMandate
    presidentConsulted : Bool) : Bool :=
  (teaching && presidentWrittenConsent) || (governmentMandate && presidentConsulted)

end QuebecLaw.FinancialSector.TribunalDecisionsAndMemberTerms
