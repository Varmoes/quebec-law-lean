namespace QuebecLaw.AssemblyEthics.Provisions001To066

/-- Verify the applicable edition, any transition, and applicable supplementary rules. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- C-23.1, s. 1. Three statutory purposes of the Code. -/
def codePurposes (law : Applicability)
    (assemblyValuesStated memberConductRulesSet applicationAndEnforcementProvided : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (assemblyValuesStated ∧ memberConductRulesSet ∧ applicationAndEnforcementProvided)

/-- C-23.1, s. 2. Application to Members and Ministers and deemed membership for sanctions. -/
def codeAppliesToPerson (law : Applicability)
    (member cabinetMinisterActingAsMinister unelectedMinister formerMemberForSanction : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (member ∨ cabinetMinisterActingAsMinister ∨ unelectedMinister ∨ formerMemberForSanction)

/-- C-23.1, s. 3. Commissioner administration under Assembly and within its privileges. -/
def commissionerInstitutionalScope (law : Applicability)
    (administersCode underAssembly actsWithinAssemblyRightsPrivilegesAndImmunities : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (administersCode ∧ underAssembly ∧ actsWithinAssemblyRightsPrivilegesAndImmunities)

/-- C-23.1, s. 4. Preserves powers conferred on Assembly Office. -/
def assemblyOfficeAuthorityPreserved (law : Applicability)
    (authorityConferredByLawOnAssemblyOffice : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (authorityConferredByLawOnAssemblyOffice)

/-- C-23.1, s. 5. Three public body categories, with health institutions classified under named statutes. -/
def publicBodyClassification (law : Applicability)
    (auditorGeneralActAgency : Prop)
    (coveredStatutoryBodyOrHealthInstitution : Prop)
    (assemblyDesignatedPersonOrAssemblyMajorityAppointments : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (auditorGeneralActAgency ∨ coveredStatutoryBodyOrHealthInstitution ∨ assemblyDesignatedPersonOrAssemblyMajorityAppointments)

/-- C-23.1, s. 6. Three Assembly values. -/
def assemblyValues (law : Applicability)
    (improvingSocialEconomicSituation protectingAssemblyAndDemocracy respectForMembersOfficialsAndCitizens : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (improvingSocialEconomicSituation ∧ protectingAssemblyAndDemocracy ∧ respectForMembersOfficialsAndCitizens)

/-- C-23.1, s. 7. Members embrace statutory values. -/
def memberEmbracesAssemblyValues (law : Applicability)
    (memberEmbracesTitleValues : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberEmbracesTitleValues)

/-- C-23.1, s. 8. Values guide duties, rule interpretation and conduct even absent breach. -/
def valuesGuidanceAndConsistency (law : Applicability)
    (valuesGuideDutiesAndRules valuesUsedToInterpretRules strivesForConsistencyEvenWithoutBreach : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (valuesGuideDutiesAndRules ∧ valuesUsedToInterpretRules ∧ strivesForConsistencyEvenWithoutBreach)

/-- C-23.1, s. 9. Member recognition of values' public confidence and public interest role. -/
def confidenceAndPublicInterest (law : Applicability)
    (recognizesAdherenceEssentialForConfidenceAndPublicService : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (recognizesAdherenceEssentialForConfidenceAndPublicService)

/-- C-23.1, s. 10. Municipal or listed school office incompatible. -/
def municipalOrSchoolOfficeIncompatibility (law : Applicability)
    (municipalCouncillor schoolServiceCentreBoardMember schoolBoardCouncillor : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (municipalCouncillor ∨ schoolServiceCentreBoardMember ∨ schoolBoardCouncillor)

/-- C-23.1, s. 11. Paid office incompatible at covered bodies subject to statutory exceptions. -/
def paidExternalOfficeIncompatible (law : Applicability)
    (remunerationOrInLieuBenefit coveredEntity statutoryExemption : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (remunerationOrInLieuBenefit ∧ coveredEntity ∧ ¬ statutoryExemption)

/-- C-23.1, s. 12. President cannot hold covered organizational director or officer post. -/
def assemblyPresidentOutsideOfficerIncompatible (law : Applicability)
    (assemblyPresident enterpriseDirectorOrOfficer coveredEconomicActivity : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (assemblyPresident ∧ enterpriseDirectorOrOfficer ∧ coveredEconomicActivity)

/-- C-23.1, s. 13. Pre-oath resignation or resignation within thirty days plus sitting bar. -/
def postElectionIncompatibilityResponse (law : Applicability)
    (conflictArisesDuringTerm : Bool)
    (resignedFromRequiredOfficeBeforeOath : Prop)
    (daysUntilResignation : Nat)
    (satBeforeResolution : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (if conflictArisesDuringTerm then daysUntilResignation ≤ 30 ∧ ¬ satBeforeResolution else resignedFromRequiredOfficeBeforeOath)

/-- C-23.1, s. 14. Lobbying prohibited subject to ordinary official activities. -/
def memberLobbyingProhibited (law : Applicability)
    (statutoryLobbying normalOfficialActivity : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (statutoryLobbying ∧ ¬ normalOfficialActivity)

/-- C-23.1, s. 15. Member must avoid situation impairing independence. -/
def independenceOfJudgmentConflict (law : Applicability)
    (privateInterestMayImpairIndependenceInOffice : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (privateInterestMayImpairIndependenceInOffice)

/-- C-23.1, s. 16. Acting, refraining, attempts or influence to further classified interests. -/
def advancementOfPrivateInterestProhibited (law : Applicability)
    (officeActionAttemptOmissionOrInfluence selfFamilyOrNondependentChildInterest improperlyFurtherOtherInterest : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (officeActionAttemptOmissionOrInfluence ∧ (selfFamilyOrNondependentChildInterest ∨ improperlyFurtherOtherInterest))

/-- C-23.1, s. 17. Prohibits use, communication or attempt with nonpublic office information for private interests. -/
def nonpublicInformationMisuse (law : Applicability)
    (obtainedInConnectionWithOffice notGenerallyAvailable useCommunicationOrAttempt furthersPrivateInterest : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (obtainedInConnectionWithOffice ∧ notGenerallyAvailable ∧ useCommunicationOrAttempt ∧ furthersPrivateInterest)

/-- C-23.1, s. 18. Permission gate for interest in enterprise with no listed securities or published market and a public contract. -/
def unlistedEnterpriseInterestPermission (law : Applicability)
    (enterpriseHasPublicContract securitiesNeitherListedNorPublishedMarket timelyDisclosureToCommissioner authorizedRetentionAndConditionsMet : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (enterpriseHasPublicContract ∧ securitiesNeitherListedNorPublishedMarket ∧ timelyDisclosureToCommissioner ∧ authorizedRetentionAndConditionsMet)

/-- C-23.1, s. 19. Pre-election public contract benefit requires both entry and performance before election. -/
def preElectionContractBenefitPermission (law : Applicability)
    (coveredPublicContract enteredAndPerformedBeforeElection : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredPublicContract ∧ enteredAndPerformedBeforeElection)

/-- C-23.1, s. 20. TAQ sets amount for qualifying acquisition and member notifies commissioner within thirty days. -/
def publicAcquisitionOfMemberProperty (law : Applicability)
    (coveredPublicAcquisition tribunalSetPurchasePriceOrIndemnity informedEthicsCommissioner : Prop)
    (daysSinceAcquisition : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredPublicAcquisition ∧ tribunalSetPurchasePriceOrIndemnity ∧ informedEthicsCommissioner ∧ daysSinceAcquisition ≤ 30)

/-- C-23.1, s. 21. Publicly paid professional remuneration allowed for nonpublic recipient. -/
def professionalPublicPaymentAllowed (law : Applicability)
    (professionalOrSimilarWork payableEntitlement serviceRecipientNotGovernmentDepartmentOrPublicBody : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (professionalOrSimilarWork ∧ payableEntitlement ∧ serviceRecipientNotGovernmentDepartmentOrPublicBody)

/-- C-23.1, s. 22. Prompt notice and cure within sixty days unless different period set. -/
def electionConflictResolution (law : Applicability)
    (conflictCausedByElection promptNotice : Prop)
    (actualDays : Nat)
    (differentCommissionerPeriod : Option Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (conflictCausedByElection ∧ promptNotice ∧ actualDays ≤ differentCommissionerPeriod.getD 60)

/-- C-23.1, s. 23. Prompt notice and cure for conflict from named statute, union, gift or succession event. -/
def listedEventConflictResolution (law : Applicability)
    (inTermConflictThroughNamedEvent promptNotice : Prop)
    (actualDays : Nat)
    (differentCommissionerPeriod : Option Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (inTermConflictThroughNamedEvent ∧ promptNotice ∧ actualDays ≤ differentCommissionerPeriod.getD 60)

/-- C-23.1, s. 24. Prompt notice and cure after awareness of unintended conflict. -/
def unintendedConflictResolution (law : Applicability)
    (conflictWithoutKnowledgeOrAgainstWill promptNotice : Prop)
    (daysFromAwareness : Nat)
    (differentCommissionerPeriod : Option Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (conflictWithoutKnowledgeOrAgainstWill ∧ promptNotice ∧ daysFromAwareness ≤ differentCommissionerPeriod.getD 60)

/-- C-23.1, s. 25. Known unshared interest requires disclosure, withdrawal and notice. -/
def financialInterestDisclosureAndWithdrawal (law : Applicability)
    (knownUnsharedFinancialInterest presentAtDiscussion publicPromptDeclaration withdrawalWithoutDebateOrVote bothOfficialsInformed : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (knownUnsharedFinancialInterest ∧ presentAtDiscussion ∧ publicPromptDeclaration ∧ withdrawalWithoutDebateOrVote ∧ bothOfficialsInformed)

/-- C-23.1, s. 26. Avoids conflicts between member duties and another post held in office. -/
def otherPostDutyConflictAvoidance (law : Applicability)
    (holdsOtherPostWhileMember avoidsConflictBetweenDuties : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (holdsOtherPostWhileMember → avoidsConflictBetweenDuties)

/-- C-23.1, s. 27. Party benefits prohibited except qualifying expense reimbursement. -/
def politicalPartyBenefitProhibited (law : Applicability)
    (benefitDirectOrIndirectFromPartyOrAuthority qualifyingReasonablePartisanExpenseReimbursement : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (benefitDirectOrIndirectFromPartyOrAuthority ∧ ¬ qualifyingReasonablePartisanExpenseReimbursement)

/-- C-23.1, s. 28. Written notice by former member within sixty days and public notice within fifteen after receipt. -/
def formerMemberBenefitDisclosure (law : Applicability)
    (priorOfficeBenefit writtenNoticeToCommissioner publicNoticeByCommissioner : Prop)
    (daysSinceBenefit daysFromReceiptOfInformation : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (priorOfficeBenefit ∧ writtenNoticeToCommissioner ∧ publicNoticeByCommissioner ∧ daysSinceBenefit ≤ 60 ∧ daysFromReceiptOfInformation ≤ 15)

/-- C-23.1, s. 29. Benefits exchanged for speaking or taking a position prohibited. -/
def positionTakingBenefitProhibited (law : Applicability)
    (solicitedElicitedAcceptedOrReceivedBenefit inExchangeForSpeakingOrPosition : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (solicitedElicitedAcceptedOrReceivedBenefit ∧ inExchangeForSpeakingOrPosition)

/-- C-23.1, s. 30. Refusal with written notice or prompt return/delivery after seeking opinion, regardless of value. -/
def integrityThreateningBenefitResponse (law : Applicability)
    (mayImpairIndependenceOrCompromiseIntegrity refusedAndReportedInWriting advisoryOpinionRequested timelyReturnedOrDelivered : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (mayImpairIndependenceOrCompromiseIntegrity ∧ (refusedAndReportedInWriting ∨ (advisoryOpinionRequested ∧ timelyReturnedOrDelivered)))

/-- C-23.1, s. 31. Disclosure required for retained benefit over $200 with thirty-day filing and particulars. -/
def retainedGiftDisclosure (law : Applicability)
    (keptGiftNotPurelyPrivate : Prop)
    (valueCents daysSinceReceipt : Nat)
    (accurateDetailsFiled : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (keptGiftNotPurelyPrivate ∧ 20000 < valueCents ∧ daysSinceReceipt ≤ 30 ∧ accurateDetailsFiled)

/-- C-23.1, s. 32. Purely private relationship excluded from §31. -/
def purelyPrivateGiftException (law : Applicability)
    (benefitInPurelyPrivateRelationship : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (benefitInPurelyPrivateRelationship)

/-- C-23.1, s. 33. Same-source repeat benefits count, with twelve-month period for §31. -/
def repeatedGiftAggregationPeriod (law : Applicability)
    (sameSource : Prop)
    (monthsInAggregationWindow : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (sameSource ∧ monthsInAggregationWindow = 12)

/-- C-23.1, s. 34. Commissioner transfers items to secretary general for disposal. -/
def giftDisposalBySecretaryGeneral (law : Applicability)
    (thingDeliveredToCommissioner turnedOverToSecretaryGeneral disposedAsAppropriate : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (thingDeliveredToCommissioner ∧ turnedOverToSecretaryGeneral ∧ disposedAsAppropriate)

/-- C-23.1, s. 35. Unreasonable absence requires no valid or protected reason for breach. -/
def attendanceBreach (law : Applicability)
    (unreasonablyLongAssemblyAbsence validOrProtectedReason : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (unreasonablyLongAssemblyAbsence ∧ ¬ validOrProtectedReason)

/-- C-23.1, s. 36. State property and services used for official-duty activities. -/
def statePropertyUse (law : Applicability)
    (statePropertyOrProvidedService relatedToDutiesOfOffice : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (statePropertyOrProvidedService ∧ relatedToDutiesOfOffice)

/-- C-23.1, s. 37. Initial sixty-day and annual filing for member and family interests. -/
def memberPrivateInterestFiling (law : Applicability)
    (personAndFamilyStatementFiled annualFilingBySetDate : Prop)
    (daysAfterGazetteElectionNotice : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (personAndFamilyStatementFiled ∧ daysAfterGazetteElectionNotice ≤ 60 ∧ annualFilingBySetDate)

/-- C-23.1, s. 38. Classified financial disclosure categories and reference periods. -/
def memberDisclosureContent (law : Applicability)
    (incomeBenefitValuesPeriodsAndSources coveredPropertyRights otherRequiredFinancialInterests : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (incomeBenefitValuesPeriodsAndSources ∧ coveredPropertyRights ∧ otherRequiredFinancialInterests)

/-- C-23.1, s. 39. Commissioner may request meeting after review. -/
def commissionerMemberDisclosureMeeting (law : Applicability)
    (reviewedSection37Statement adequacyOrObligationDiscussion : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (reviewedSection37Statement ∧ adequacyOrObligationDiscussion)

/-- C-23.1, s. 40. Public general-interest summary after consulting member. -/
def publicMemberDisclosureSummary (law : Applicability)
    (commissionerConsultedMember generalNatureOfInterestStated statutoryPublicFieldsAndExceptionsApplied madePublic : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (commissionerConsultedMember ∧ generalNatureOfInterestStated ∧ statutoryPublicFieldsAndExceptionsApplied ∧ madePublic)

/-- C-23.1, s. 41. Four breach routes involving Commissioner. -/
def obstructionOrNonresponseBreach (law : Applicability)
    (untimelyResponseToWrittenRequest untimelyProvisionOfWrittenDemandedItem misleadsOrAttempts hindersFunctions : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (untimelyResponseToWrittenRequest ∨ untimelyProvisionOfWrittenDemandedItem ∨ misleadsOrAttempts ∨ hindersFunctions)

/-- C-23.1, s. 42. Cabinet-authorized Member deemed Minister for title. -/
def deemedMinisterForTitle (law : Applicability)
    (memberNotMinister authorizedToSitInCabinet : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (memberNotMinister ∧ authorizedToSitInCabinet)

/-- C-23.1, s. 43. Exclusive duties, including exclusion of outside corporate offices. -/
def ministerExclusiveDuties (law : Applicability)
    (ministerDevotesSelfOnlyToOffice noOutsideDirectorOrOfficerRole : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerDevotesSelfOnlyToOffice ∧ noOutsideDirectorOrOfficerRole)

/-- C-23.1, s. 44. Participation bar while required resignations or cessation pending. -/
def ministerOutstandingResignationMeetingBar (law : Applicability)
    (swornInMinister hasNotYetResignedOrCeasedCoveredActivities : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (swornInMinister ∧ hasNotYetResignedOrCeasedCoveredActivities)

/-- C-23.1, s. 45. Sixty-day compliance for nonexempt market interests by disposal or independent blind arrangement. -/
def ministerMarketInterestsCompliance (law : Applicability)
    (coveredListedOrPublishedMarketInterests coveredExemptInvestment : Prop)
    (disposedOrIndependentBlindArrangement compliedWithAdditionalCommissionerConditions : Prop)
    (daysFromAppointmentOrConferral : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredListedOrPublishedMarketInterests ∧ ¬ coveredExemptInvestment ∧ disposedOrIndependentBlindArrangement ∧ compliedWithAdditionalCommissionerConditions ∧ daysFromAppointmentOrConferral ≤ 60)

/-- C-23.1, s. 46. Minister's nonmarket enterprise abstention within sixty days subject to statutory securities exception. -/
def ministerNonMarketEnterpriseContractRule (law : Applicability)
    (coveredNonMarketEnterpriseInterest : Prop)
    (section18SecuritiesException : Prop)
    (ensuresEnterpriseAbstainsFromPublicContracts : Prop)
    (daysFromAppointmentOrConferral : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (coveredNonMarketEnterpriseInterest ∧ ¬ section18SecuritiesException ∧ ensuresEnterpriseAbstainsFromPublicContracts ∧ daysFromAppointmentOrConferral ≤ 60)

/-- C-23.1, s. 47. Speculative Québec land or covered enterprise-interest acquisition prohibited. -/
def ministerSpeculativeLandAcquisitionProhibited (law : Applicability)
    (speculationPurpose coveredQuebecLandOrDevelopmentInterest : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (speculationPurpose ∧ coveredQuebecLandOrDevelopmentInterest)

/-- C-23.1, s. 48. Minister discloses serious effort for post after office. -/
def ministerPostOfficeEffortDisclosure (law : Applicability)
    (seriousEffortForProspectivePost writtenNoticeToCommissioner : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (seriousEffortForProspectivePost → writtenNoticeToCommissioner)

/-- C-23.1, s. 49. Immediate notices, interim abstention and independent handling. -/
def ministerConflictInterimControls (law : Applicability)
    (awareOf22_23_24Situation informedBothOfficials signedWrittenAbstentionAndRecusal directedOfficialsToKeepMatterIndependent : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (awareOf22_23_24Situation ∧ informedBothOfficials ∧ signedWrittenAbstentionAndRecusal ∧ directedOfficialsToKeepMatterIndependent)

/-- C-23.1, s. 50. Exception to §27 for unelected Minister within applicable amount and period. -/
def unelectedMinisterPartyPaymentException (law : Applicability)
    (unelectedMinister authorizedPartyOrAuthority beforeCessationAndElection : Prop)
    (amount applicableStatutoryMaximum : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (unelectedMinister ∧ authorizedPartyOrAuthority ∧ beforeCessationAndElection ∧ amount ≤ applicableStatutoryMaximum)

/-- C-23.1, s. 51. Minister must file separate interests statement within sixty days and annually. -/
def ministerPrivateInterestFiling (law : Applicability)
    (ministerAndFamilyStatementFiled annualFilingBySetDate : Prop)
    (daysAfterSwearingIn : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerAndFamilyStatementFiled ∧ annualFilingBySetDate ∧ daysAfterSwearingIn ≤ 60)

/-- C-23.1, s. 52. Minister and family financial disclosure with values and classified categories. -/
def ministerDisclosureContent (law : Applicability)
    (ministerAndFamilyIncomeBenefitsAssetsAndLiabilitiesStated valuesAndRequiredCategoriesEstablished : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerAndFamilyIncomeBenefitsAssetsAndLiabilitiesStated ∧ valuesAndRequiredCategoriesEstablished)

/-- C-23.1, s. 53. Written notice of material change within sixty days. -/
def ministerMaterialChangeNotice (law : Applicability)
    (materialChange writtenNoticeToCommissioner : Prop)
    (daysAfterChange : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (materialChange ∧ writtenNoticeToCommissioner ∧ daysAfterChange ≤ 60)

/-- C-23.1, s. 54. Commissioner may meet Minister after reviewing statement. -/
def commissionerMinisterDisclosureMeeting (law : Applicability)
    (reviewedSection51Statement adequacyOrObligationDiscussion : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (reviewedSection51Statement ∧ adequacyOrObligationDiscussion)

/-- C-23.1, s. 55. Public summary for Minister and family after ministerial consultation. -/
def publicMinisterDisclosureSummary (law : Applicability)
    (ministerConsulted generalNatureOfInterestsStated requiredFieldsAndExceptionsApplied madePublic : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (ministerConsulted ∧ generalNatureOfInterestsStated ∧ requiredFieldsAndExceptionsApplied ∧ madePublic)

/-- C-23.1, s. 56. Five groups of statutory State entity categories for post-office chapter. -/
def stateEntityDefinition (law : Applicability)
    (auditorGeneralActEntity coveredEducationalEntity coveredHealthEntity coveredMunicipalOrJamesBayEntity coveredLobbyingActAgency : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (auditorGeneralActEntity ∨ coveredEducationalEntity ∨ coveredHealthEntity ∨ coveredMunicipalOrJamesBayEntity ∨ coveredLobbyingActAgency)

/-- C-23.1, s. 57. Former Minister must avoid undue benefits from office. -/
def formerMinisterUndueBenefitProhibited (law : Applicability)
    (formerMinister undueBenefitFromPriorOffice : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (formerMinister ∧ undueBenefitFromPriorOffice)

/-- C-23.1, s. 58. No confidential disclosure or advice on nonpublic office information. -/
def formerMinisterInformationUseProhibited (law : Applicability)
    (formerMinister confidentialOfficeInformationDisclosed adviceBasedOnUnavailableOfficeInformation : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (formerMinister ∧ (confidentialOfficeInformationDisclosed ∨ adviceBasedOnUnavailableOfficeInformation))

/-- C-23.1, s. 59. Former Minister cannot act for another on same transaction or proceeding. -/
def formerMinisterSameMatterRepresentationProhibited (law : Applicability)
    (actedAsMinisterOnMatter afterOfficeActsForAnotherOnSameMatter : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (actedAsMinisterOnMatter ∧ afterOfficeActsForAnotherOnSameMatter)

/-- C-23.1, s. 60. Two-year restrictions tied to significant, official and direct dealings in final year. -/
def formerMinisterCoolingOffProhibition (law : Applicability)
    (withinTwoYearsAfterOffice qualifyingDealingsInPriorYear : Prop)
    (acceptsCoveredPositionWithNonStateEntity intervenesForAnotherWithCoveredStateEntity stillMember : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (withinTwoYearsAfterOffice ∧ qualifyingDealingsInPriorYear ∧ (acceptsCoveredPositionWithNonStateEntity ∨ (intervenesForAnotherWithCoveredStateEntity ∧ ¬ stillMember)))

/-- C-23.1, s. 61. Abstention, written notice and personnel protection on discovery of specified breach. -/
def ministerDiscoveryOfFormerMinisterBreach (law : Applicability)
    (discoversChapterActorBreaches59Or60Paragraph2 abstainsFromMatter givesWrittenNotice personnelAlsoAbstain : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (discoversChapterActorBreaches59Or60Paragraph2 ∧ abstainsFromMatter ∧ givesWrittenNotice ∧ personnelAlsoAbstain)

/-- C-23.1, s. 62. Appointment after joint motion and consultation, approved by two thirds of Members. -/
def commissionerAppointment (law : Applicability)
    (jointPremierAndOppositionLeaderMotion consultationWithOtherRepresentedPartyLeaders : Prop)
    (assemblyMembers approvingMembers : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (jointPremierAndOppositionLeaderMotion ∧ consultationWithOtherRepresentedPartyLeaders ∧ 0 < assemblyMembers ∧ approvingMembers ≤ assemblyMembers ∧ 2 * assemblyMembers ≤ 3 * approvingMembers)

/-- C-23.1, s. 63. Terms of employment set in manner of appointment. -/
def commissionerConditionsOfEmployment (law : Applicability)
    (assemblyDeterminesRemunerationBenefitsAndConditions sameMannerAsAppointment : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (assemblyDeterminesRemunerationBenefitsAndConditions ∧ sameMannerAsAppointment)

/-- C-23.1, s. 64. Exclusive full-time office and other functions assigned by law. -/
def commissionerExclusiveFullTimeOffice (law : Applicability)
    (exclusiveFullTimeOffice performsOtherFunctionsAssignedByLaw : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (exclusiveFullTimeOffice ∧ performsOtherFunctionsAssignedByLaw)

/-- C-23.1, s. 65. Prevention focus, standards and regard for Assembly values. -/
def commissionerConductStandards (law : Applicability)
    (informationAndPreventionFocus confidentialityObjectivityAndImpartiality valuesAndTitlePrinciplesConsidered : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ (informationAndPreventionFocus ∧ confidentialityObjectivityAndImpartiality ∧ valuesAndTitlePrinciplesConsidered)

/-- C-23.1, s. 66. Assembly resolution and two-thirds approval to remove commissioner. -/
def commissionerRemovalThreshold (law : Applicability)
    (assemblyResolution : Prop)
    (assemblyMembers approvingMembers : Nat) : Prop :=
  law.verifiedArchivedApplicability ∧ (assemblyResolution ∧ 0 < assemblyMembers ∧ approvingMembers ≤ assemblyMembers ∧ 2 * assemblyMembers ≤ 3 * approvingMembers)

end QuebecLaw.AssemblyEthics.Provisions001To066
