namespace QuebecLaw.CivilProcedure

def article563_resJudicataScope (partyToDispute : Prop) (amountInvoked amountClaimed : Nat) : Prop :=
  partyToDispute ∧ amountInvoked = amountClaimed

def article563_applicationOrProofBasedOnJudgmentDismissed
    (sameParties sameCause differentCourt basedOnSmallClaimsJudgment : Prop) : Prop :=
  sameParties ∧ sameCause ∧ differentCourt ∧ basedOnSmallClaimsJudgment

def article564_smallClaimsJudgmentAppealable : Prop := False

def article564_judicialReviewException (smallClaimsJudgmentOrProceeding lackOrExcessOfJurisdiction :
    Prop) : Prop :=
  smallClaimsJudgmentOrProceeding ∧ lackOrExcessOfJurisdiction

def article565_courtMaySetDifferentExecutionTime : Prop := True

def article565_earlyExecutionGround (creditorAffidavitEstablishesGroundForPrejudgmentSeizure : Prop) :
    Prop :=
  creditorAffidavitEstablishesGroundForPrejudgmentSeizure

def article565_courtMayAuthorizeInstalments (termsOfInstalmentsSpecifiedByCourt : Prop) : Prop :=
  termsOfInstalmentsSpecifiedByCourt

def article565_debtorLosesBenefitOfTerm (missedInstalment notRemediedWithinTenDays : Prop) :
    Prop :=
  missedInstalment ∧ notRemediedWithinTenDays

/-- The value of property subject to enforcement, in cents. -/
def article565_executionTransferGround (propertyValue : Nat) : Prop :=
  1500000 < propertyValue

def article566_creditorMayPrepareNotice
    (soleExecutionMeasureSeizesIncomeInHandsOfThirdPerson : Prop) : Prop :=
  soleExecutionMeasureSeizesIncomeInHandsOfThirdPerson

def article566_noticeRequirements (signedAndFiledByClerk thenNotifiedToDebtorAndGarnishee
    directsDeclarationToCreditorAndClerk directsSeizablePortionRemittedToClerk : Prop) : Prop :=
  signedAndFiledByClerk ∧ thenNotifiedToDebtorAndGarnishee ∧
    directsDeclarationToCreditorAndClerk ∧ directsSeizablePortionRemittedToClerk

def article566_postNoticeRequirements
    (creditorNotifiesDeclarationToDebtor clerkAdministersReceiptsAndDistribution : Prop) : Prop :=
  creditorNotifiesDeclarationToDebtor ∧ clerkAdministersReceiptsAndDistribution

def article566_incidentalExecutionApplicationDuties
    (incidentalApplicationFiled clerkPromptlyInformsPartiesAndBailiffWhereApplicable
      clerkCallsPartiesToHearingOnSpecifiedDate : Prop) : Prop :=
  incidentalApplicationFiled →
    clerkPromptlyInformsPartiesAndBailiffWhereApplicable ∧ clerkCallsPartiesToHearingOnSpecifiedDate

def article566_clerkMayAssistCreditor : Prop := True

def article567_executionCostClaimable (coveredByApplicableTariff : Prop) : Prop :=
  coveredByApplicableTariff

def article568_revocationApplicationRequirements (affidavitStatesGrounds filedWithClerk
    judgmentNoMoreThanSixMonthsAgo : Prop) (daysSinceAwarenessOfJudgment : Nat) : Prop :=
  affidavitStatesGrounds ∧ filedWithClerk ∧ judgmentNoMoreThanSixMonthsAgo ∧
    daysSinceAwarenessOfJudgment ≤ 30

def article568_courtMayStayForcedExecution (groundsAppearSufficientOnRecord : Prop) : Prop :=
  groundsAppearSufficientOnRecord

def article568_clerkSummonsDuty (forcedExecutionStayed partiesSummonedForRevocationAndApplicableMerits :
    Prop) : Prop :=
  forcedExecutionStayed → partiesSummonedForRevocationAndApplicableMerits

def article569_filingFeeRequirementMet (tariffFeePaid provesQualifyingAssistanceRecipient : Prop) :
    Prop :=
  tariffFeePaid ∨ provesQualifyingAssistanceRecipient

def article569_refundRequired (pleadingRefused amountPaid refundIssued : Prop) : Prop :=
  (pleadingRefused ∧ amountPaid) → refundIssued

inductive SmallClaimsRegulationSubject where
  | courtAndExecutionTariffs | bailiffFeesPayableByDebtors
  | mediationAndArbitrationRulesIncludingConsent | certifierAndCertificationConditions
  | professionalFeesAndMaximumPaidSessions | professionalObligationsAndSanctions

def article570_regulatoryPower (_subject : SmallClaimsRegulationSubject) : Prop := True

def article570_mediationMayBeMandatory
    (districtAndCaseCovered qualifyingConfidentialVictimAssistanceCertificateFiled : Prop) : Prop :=
  districtAndCaseCovered ∧ ¬ qualifyingConfidentialVictimAssistanceCertificateFiled

def article570_certificateConfidentialityRequired (keptConfidential : Prop) : Prop := keptConfidential

def article570_districtDesignationRequirement (ministerialOrderPublishedInGazette : Prop) :
    Prop :=
  ministerialOrderPublishedInGazette

inductive EligibleClassMemberKind where
  | naturalPerson | privateInterestLegalPerson | partnership | associationOrUnincorporatedGroup

def article571_classMembershipKindEligible (_kind : EligibleClassMemberKind) : Prop := True

def article571_memberMayRepresentWithoutMandate (memberOfClass : Prop) : Prop := memberOfClass

inductive EntitySeekingClassRepresentation where
  | privateInterestLegalPerson | partnership | associationOrUnincorporatedGroup

def article571_entityMaySeekRepresentation (_entity : EntitySeekingClassRepresentation)
    (designatedDirectorPartnerOrMemberBelongsToClass interestRelatedToEntityPurposes : Prop) : Prop :=
  designatedDirectorPartnerOrMemberBelongsToClass ∧ interestRelatedToEntityPurposes

def article572_specialCaseManagementAssignment (authorizationApplicationFiled
    chiefJusticeDecidesOtherwise judgeAssigned : Prop) : Prop :=
  (authorizationApplicationFiled ∧ ¬ chiefJusticeDecidesOtherwise) → judgeAssigned

def article572_mayAssignDespiteRecusalGround
    (recusalGround chiefJusticeConsidersContextDoesNotUndermineImpartiality : Prop) : Prop :=
  recusalGround ∧ chiefJusticeConsidersContextDoesNotUndermineImpartiality

def article572_mayDetermineDistrict (consideredPartyAndClassMemberInterests : Prop) : Prop :=
  consideredPartyAndClassMemberInterests

inductive ClassActionRegistryDocument where
  | authorizationApplication | originatingApplication | pleadingDuringProceeding | noticeToMembers
  | otherSpecifiedByChiefJustice

def article573_centralRegistryRequirements (keptAtSuperiorCourtUnderChiefJusticesAuthority : Prop)
    (registeredWhenApplicable : ClassActionRegistryDocument → Prop) : Prop :=
  keptAtSuperiorCourtUnderChiefJusticesAuthority ∧ ∀ document, registeredWhenApplicable document

def article574_priorAuthorizationRequired
    (institutesClassAction courtPreviouslyAuthorized : Prop) : Prop :=
  institutesClassAction → courtPreviouslyAuthorized

def article574_authorizationApplicationRequirements
    (factsAndActionNatureStated classDescribed applicationServedOnIntendedDefendant : Prop)
    (presentationNoticeDays : Nat) : Prop :=
  factsAndActionNatureStated ∧ classDescribed ∧ applicationServedOnIntendedDefendant ∧
    30 ≤ presentationNoticeDays

def article574_contestationAndEvidenceRules (contested oppositionOral evidenceSubmitted
    relevantEvidencePermittedByCourt : Prop) : Prop :=
  (contested → oppositionOral) ∧ (evidenceSubmitted → relevantEvidencePermittedByCourt)

def article575_authorizationCriteria (claimsRaiseIdenticalSimilarOrRelatedIssues
    allegedFactsAppearToJustifyRelief classCompositionHindersMandatesOrJoinder
    memberCanRepresentClassAdequately : Prop) : Prop :=
  claimsRaiseIdenticalSimilarOrRelatedIssues ∧ allegedFactsAppearToJustifyRelief ∧
    classCompositionHindersMandatesOrJoinder ∧ memberCanRepresentClassAdequately

def article576_authorizationJudgmentContents (classDescribed representativeAppointed
    collectiveIssuesAndReliefIdentified subclassesDescribedIfAny districtDetermined
    memberNoticePublicationOrdered optOutDeadlineSet : Prop) : Prop :=
  classDescribed ∧ representativeAppointed ∧ collectiveIssuesAndReliefIdentified ∧
    subclassesDescribedIfAny ∧ districtDetermined ∧ memberNoticePublicationOrdered ∧ optOutDeadlineSet

def article576_mayOrderInformationAccess
    (orderToRepresentativeOrPartyForMemberInformation : Prop) : Prop :=
  orderToRepresentativeOrPartyForMemberInformation

def article576_optOutPeriodWithinBounds (atLeastThirtyDaysAfterNotice
    noMoreThanSixMonthsAfterNotice : Prop) : Prop :=
  atLeastThirtyDaysAfterNotice ∧ noMoreThanSixMonthsAfterNotice

def article576_optOutAllowed (withinStrictPeriod provedImpossibleInFactToActEarlier courtGrantedLeave :
    Prop) : Prop :=
  withinStrictPeriod ∨ (provedImpossibleInFactToActEarlier ∧ courtGrantedLeave)

def article577_foreignMultiJurisdictionalActionInsufficientSoleGround
    (soleReasonMembersPartOfOngoingOutsideQuebecClassAction : Prop) : Prop :=
  soleReasonMembersPartOfOngoingOutsideQuebecClassAction

def article577_protectionDutyOnDecliningOrStayingApplication
    (motionToDeclineJurisdictionOrStay consideredProtectionOfQuebecResidents : Prop) : Prop :=
  motionToDeclineJurisdictionOrStay → consideredProtectionOfQuebecResidents

def article577_mayDisallowDiscontinuance (multiJurisdictionalActionOutsideQuebec
    toProtectQuebecClassMembers : Prop) : Prop :=
  multiJurisdictionalActionOutsideQuebec ∧ toProtectQuebecClassMembers

def article577_mayAuthorizeReplacementPlaintiff (multiJurisdictionalActionOutsideQuebec
    toProtectQuebecClassMembers sameSubjectAndClass courtConvincedBetterServesClass : Prop) : Prop :=
  multiJurisdictionalActionOutsideQuebec ∧ toProtectQuebecClassMembers ∧
    sameSubjectAndClass ∧ courtConvincedBetterServesClass

inductive ClassAuthorizationAppeal where
  | authorizationGranted | authorizationDeniedApplicantAppeals | authorizationDeniedClassMemberAppeals

def article578_classAuthorizationAppealPermitted (appellateJudgeGrantedLeave : Prop) :
    ClassAuthorizationAppeal → Prop
  | .authorizationDeniedApplicantAppeals => True
  | .authorizationGranted | .authorizationDeniedClassMemberAppeals => appellateJudgeGrantedLeave

def article578_appealHeardAndDecidedByPreference : Prop := True

end QuebecLaw.CivilProcedure
