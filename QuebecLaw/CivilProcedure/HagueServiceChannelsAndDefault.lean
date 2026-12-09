namespace QuebecLaw.CivilProcedure

/-- Applies to direct service of judicial documents abroad by diplomatic or consular agents. -/
def hagueServiceArticle8DirectAgentServicePermitted (withoutCompulsion
    destinationDeclaredOpposition recipientIsNationalOfOriginState : Bool) : Bool :=
  withoutCompulsion && (!destinationDeclaredOpposition || recipientIsNationalOfOriginState)

inductive HagueServiceAuthorityTransmissionChannel where
  | consular
  | diplomatic (requiredByExceptionalCircumstances : Bool)
  deriving Repr, DecidableEq

/-- Transmission to a designated authority of another Contracting State, as
distinct from direct service upon a person under article 8. -/
def hagueServiceArticle9AuthorityTransmissionPermitted
    (designatedAuthorityOfAnotherContractingState : Bool) :
    HagueServiceAuthorityTransmissionChannel → Bool
  | .consular => designatedAuthorityOfAnotherContractingState
  | .diplomatic exceptional => designatedAuthorityOfAnotherContractingState && exceptional

inductive HagueServiceDirectChannel where
  | postDirectlyToPersonAbroad
  | competentOriginOfficialViaCompetentDestinationOfficial
  | interestedPersonViaCompetentDestinationOfficial
  deriving Repr, DecidableEq

/-- Treaty non-obstruction is assessed for the specific channel. Independent
requirements of domestic law are outside this predicate. -/
def hagueServiceArticle10ConventionDoesNotInterfere (_channel : HagueServiceDirectChannel)
    (destinationStateObjectsToChannel : Bool) : Bool :=
  !destinationStateObjectsToChannel

def hagueServiceArticle11ConventionDoesNotPreventAgreedAdditionalChannel
    (contractingStatesAgreedToAdditionalJudicialDocumentChannel : Bool) : Bool :=
  contractingStatesAgreedToAdditionalJudicialDocumentChannel

inductive HagueServiceExpenseKind where
  | ordinaryServicesRenderedByRequestedState
  | competentOfficerOrPersonEmployedUnderDestinationLaw
  | particularMethodOfService
  deriving Repr, DecidableEq

inductive HagueServiceExpenseTreatment where
  | requestedStateTaxOrCostNotChargeable
  | applicantPaysOrReimburses
  deriving Repr, DecidableEq

def hagueServiceArticle12ExpenseTreatment : HagueServiceExpenseKind → HagueServiceExpenseTreatment
  | .ordinaryServicesRenderedByRequestedState => .requestedStateTaxOrCostNotChargeable
  | .competentOfficerOrPersonEmployedUnderDestinationLaw | .particularMethodOfService =>
      .applicantPaysOrReimburses

inductive HagueCompliantServiceRefusalGround where
  | requestedStateDeemsComplianceInfringesSovereigntyOrSecurity
  | domesticLawClaimsExclusiveJurisdictionOnly
  | domesticLawWouldNotPermitUnderlyingActionOnly
  | other
  deriving Repr, DecidableEq

/-- Assumes that the service request complies with the Convention. -/
def hagueServiceArticle13MayRefuseCompliantRequest : HagueCompliantServiceRefusalGround → Bool
  | .requestedStateDeemsComplianceInfringesSovereigntyOrSecurity => true
  | _ => false

def hagueServiceArticle13RefusalNoticeRequirementsMet (centralAuthorityPromptlyInformedApplicant
    reasonsStated : Bool) : Bool :=
  centralAuthorityPromptlyInformedApplicant && reasonsStated

def hagueServiceArticle14UseDiplomaticChannels
    (difficultyWithTransmissionOfJudicialDocumentsForService : Bool) : Bool :=
  difficultyWithTransmissionOfJudicialDocumentsForService

structure HagueServiceDefaultJudgmentFacts where
  originatingOrEquivalentDocumentHadToBeTransmittedAbroadUnderConvention : Bool
  defendantDidNotAppear : Bool
  domesticServiceInRequestedStateEstablished : Bool
  actualDeliveryToDefendantOrResidenceByOtherConventionMethodEstablished : Bool
  sufficientTimeToDefend : Bool
  judgmentForumMadeArticle15Declaration : Bool
  transmittedByConventionMethod : Bool
  sufficientPeriodInJudgesAssessment : Bool
  elapsedMonthsSinceTransmission : Nat
  noCertificateReceivedDespiteEveryReasonableEffortThroughCompetentRequestedStateAuthorities : Bool
  deriving Repr

inductive HagueServiceDefaultJudgmentEffect where
  | outsideArticle15DefaultRule
  | conventionDoesNotBarJudgmentOnServiceProof
  | conventionDoesNotBarJudgmentUnderDeclaration
  | judgmentMustAwaitQualifyingServiceOrException
  deriving Repr, DecidableEq

def HagueServiceDefaultJudgmentFacts.hagueServiceArticle15DefaultEffect
    (facts : HagueServiceDefaultJudgmentFacts) : HagueServiceDefaultJudgmentEffect :=
  if !facts.originatingOrEquivalentDocumentHadToBeTransmittedAbroadUnderConvention ||
      !facts.defendantDidNotAppear then
    .outsideArticle15DefaultRule
  else if facts.sufficientTimeToDefend &&
      (facts.domesticServiceInRequestedStateEstablished ||
        facts.actualDeliveryToDefendantOrResidenceByOtherConventionMethodEstablished) then
    .conventionDoesNotBarJudgmentOnServiceProof
  else if facts.judgmentForumMadeArticle15Declaration && facts.transmittedByConventionMethod &&
      facts.sufficientPeriodInJudgesAssessment && 6 ≤ facts.elapsedMonthsSinceTransmission &&
      facts.noCertificateReceivedDespiteEveryReasonableEffortThroughCompetentRequestedStateAuthorities then
    .conventionDoesNotBarJudgmentUnderDeclaration
  else .judgmentMustAwaitQualifyingServiceOrException

def hagueServiceArticle15UrgentProvisionalOrProtectiveMeasuresAvailable (urgent : Bool) : Bool :=
  urgent

/-- The Convention permits a declared cutoff at no less than one year from judgment. -/
def hagueServiceArticle16DeclaredCutoffMonthsPermitted (monthsFromDateOfJudgment : Nat) : Bool :=
  decide (12 ≤ monthsFromDateOfJudgment)

inductive HagueServiceAppealReliefText where
  | english
  | french
  deriving Repr, DecidableEq

structure HagueServiceAppealReliefFacts where
  originatingOrEquivalentDocumentHadToBeTransmittedAbroadUnderConvention : Bool
  judgmentAgainstDefendantWhoDidNotAppear : Bool
  appealTimeExpired : Bool
  noFaultOfDefendant : Bool
  noTimelyKnowledgeOfDocumentToDefend : Bool
  noTimelyKnowledgeOfJudgmentToAppeal : Bool
  primaFacieDefenceDisclosed : Bool
  groundsOfDefenceNotWhollyWithoutFoundation : Bool
  filedWithinReasonableTimeAfterJudgmentKnowledge : Bool
  beyondApplicableDeclaredCutoff : Bool
  judgmentConcernsStatus : Bool
  judgmentConcernsCapacity : Bool
  deriving Repr

/-- Exposes the difference in wording between the authentic versions. This
does not resolve which reading governs or displace the judge's discretion. -/
def HagueServiceAppealReliefFacts.hagueServiceArticle16ReliefAvailableUnderText
    (facts : HagueServiceAppealReliefFacts) (version : HagueServiceAppealReliefText) : Bool :=
  facts.originatingOrEquivalentDocumentHadToBeTransmittedAbroadUnderConvention &&
    facts.judgmentAgainstDefendantWhoDidNotAppear && facts.appealTimeExpired &&
    facts.noFaultOfDefendant &&
    facts.filedWithinReasonableTimeAfterJudgmentKnowledge && !facts.beyondApplicableDeclaredCutoff &&
    !facts.judgmentConcernsStatus &&
    match version with
    | .english =>
        facts.primaFacieDefenceDisclosed && !facts.judgmentConcernsCapacity &&
          (facts.noTimelyKnowledgeOfDocumentToDefend || facts.noTimelyKnowledgeOfJudgmentToAppeal)
    | .french => facts.groundsOfDefenceNotWhollyWithoutFoundation &&
        facts.noTimelyKnowledgeOfDocumentToDefend && facts.noTimelyKnowledgeOfJudgmentToAppeal

end QuebecLaw.CivilProcedure
