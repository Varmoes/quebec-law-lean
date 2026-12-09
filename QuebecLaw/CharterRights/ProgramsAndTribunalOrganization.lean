namespace QuebecLaw.CharterRights

def section90_mayWithdrawProgramApproval (commissionAwareOfLateImplementationOrNonCompliance
    commissionApprovedProgram : Prop) : Prop :=
  commissionAwareOfLateImplementationOrNonCompliance ∧ commissionApprovedProgram

def section90_mayApplyUnderSection88 (commissionAwareOfLateImplementationOrNonCompliance
    commissionProposedImplementation : Prop) : Prop :=
  commissionAwareOfLateImplementationOrNonCompliance ∧ commissionProposedImplementation

inductive AffirmativeActionProgramChange where
  | modify | postpone | cancel

def section91_agreedChangeRequirements (programUnderSection88 newFactsWarrant
    commissionAndImplementerAgree agreementInWriting modificationConformsToCharter : Prop) :
    AffirmativeActionProgramChange → Prop
  | .modify => programUnderSection88 ∧ newFactsWarrant ∧ commissionAndImplementerAgree ∧
    agreementInWriting ∧ modificationConformsToCharter
  | .postpone | .cancel => programUnderSection88 ∧ newFactsWarrant ∧
    commissionAndImplementerAgree ∧ agreementInWriting

def section91_mayAskPriorTribunalToDecide (noAgreement appliedToTribunalPreviouslySeizedUnderSection88
    applicantIsCommissionOrImplementer : Prop) : Prop :=
  noAgreement ∧ appliedToTribunalPreviouslySeizedUnderSection88 ∧ applicantIsCommissionOrImplementer

def section92_governmentProgramDuty (departmentOrAgencyStaffUnderPublicServiceAct
    governmentRequiresImplementationWithinFixedPeriod : Prop) : Prop :=
  departmentOrAgencyStaffUnderPublicServiceAct → governmentRequiresImplementationWithinFixedPeriod

def section92_sections87To91ApplyToCoveredProgram : Prop := False

def section92_consultationRequirement
    (commissionImplementsProgram commissionConsultedBeforeImplementation : Prop) : Prop :=
  ¬ commissionImplementsProgram → commissionConsultedBeforeImplementation

def section93_informationProtected (voluntarilyFurnished heldByCommissionForCoveredProgram : Prop) :
    Prop :=
  voluntarilyFurnished ∧ heldByCommissionForCoveredProgram

def section93_generalUseRequirement
    (coveredInformation usedForPurposeFurnished supplierConsents : Prop) : Prop :=
  coveredInformation → usedForPurposeFurnished ∨ supplierConsents

def section93_tribunalOrAttorneyGeneralDisclosureRequirement
    (coveredInformation supplierConsents disputePartiesConsent : Prop) : Prop :=
  coveredInformation → supplierConsents ∧ disputePartiesConsent

def section93_sourceCompulsionPowerPreserved (otherwiseValidCompulsionOfSupplier : Prop) : Prop :=
  otherwiseValidCompulsionOfSupplier

def section93_responsibleMinisterDisclosureDuty (responsibleMinisterRequestsForProgramEvaluation
    commissionCommunicatesInformationOrDocumentContents : Prop) : Prop :=
  responsibleMinisterRequestsForProgramEvaluation → commissionCommunicatesInformationOrDocumentContents

def section94_settlementNegotiationDisclosureBarred
    (fromSection78Negotiations negotiatingPartiesConsent disputePartiesConsent : Prop)
    (_judicialProceeding : Prop) : Prop :=
  fromSection78Negotiations ∧ ¬ (negotiatingPartiesConsent ∧ disputePartiesConsent)

def section95_compelledTestimonyOrProductionBarred
    (commissionMemberMandataryOrStaff informationObtainedInDuties
      penalProcedureArticle61Exception purposeIsConfidentialityAssessment : Prop) : Prop :=
  commissionMemberMandataryOrStaff ∧ informationObtainedInDuties ∧
    ¬ penalProcedureArticle61Exception ∧ ¬ purposeIsConfidentialityAssessment

def section96_civilActionBarred (arisesFromPublishingCommissionReport
    arisesFromPublishingExcerptOrSummary publishedInGoodFaith : Prop) : Prop :=
  arisesFromPublishingCommissionReport ∨ (arisesFromPublishingExcerptOrSummary ∧ publishedInGoodFaith)

def section97_governmentMayRegulateProgramStandardsAndLimits : Prop := True

inductive ArbitratorAssessorSelectionRule where
  | minimumProportionOfAdvocates | panelPublicity | applicationMethod
  | ministerialSelectionCommitteeCompositionAndAppointments
  | selectionCriteriaInformationAndConsultations | panelEnteredInJusticeMinistryRegister

def section97_recruitmentRegulationDuty (recruitmentAndSelectionProcedurePrescribed : Prop)
    (requiredRuleProvided : ArbitratorAssessorSelectionRule → Prop) : Prop :=
  recruitmentAndSelectionProcedurePrescribed ∧ ∀ rule, requiredRuleProvided rule

def section97_selectionCommitteePayments (governmentProvidesRemunerationException paidRemuneration
    reimbursementOfEligibleExpensesUnderGovernmentTerms : Prop) : Prop :=
  (paidRemuneration → governmentProvidesRemunerationException) ∧
    reimbursementOfEligibleExpensesUnderGovernmentTerms

def section98_initialDraftRequirements
    (commissionConsulted publishedInGazette committeeTablingDelayIndicated
      noticeStatesAdoptionPossibleAfterFortyFiveDaysFromCommitteeReport : Prop) : Prop :=
  commissionConsulted ∧ publishedInGazette ∧ committeeTablingDelayIndicated ∧
    noticeStatesAdoptionPossibleAfterFortyFiveDaysFromCommitteeReport

def section98_amendedDraftRequirements (governmentAmendedDraft amendedDraftPublishedInGazette
    noticeStatesAdoptionUnamendedAfterFortyFiveDaysFromPublication : Prop) : Prop :=
  governmentAmendedDraft → amendedDraftPublishedInGazette ∧
    noticeStatesAdoptionUnamendedAfterFortyFiveDaysFromPublication

def section99_commissionMayDelegateComplementaryResponsibilities
    (complaintsCommitteeEstablishedUnderSection61 specifiedByRegulation : Prop) : Prop :=
  complaintsCommitteeEstablishedUnderSection61 ∧ specifiedByRegulation

def section99_regulationRequirements (prescribesMechanismRulesAndReportRequirements
    governmentApproves : Prop) : Prop :=
  prescribesMechanismRulesAndReportRequirements ∧ governmentApproves

def section99_governmentMayAmendOnApproval (grantingApproval : Prop) : Prop := grantingApproval

def section100_humanRightsTribunalEstablished : Prop := True

def section101_tribunalComposition (totalMembers : Nat) (includesPresidentAndAssessors
    appointedByGovernment : Prop) : Prop :=
  7 ≤ totalMembers ∧ includesPresidentAndAssessors ∧ appointedByGovernment

def section101_presidentAppointmentRequirements
    (courtOfQuebecJudge notableHumanRightsExperienceExpertiseSensitivityAndInterest
      chiefJudgeConsulted : Prop) : Prop :=
  courtOfQuebecJudge ∧ notableHumanRightsExperienceExpertiseSensitivityAndInterest ∧ chiefJudgeConsulted

def section101_assessorEligible (includedInSection62Panel : Prop) : Prop := includedInSection62Panel

def section101_ordinaryTermYears : Nat := 5

def section101_renewedTermPermitted (determinateTerm : Prop) (years : Nat) : Prop :=
  determinateTerm ∧ 0 < years ∧ years ≤ section101_ordinaryTermYears

def section101_assessorEmploymentStandardsDuty
    (governmentEstablishesRemunerationEmploymentOrAllowanceStandards : Prop) : Prop :=
  governmentEstablishesRemunerationEmploymentOrAllowanceStandards

inductive TribunalOathTaker where
  | president | otherMember

def section102_oathRequirements (beforeEnteringOffice scheduleTwoOathsTaken
    beforeCourtOfQuebecChiefJudge beforeTribunalPresident : Prop) : TribunalOathTaker → Prop
  | .president => beforeEnteringOffice ∧ scheduleTwoOathsTaken ∧ beforeCourtOfQuebecChiefJudge
  | .otherMember => beforeEnteringOffice ∧ scheduleTwoOathsTaken ∧ beforeTribunalPresident

def section103_governmentMayDesignateAdditionalJudge
    (presidentRequests chiefJudgeConsulted anotherCourtOfQuebecJudge
      notableHumanRightsExperienceExpertiseSensitivityAndInterest forApplicationOrDeterminatePeriod :
      Prop) : Prop :=
  presidentRequests ∧ chiefJudgeConsulted ∧ anotherCourtOfQuebecJudge ∧
    notableHumanRightsExperienceExpertiseSensitivityAndInterest ∧ forApplicationOrDeterminatePeriod

def section104_divisionHearingRequirements (presidingJudge twoAssessorsDesignatedByPresident
    presidingJudgeDecidesAlone : Prop) : Prop :=
  presidingJudge ∧ twoAssessorsDesignatedByPresident ∧ presidingJudgeDecidesAlone

inductive TribunalApplicationRoute where
  | ordinary | preliminaryOrIncidentalOrSection81Or82

def section104_heardInDivision (referredByRegulationOrPresident : Prop) :
    TribunalApplicationRoute → Prop
  | .ordinary => True
  | .preliminaryOrIncidentalOrSection81Or82 => referredByRegulationOrPresident

def section104_exceptionalSoloRoute (preliminaryIncidentalOrSection81Or82
    referredByRegulationOrPresident presidentOrReferredJudgeDecides : Prop) : Prop :=
  (preliminaryIncidentalOrSection81Or82 ∧ ¬ referredByRegulationOrPresident) →
    presidentOrReferredJudgeDecides

def section105_localCourtStaffDuty (localDistrictOfFilingOrSitting providesUsualCourtServices : Prop) :
    Prop :=
  localDistrictOfFilingOrSitting → providesUsualCourtServices

def section105_bailiffMayReturnService (madeService reportsUnderOfficialOath : Prop) : Prop :=
  madeService ∧ reportsUnderOfficialOath

def section106_presidentialDuties (exclusiveAttention fostersConsensus coordinatesAndDistributesWork
    prescribesAndEnsuresObservationOfEthicsCode : Prop) : Prop :=
  exclusiveAttention ∧ fostersConsensus ∧ coordinatesAndDistributesWork ∧
    prescribesAndEnsuresObservationOfEthicsCode

def section106_membersMustImplementDirectives (relevantOrderOrDirective compliesAndImplements : Prop) :
    Prop :=
  relevantOrderOrDirective → compliesAndImplements

def section106_ethicsCodeEffectiveDay (gazettePublicationDay : Nat) (laterIndicatedDay : Option Nat) :
    Nat :=
  max (gazettePublicationDay + 15) (laterIndicatedDay.getD (gazettePublicationDay + 15))

def section107_replacementPresident (designatedUnderSection103 presidentAbsentUnableOrVacant : Prop) :
    Prop :=
  designatedUnderSection103 ∧ presidentAbsentUnableOrVacant

def section108_judgeMustDecideHeardApplication (hearingCompleted decisionRendered : Prop)
    (_stillInOffice : Prop) : Prop :=
  hearingCompleted → decisionRendered

def section108_overdueApplicationRouting (noDecisionWithinNinetyDays
    presidentReferredToAnotherJudge partiesConsent heardAnew : Prop) : Prop :=
  noDecisionWithinNinetyDays → (presidentReferredToAnotherJudge ∧ partiesConsent) ∨ heardAnew

def section109_reviewOrInjunctionBarred
    (targetsTribunalPresidentOrMemberInOfficialCapacity questionOfJurisdiction : Prop) : Prop :=
  targetsTribunalPresidentOrMemberInOfficialCapacity ∧ ¬ questionOfJurisdiction

def section109_appealJudgeMaySummarilyAnnul (applicationMade impugnedMeasureContravenesBar : Prop) :
    Prop :=
  applicationMade ∧ impugnedMeasureContravenesBar

def section110_presidentMayAdoptRegulation (majorityOfOtherMembersAssist
    regulationConsideredNecessaryForTribunalFunctions : Prop) : Prop :=
  majorityOfOtherMembersAssist ∧ regulationConsideredNecessaryForTribunalFunctions

end QuebecLaw.CharterRights
