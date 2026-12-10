namespace QuebecLaw.MunicipalContracts.Provisions001To045

inductive AwardMethod where
  | lowestPrice | qualifiedQuotation | overallCriteria | deferredPrice
  | adaptedPartnership | designCompetition | writtenInvitation | mutualAgreement

/-- Section 12. All amounts are in cents. -/
def contractExpenditureCents (base renewals options : Nat) : Nat :=
  base + renewals + options

/-- Section 27. The last two statutory award methods are outside the definition of open procedure. -/
def usesOpenProcedure : AwardMethod → Bool
  | .writtenInvitation | .mutualAgreement => false
  | _ => true

def awardMethodPermittedByClass : AwardMethod → Prop → Prop → Prop
  | .adaptedPartnership, partnership, _ => partnership
  | .designCompetition, _, engineeringArchitectureOrDesign => engineeringArchitectureOrDesign
  | _, _, _ => True

def professionalServicesMethod : AwardMethod → Prop
  | .qualifiedQuotation | .overallCriteria | .deferredPrice | .designCompetition => True
  | _ => False


/-- Section 1. Sets statutory objectives for award, contract management and related subcontract rules. -/
def procurementObjectives
    (competition integrity transparency soundPublicFinance fairTreatment : Prop) : Prop :=
  competition ∧ integrity ∧ transparency ∧ soundPublicFinance ∧ fairTreatment

/-- Section 2. Applicable intergovernmental procurement agreement retained. -/
def applicableAgreementCompliant
    (agreementApplies compliesWithAgreement : Prop) : Prop :=
  agreementApplies → compliesWithAgreement

/-- Section 3. Municipal body classes, with exclusion of specified village types. -/
def expressMunicipalBody
    (municipality excludedNorthernCreeOrNaskapiVillage otherListedBody : Prop) : Prop :=
  (municipality ∧ ¬ excludedNorthernCreeOrNaskapiVillage) ∨ otherListedBody

/-- Section 4. Deemed bodies, nonprofit threshold and special mixed-enterprise limitation. -/
def deemedMunicipalBody
    (statutoryAgent municipalBoardMajority municipalBudgetApproval qualifyingNonprofit ministerDesignated mixedEnterprise authorizedUnderMixedEnterpriseAct : Prop) : Prop :=
  (mixedEnterprise ∧ authorizedUnderMixedEnterpriseAct) ∨ (¬ mixedEnterprise ∧ (statutoryAgent ∨ municipalBoardMajority ∨ municipalBudgetApproval ∨ qualifyingNonprofit ∨ ministerDesignated))

/-- Section 5. Enterprise classification and approved electronic tendering system as statutory reference. -/
def enterpriseUnderAct
    (privateInterestLegalPerson coveredPartnership naturalPersonOperatesSoleProprietorship : Prop) : Prop :=
  privateInterestLegalPerson ∨ coveredPartnership ∨ naturalPersonOperatesSoleProprietorship

/-- Section 6. Website hierarchy for municipality or other body without a website. -/
def websitePublicationCompliant
    (hasOwnWebsite postedOnOwnWebsite municipality rcmHasWebsite postedOnRcmWebsite postedOnOtherWebsite addressNoticedAnnually : Prop) : Prop :=
  (hasOwnWebsite ∧ postedOnOwnWebsite) ∨ (¬ hasOwnWebsite ∧ ((municipality ∧ rcmHasWebsite ∧ postedOnRcmWebsite) ∨ ((¬ municipality ∨ ¬ rcmHasWebsite) ∧ postedOnOtherWebsite ∧ addressNoticedAnnually)))

/-- Section 7. Mandatory management by-law governs award and performance of all contracts. -/
def contractManagementBylawCompliant
    (adoptedBylaw standardsForAwardOfAllContracts standardsForPerformanceOfAllContracts : Prop) : Prop :=
  adoptedBylaw ∧ standardsForAwardOfAllContracts ∧ standardsForPerformanceOfAllContracts

/-- Section 8. Six integrity categories and three procurement-promotion measures. -/
def integrityMeasuresCompliant
    (antiBidRigging lobbyingCompliance corruptionPrevention conflictsPrevention impartialityProtection amendmentDecisionRules responsibleProcurement canadianProcurementPromotion prospectivePartyRotation : Prop) : Prop :=
  antiBidRigging ∧ lobbyingCompliance ∧ corruptionPrevention ∧ conflictsPrevention ∧ impartialityProtection ∧ amendmentDecisionRules ∧ responsibleProcurement ∧ canadianProcurementPromotion ∧ prospectivePartyRotation

/-- Section 9. Chapter V awarding rules may depart from this chapter. -/
def contractManagementAwardRuleCanDepart
    (contractCoveredByTitleThreeChapterFive inContractManagementBylaw : Prop) : Prop :=
  contractCoveredByTitleThreeChapterFive ∧ inContractManagementBylaw

/-- Section 10. Mandatory online publication of contract management by-law. -/
def contractBylawPublicationCompliant
    (publishedUnderApplicableWebsiteRule : Prop) : Prop :=
  publishedUnderApplicableWebsiteRule

/-- Section 11. Four contract classes plus deemed leasing, insurance and mixed partnership routes. -/
def titleThreeContractCovered
    (supply construction services partnership : Prop) : Prop :=
  supply ∨ construction ∨ services ∨ partnership

/-- Section 12. Expenditure includes renewals and options. -/
def expenditureIncludesOptionsAndRenewals
    (base renewals options declaredTotal : Nat) : Prop :=
  declaredTotal = contractExpenditureCents base renewals options

/-- Section 13. Incorporation of specified C-65.1 integrity rules. -/
def contractingIntegrityProvisionsApply
    (municipalBodyContract directlyOrIndirectlyRelatedSubcontract : Prop) : Prop :=
  municipalBodyContract ∨ directlyOrIndirectlyRelatedSubcontract

/-- Section 14. Eligibility for contract-awarding mandate. -/
def awardingMandateAllowed
    (municipalBody awardingMandate coveredPublicOrMunicipalBodyOrNamedAssociation : Prop) : Prop :=
  municipalBody ∧ awardingMandate ∧ coveredPublicOrMunicipalBodyOrNamedAssociation

/-- Section 15. Title III exclusion for qualified centralized arrangements. -/
def centralAcquisitionExclusionApplies
    (coveredDelegationAgreement acquisitionsMadeOrNegotiatedByQualifiedCentreOrMinister inAccordanceWithC651 : Prop) : Prop :=
  coveredDelegationAgreement ∧ acquisitionsMadeOrNegotiatedByQualifiedCentreOrMinister ∧ inAccordanceWithC651

/-- Section 16. Agreement delegation to nonprofits chiefly managing covered joint procurement. -/
def jointProcurementNonprofitMandateAllowed
    (delegatedByAgreement section14Mandate nonprofit principalActivityQualifyingJointProcurement : Prop) : Prop :=
  delegatedByAgreement ∧ section14Mandate ∧ nonprofit ∧ principalActivityQualifyingJointProcurement

/-- Section 17. Joint award, designated procurer, governing by-law and aggregate spend. -/
def jointAwardMandateCompliant
    (eligibleJointParties onePartyEntrustedByOthers validManagementBylawSelected : Prop) : Prop :=
  eligibleJointParties ∧ onePartyEntrustedByOthers ∧ validManagementBylawSelected

/-- Section 18. Serious pre-procedure needs assessment and documentation at $25,000 except emergency award. -/
def procurementEvaluationCompliant
    (seriousEvaluationBeforeInitiating emergencyAwardUnder33One documentedEvaluation : Prop) (expenditureCents : Nat) : Prop :=
  seriousEvaluationBeforeInitiating ∧ ((2500000 ≤ expenditureCents ∧ ¬ emergencyAwardUnder33One) → documentedEvaluation)

/-- Section 19. Two exceptions to prohibition on dividing similar contracts. -/
def divisionOfContractPermitted
    (divisionToAwardSimilarContracts justifiedBySoundAdministration professionalServicesNeededForAdjudicativeProceeding : Prop) : Prop :=
  divisionToAwardSimilarContracts → justifiedBySoundAdministration ∨ professionalServicesNeededForAdjudicativeProceeding

/-- Section 20. Municipal estimate before earliest applicable milestone at open threshold. -/
def estimateTimingCompliant
    (estimateMadeBeforeEarliestPublicationTransmissionOrAward : Prop) (expenditureCents openThresholdCents : Nat) : Prop :=
  openThresholdCents ≤ expenditureCents → estimateMadeBeforeEarliestPublicationTransmissionOrAward

/-- Section 21. Electronic expression-of-interest call and contents. -/
def expressionOfInterestCallCompliant
    (publishedOnElectronicTenderingSystem statesInformationSought connectedToPublicProcurementContract : Prop) : Prop :=
  publishedOnElectronicTenderingSystem ∧ statesInformationSought ∧ connectedToPublicProcurementContract

/-- Section 22. Certification or qualification notice and required contents. -/
def qualificationNoticeCompliant
    (publishedOnSystem namesMunicipalBody statesCriteriaAndConditions statesValidityAndRenewalOrCancellationMethod intergovernmentalAgreementApplies indicatesAgreement : Prop) : Prop :=
  publishedOnSystem ∧ namesMunicipalBody ∧ statesCriteriaAndConditions ∧ statesValidityAndRenewalOrCancellationMethod ∧ (intergovernmentalAgreementApplies → indicatesAgreement)

/-- Section 23. Continuous original posting and annual electronic invitation. -/
def qualificationListPublicityCompliant
    (documentRemainsPublishedThroughoutValidity annualApplicationInvitationPublished : Prop) : Prop :=
  documentRemainsPublishedThroughoutValidity ∧ annualApplicationInvitationPublished

/-- Section 24. Application at any time and evaluation in a reasonable time. -/
def qualificationApplicationEvaluationCompliant
    (enterpriseApplied evaluatedWithinReasonableTime : Prop) : Prop :=
  enterpriseApplied → evaluatedWithinReasonableTime

/-- Section 25. Committee evaluation with adapted statutory safeguards. -/
def qualificationEvaluationCommitteeCompliant
    (qualificationProcess entrustedToSelectionCommittee sections55And56AdaptedCompliant : Prop) : Prop :=
  qualificationProcess → entrustedToSelectionCommittee ∧ sections55And56AdaptedCompliant

/-- Section 26. Cap for single negotiated overall evaluation contract, never fewer than three. -/
def qualificationCapAllowed
    (singleContract overallEvaluationInvolvingDiscussionsAndNegotiations : Prop) (cap : Nat) : Prop :=
  singleContract ∧ overallEvaluationInvolvingDiscussionsAndNegotiations ∧ 3 ≤ cap

/-- Section 27. Eight award methods, including six open procedures and two class-specific methods. -/
def selectedAwardMethodStatutoryGate
    (method : AwardMethod) (partnership engineeringArchitectureOrDesign : Prop) : Prop :=
  awardMethodPermittedByClass method partnership engineeringArchitectureOrDesign

/-- Section 28. Fixed or unit price unless negotiated evaluation or adapted project system. -/
def contractPriceFormCompliant
    (fixedOrUnit negotiatedOverallEvaluation adaptedProjectSystem : Prop) : Prop :=
  fixedOrUnit ∨ negotiatedOverallEvaluation ∨ adaptedProjectSystem

/-- Section 29. Statutory default open procedure threshold set by regulation. -/
def openProcedureRequiredByDefault
    (expenditureCents openThresholdCents : Nat) : Prop :=
  openThresholdCents ≤ expenditureCents

/-- Section 30. Default written invitation band from $25,000 to open threshold. -/
def writtenInvitationRequiredByDefault
    (expenditureCents openThresholdCents : Nat) : Prop :=
  2500000 ≤ expenditureCents ∧ expenditureCents < openThresholdCents

/-- Section 31. Qualified quote, overall criteria, deferred price or eligible competition. -/
def professionalServicesMethodAllowed
    (method : AwardMethod) : Prop :=
  professionalServicesMethod method

/-- Section 32. Negotiated overall or project-adapted process for partnership within sections 29 or 30. -/
def partnershipMethodAllowed
    (negotiatedOverallEvaluation adaptedProjectSystem : Prop) : Prop :=
  negotiatedOverallEvaluation ∨ adaptedProjectSystem

/-- Section 33. Five exceptional award classes, with authority and first-sitting report conditions. -/
def exceptionalAwardRouteAvailable
    (emergency soleEnterprise qualifyingConfidentiality publicInterestDemonstrable governmentRegulationCase : Prop) : Prop :=
  emergency ∨ soleEnterprise ∨ qualifyingConfidentiality ∨ publicInterestDemonstrable ∨ governmentRegulationCase

/-- Section 34. Public-interest mutual agreement notice, 15-day publication and five-day expression deadline. -/
def intentionNoticeCompliant
    (publishedOnTenderSystem containsAllMandatoryInformation : Prop) (leadDays expressionDeadlineLeadDays : Nat) : Prop :=
  publishedOnTenderSystem ∧ containsAllMandatoryInformation ∧ 15 ≤ leadDays ∧ expressionDeadlineLeadDays = 5

/-- Section 35. Electronic decision to interested enterprise, complaint notice and seven-day interval to projected award. -/
def expressionResponseCompliant
    (qualifiedExpression electronicDecision sentComplaintRightsNotice : Prop) (leadDays : Nat) : Prop :=
  qualifiedExpression → electronicDecision ∧ sentComplaintRightsNotice ∧ 7 ≤ leadDays

/-- Section 36. All or part of Title III subject to regulated public procurement exemption. -/
def publicProcurementRegulationExemption
    (awardedInAccordanceWithC651 caseAndConditionsPrescribedByGovernment : Prop) : Prop :=
  awardedInAccordanceWithC651 ∧ caseAndConditionsPrescribedByGovernment

/-- Section 37. Ministerial authorization and conditions for alternate procedures. -/
def ministerExceptionalAwardAuthorized
    (ministerAllowedWrittenInvitationOrMutualAgreement otherwiseOpenOrWrittenInvitation compliesWithMinisterConditions : Prop) : Prop :=
  ministerAllowedWrittenInvitationOrMutualAgreement ∧ otherwiseOpenOrWrittenInvitation ∧ compliesWithMinisterConditions

/-- Section 38. Open-procedure electronic notice and publication of tender documents. -/
def openProcedureNoticeCompliant
    (advanceTenderSystemNotice tenderDocumentsPublishedOnSystem noticeIncludesRequiredInformation : Prop) : Prop :=
  advanceTenderSystemNotice ∧ tenderDocumentsPublishedOnSystem ∧ noticeIncludesRequiredInformation

/-- Section 39. Ten-percent preferential margin cap and single-supplier certification or qualification bar. -/
def preferentialMarginWithinCap
    (marginBasisPoints : Nat) : Prop :=
  marginBasisPoints ≤ 1000

/-- Section 40. Link to contract object, including qualifying lifecycle characteristics. -/
def tenderCriterionRelatedToObject
    (relatedToContractObject relatedToCoveredLifecycleOfGoodsServicesOrWork : Prop) : Prop :=
  relatedToContractObject ∨ relatedToCoveredLifecycleOfGoodsServicesOrWork

/-- Section 41. Performance/function first, applicable standards and design equivalence fallback. -/
def technicalSpecificationCompliant
    (performanceAndFunctionCanBeUsed usesPerformanceAndFunction appliesStandardsAsRequired equivalentDesignAccepted : Prop) : Prop :=
  (performanceAndFunctionCanBeUsed ∧ usesPerformanceAndFunction ∧ appliesStandardsAsRequired) ∨ (¬ performanceAndFunctionCanBeUsed ∧ equivalentDesignAccepted)

/-- Section 42. Weighting and price criterion, with projected savings substitution for eligible projects. -/
def overallEvaluationDocsCompliant
    (describeWeighting priceCriterion energyEfficiencyProject projectedSavingsCriterion : Prop) : Prop :=
  describeWeighting ∧ (priceCriterion ∨ (energyEfficiencyProject ∧ projectedSavingsCriterion))

/-- Section 43. Separate price, scoring methodology and 30 points per criterion cap. -/
def deferredPriceDocumentsCompliant
    (weightsAndMethodsProvided separatelyPresentedPrice : Prop) (largestCriterionPoints : Nat) : Prop :=
  weightsAndMethodsProvided ∧ separatelyPresentedPrice ∧ largestCriterionPoints ≤ 30

/-- Section 44. Minimum provisions for adapted partnership procurement. -/
def adaptedPartnershipDocsCompliant
    (statesProcedureStagesAndCollaboration legalComplianceAndAccountability conflictsRules sharingChosen statesSharingWillBeAgreedAndSpecified compensationAuthorized identifiesMinisterAuthorization : Prop) : Prop :=
  statesProcedureStagesAndCollaboration ∧ legalComplianceAndAccountability ∧ conflictsRules ∧ (sharingChosen → statesSharingWillBeAgreedAndSpecified) ∧ (compensationAuthorized → identifiesMinisterAuthorization)

/-- Section 45. Ministerial regulation sets minimum tender receipt period. -/
def tenderReceiptPeriodCompliant
    (days ministerialMinimumDays : Nat) : Prop :=
  ministerialMinimumDays ≤ days

/-- Section 4(4). The revenue condition and municipal assistance proportion must hold in the
same qualifying year, verified as at the first day of the current year. -/
def nonprofitMunicipalFinancingQualifies (nonprofit oneOfPreviousTwoYears : Prop)
    (sameYearRevenueCents sameYearMunicipalAssistanceCents : Nat) : Prop :=
  nonprofit ∧ oneOfPreviousTwoYears ∧ 100000000 ≤ sameYearRevenueCents ∧
    sameYearRevenueCents ≤ 2 * sameYearMunicipalAssistanceCents

/-- Section 11. The named statutorily deemed contracts belong to the specified classes. -/
inductive DeemedContract where
  | leasing | insurance | qualifyingCollaborativeMixedOrPrescribed

inductive ContractClass where
  | supply | services | partnership
  deriving DecidableEq

def deemedContractClass : DeemedContract → ContractClass
  | .leasing => .supply
  | .insurance => .services
  | .qualifyingCollaborativeMixedOrPrescribed => .partnership

/-- Section 17. Aggregate every participant's contractual expenditure. -/
def jointAwardExpenditureCents (partyExpendituresCents : List Nat) : Nat :=
  partyExpendituresCents.sum

/-- Section 33. Public-interest direct award needs Council or board action. -/
def publicInterestAwardAuthorized (awardedByCouncilOrBoard authorizedByCouncilOrBoard :
    Prop) : Prop :=
  awardedByCouncilOrBoard ∨ authorizedByCouncilOrBoard

/-- Section 33. Report an emergency award or related authorized expenditure to the
first subsequent sitting or meeting. -/
def emergencyAwardReportCompliant (awardedOrApprovedByEmergencyOfficer
    substantiatedReportAtFirstFollowingSitting : Prop) : Prop :=
  awardedOrApprovedByEmergencyOfficer → substantiatedReportAtFirstFollowingSitting

/-- Section 39. A qualification or certification requirement in an open procedure
cannot be applied when only one qualified enterprise or supplier exists. -/
def openQualificationRequirementMayApply (coveredRequirement : Prop)
    (eligibleEnterpriseCount : Nat) : Prop :=
  coveredRequirement ∧ eligibleEnterpriseCount ≠ 1

end QuebecLaw.MunicipalContracts.Provisions001To045
