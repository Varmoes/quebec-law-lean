namespace QuebecLaw.Securities.SanctionsRecoveryAndAuthority

inductive DesignationStatus272_2 where
  | nonRedeemableInvestmentFund
  | mutualFund
  | insider
  | reportingIssuer

def statusDecisionAvailable272_2 (_ : DesignationStatus272_2) (ownInitiativeOrInterestedApplication
    authorityConsidersInPublicInterest : Bool) : Bool :=
  ownInitiativeOrInterestedApplication && authorityConsidersInPublicInterest

def reprimandAvailable273 (registrantOrSelfRegulatoryOrganization priorOpportunityToBeHeard :
    Bool) : Bool :=
  registrantOrSelfRegulatoryOrganization && priorOpportunityToBeHeard

def tribunalPenaltyAvailable273_1 (factsEstablished contravenesOrAidsByActOrOmission
    provisionOfActOrRegulation : Bool) : Bool :=
  factsEstablished && contravenesOrAidsByActOrOmission && provisionOfActOrRegulation

def eachContraventionPenaltyWithinCap273_1 (amountCents : Nat) : Bool :=
  amountCents <= 200000000

def continuingContraventionCount273_1 (daysContinued : Nat) : Nat :=
  max 1 daysContinued

def inspectionCostOrderAvailable273_2 (personUnder273_1 proofObtainedFromInspectionOrInvestigation
    regulatoryRateApplied : Bool) : Bool :=
  personUnder273_1 && proofObtainedFromInspectionOrInvestigation && regulatoryRateApplied

def officeProhibitionAvailable273_3 (coveredOffice groundUnderCivilCode329
    penaltyUnderListedAct : Bool) (durationYears : Nat) : Bool :=
  coveredOffice && (groundUnderCivilCode329 || penaltyUnderListedAct) && durationYears <= 5

def liftingMayBeConsidered273_3 (affectedPersonRequested : Bool) : Bool :=
  affectedPersonRequested

def policyStatementWithinScope274 (relatesToActAdministration
    setsOutIntendedDiscretionaryExercise : Bool) : Bool :=
  relatesToActAdministration && setsOutIntendedDiscretionaryExercise

def authorityPenaltyAvailable274_1 (contraventionUnderTitleIIOrIIIOrTheirRegulations
    excludedTimelyMaterialChangeDisclosure regulatoryCasesConditionsAndAmountMet : Bool) : Bool :=
  contraventionUnderTitleIIOrIIIOrTheirRegulations && !excludedTimelyMaterialChangeDisclosure &&
    regulatoryCasesConditionsAndAmountMet

def solidaryLiability275 (responsiblePartyDefaulted directorOrOfficer
    establishedDueCareAndDiligenceToPreventFailure : Bool) : Bool :=
  responsiblePartyDefaulted && directorOrOfficer &&
    !establishedDueCareAndDiligenceToPreventFailure

def legalHypothecSecures275_1 (liableDebtor penaltyOwing propertyOfDebtorMovableOrImmovable :
    Bool) : Bool :=
  liableDebtor && penaltyOwing && propertyOfDebtorMovableOrImmovable

def paymentAgreementAvailable275_2 (debtor penaltyOwing agreementWithAuthority : Bool) : Bool :=
  debtor && penaltyOwing && agreementWithAuthority

def acknowledgmentExcluded275_2 (paymentAgreementOrPayment forOtherPenaltyUnderAct : Bool) :
    Bool :=
  paymentAgreementOrPayment && forOtherPenaltyUnderAct

inductive RecoveryStage275_3 where
  | initialReview (periodExpired : Bool)
  | contestingReview (periodExpired : Bool)
  | tribunalConfirmation (finalDecisionConfirmsAllOrPart thirtyDayPeriodExpired : Bool)
  | noOrdinaryStageComplete

def recoveryCertificateAvailable275_3 (penaltyNotFullyPaid paymentAgreementBreached
    authorityBelievesAttemptToEvade : Bool) (stage : RecoveryStage275_3) : Bool :=
  (penaltyNotFullyPaid || paymentAgreementBreached) &&
    (authorityBelievesAttemptToEvade || match stage with
    | .initialReview expired | .contestingReview expired => expired
    | .tribunalConfirmation confirms expired => confirms && expired
    | .noOrdinaryStageComplete => false)

def certificateContentsSufficient275_3 (name address amount : Bool) : Bool :=
  name && address && amount

def refundMayBeWithheld275_4 (certificateIssued refundOwedByRevenueMinister compliesWithSection31 :
    Bool) : Bool :=
  certificateIssued && refundOwedByRevenueMinister && compliesWithSection31

def prescriptionInterrupted275_4 (qualifyingWithholdingOccurred : Bool) : Bool :=
  qualifyingWithholdingOccurred

def decisionEnforceable275_5 (certificateFiledAtCompetentCourt finalDecisionCopyStatesDebt :
    Bool) : Bool :=
  certificateFiledAtCompetentCourt && finalDecisionCopyStatesDebt

def recoveryChargeRequired275_6 (debtor regulatoryCaseAndConditionsMet : Bool) : Bool :=
  debtor && regulatoryCaseAndConditionsMet

inductive AuthorityMission276 where
  | marketEfficiency
  | investorProtection
  | disclosureRegulation
  | marketProfessionalAndOperatorFramework
  deriving DecidableEq

def listedMission276 : List AuthorityMission276 :=
  [.marketEfficiency, .investorProtection, .disclosureRegulation,
    .marketProfessionalAndOperatorFramework]

def externalServicesAvailable276_2 (bodyOutsideQuebec engagedInSecuritiesMarketRegulation
    consultationOrImplementationRelatedToRegulation : Bool) : Bool :=
  bodyOutsideQuebec && engagedInSecuritiesMarketRegulation &&
    consultationOrImplementationRelatedToRegulation

def ministerialAdviceRequired276_3 (ministerSubmittedSecuritiesMatter : Bool) : Bool :=
  ministerSubmittedSecuritiesMatter

def officialActImmunity283 (authorityOrCoveredPerson inExerciseOfFunctions
    officialActInGoodFaith : Bool) : Bool :=
  authorityOrCoveredPerson && inExerciseOfFunctions && officialActInGoodFaith

inductive ReservedDelegation283_1 where
  | reviewDecision
  | orderInvestigationUnder239
  | instituteProceedingInAuthorityName
  | titleVIDecision

def reservedDelegationCondition283_1 (_ : ReservedDelegation283_1)
    (superintendentOrOfficerReportingToChiefExecutive chapterIIDelegationAvailable : Bool) :
    Bool :=
  superintendentOrOfficerReportingToChiefExecutive || chapterIIDelegationAvailable

def statutoryProceedingBar284 (authorityStaffOrAgentActingOfficially
    civilProcedureJudicialReviewOrInjunction : Bool) : Bool :=
  authorityStaffOrAgentActingOfficially && civilProcedureJudicialReviewOrInjunction

def summaryAnnulmentAvailableFor284Breach286 (application
    decisionRenderedContraryTo284 : Bool) : Bool :=
  application && decisionRenderedContraryTo284

def expertAppointmentAvailable292 (authorityDeemsAssistanceExpedientForMission : Bool) : Bool :=
  authorityDeemsAssistanceExpedientForMission

def documentDeliverySufficient293 (sentOrDepositedAtDesignatedAuthorityOffice : Bool) : Bool :=
  sentOrDepositedAtDesignatedAuthorityOffice

def officeAddressPublicationSufficient293 (publishedInGazette publishedInAuthorityBulletin :
    Bool) : Bool :=
  publishedInGazette && publishedInAuthorityBulletin

def serviceSufficient294 (documentIntendedForAuthority servedOnSecretary : Bool) : Bool :=
  documentIntendedForAuthority && servedOnSecretary

end QuebecLaw.Securities.SanctionsRecoveryAndAuthority
