namespace QuebecLaw.MunicipalTerritory.Provisions241To280

/-- O-9 s. 176.15. Written request and simultaneous notice. -/
def firstAgreementSettlementRequest
    (negotiatingParty firstAgreement conciliatorIntervened writtenRequest simultaneousCopy : Prop) :
    Prop :=
  negotiatingParty ∧ firstAgreement ∧ conciliatorIntervened ∧ writtenRequest ∧ simultaneousCopy

/-- O-9 s. 176.16. Single extension up to 15 days atop a 45-day period.. -/
def mediationExtensionAllowed (addedDays : Nat) (mediatorRequested alreadyExtended : Prop) : Prop :=
  mediatorRequested ∧ ¬ alreadyExtended ∧ addedDays ≤ 15

/-- O-9 s. 176.17. Report trigger. -/
def mediationReportRequired (periodExpired agreementReached : Prop) : Prop :=
  periodExpired ∧ ¬ agreementReached

/-- O-9 s. 176.18. Ministerial assessment for asking mediator to arbitrate. -/
def ministerMayRequestArbitration (ministerFindsAgreementUnlikelyInReasonableTime : Prop) : Prop :=
  ministerFindsAgreementUnlikelyInReasonableTime

/-- O-9 s. 176.19. Default hearing deadline, award deadline and filing effect are modeled. -/
def defaultArbitrationHearingTimely (daysSinceNotice : Nat) : Prop :=
  daysSinceNotice ≤ 210

/-- O-9 s. 176.20. Three staffing constraints. -/
def awardWorkforceComplies
    (newMinimumGuarantee increasedGuaranteedMinimum increasedBargainingUnitWorkforce : Prop) : Prop
    :=
  ¬ newMinimumGuarantee ∧ ¬ increasedGuaranteedMinimum ∧ ¬ increasedBargainingUnitWorkforce

/-- O-9 s. 176.20.1. Cap on increases caused by harmonization alone. -/
def harmonizationExpenditureComplies
    (harmonizationAloneIncreasesCoveredAnnualTotal : Prop) : Prop :=
  ¬ harmonizationAloneIncreasesCoveredAnnualTotal

/-- O-9 s. 176.21. Conditional routing of pension-related award.. -/
def pensionAwardCopyTransmission
    (awardContainsPensionProvision administratorReceivedCopy retraiteQuebecReceivedCopy : Prop) :
    Prop :=
  awardContainsPensionProvision → (administratorReceivedCopy ∧ retraiteQuebecReceivedCopy)

/-- O-9 s. 176.22. Special joint notice cap and deadline. -/
def policeFireJointNoticeTimely
    (daysElapsed agreedLimit ordinaryLimit : Nat) (jointNotice : Prop) : Prop :=
  jointNotice ∧ daysElapsed ≤ agreedLimit ∧ agreedLimit ≤ 2 * ordinaryLimit

/-- O-9 s. 176.23. Extension routes and provision-specific exemption by order. -/
def employeeChapterExtendedScope
    (totalAnnexation prescribedHousingMerger prescribedTransfer exemptedForProvision : Prop) : Prop
    :=
  (totalAnnexation ∨ prescribedHousingMerger ∨ prescribedTransfer) ∧ ¬ exemptedForProvision

/-- O-9 s. 176.24. Transitional applicability, with the interval from June 16, 2000 to June 16, 2004 supplied as a fact.. -/
def employeeChapterTemporalScope
    (amalgamationOrTotalAnnexation effectiveWithinStatutory2000To2004Window : Prop) : Prop :=
  amalgamationOrTotalAnnexation ∧ effectiveWithinStatutory2000To2004Window

/-- O-9 s. 176.25. Formalities for covered plan termination. -/
def coveredPensionTerminationPrerequisite
    (recommendationAndApprovalFormalitiesObserved : Prop) : Prop :=
  recommendationAndApprovalFormalitiesObserved

/-- O-9 s. 176.26. Prerequisites for wholly or partly merging covered pension assets and liabilities.. -/
def coveredPensionMergerPrerequisites
    (bylawPreviouslyAmendedToAuthorize recommendationAndApprovalFormalitiesObserved : Prop) : Prop
    :=
  bylawPreviouslyAmendedToAuthorize ∧ recommendationAndApprovalFormalitiesObserved

/-- O-9 s. 176.27. Six exemption categories. -/
def ordinaryPayEquityDeadlineExcluded
    (qualifyingJointApplication qualifyingWriting qualifyingNotice
    qualifyingUrbanCommunityOrMunicipality qualifyingHousingBureau
    qualifyingTransferredEmployees : Prop) : Prop :=
  qualifyingJointApplication ∨ qualifyingWriting ∨ qualifyingNotice ∨
    qualifyingUrbanCommunityOrMunicipality ∨ qualifyingHousingBureau ∨ qualifyingTransferredEmployees

/-- O-9 s. 176.28. November 21, 2005 outside deadline for determining compensation or completing a plan. -/
def payEquityOutsideDeadlineComplies
    (salaryCompensationDeterminedByNov21_2005 planCompletedByNov21_2005 : Prop) : Prop :=
  salaryCompensationDeterminedByNov21_2005 ∨ planCompletedByNov21_2005

/-- O-9 s. 176.29. Payment timing and retroactivity. -/
def specialPayEquityPaymentsComply
    (fullOrFirstPaymentsOnApplicableDate retroactiveToNov21_2001 : Prop) : Prop :=
  fullOrFirstPaymentsOnApplicableDate ∧ retroactiveToNov21_2001

/-- O-9 s. 176.30. Statutory fine range on violation of section 176.29. -/
def specialPayEquityFineInRange (dollars : Nat) : Prop :=
  1000 ≤ dollars ∧ dollars ≤ 25000

/-- O-9 s. 177. Chapter-limited treatment as counties and their secretaries as clerk-treasurers.. -/
def chapterCountyDeemingApplies (metropolitanCommunity kativikRegionalGovernment : Prop) : Prop :=
  metropolitanCommunity ∨ kativikRegionalGovernment

/-- O-9 s. 178. Enumerated grounds for a discretionary Government order.. -/
def boundaryRectificationGround
    (erroneousOrImprecise missingPerimeter missingUnorganizedTerritoryOutsideCounty
    roadOrWaterBoundary municipalActBeyondTerritory : Prop) : Prop :=
  erroneousOrImprecise ∨ missingPerimeter ∨ missingUnorganizedTerritoryOutsideCounty ∨
    roadOrWaterBoundary ∨ municipalActBeyondTerritory

/-- O-9 s. 179. Notice routing and contents before recommendation. -/
def rectificationNoticeBeforeRecommendation
    (writtenProposalToMunicipality writtenOpinionInvitation noticeToCountyClerk : Prop) : Prop :=
  writtenProposalToMunicipality ∧ writtenOpinionInvitation ∧ noticeToCountyClerk

/-- O-9 s. 180. County deemed approval on expiry of 60 days. -/
def countyRectificationApprovalPresumed
    (sixtyDaysElapsed writtenOpinionSentWithinDeadline : Prop) : Prop :=
  sixtyDaysElapsed ∧ ¬ writtenOpinionSentWithinDeadline

/-- O-9 s. 181. Required newspaper notice and proof. -/
def rectificationPublicationRequirements
    (localNewspaper descriptionOrMap statesWrittenObjectionWindow objectionAddress
    certifiedCopyAndDateProofToMinister : Prop) : Prop :=
  localNewspaper ∧ descriptionOrMap ∧ statesWrittenObjectionWindow ∧ objectionAddress ∧
    certifiedCopyAndDateProofToMinister

/-- O-9 s. 182. Written objection deadline from publication.. -/
def rectificationObjectionTimely (elapsedDays : Nat) (submittedInWritingToMinister : Prop) : Prop :=
  submittedInWritingToMinister ∧ elapsedDays ≤ 60

/-- O-9 s. 183. Ministerial written notice trigger for each timely objection.. -/
def rectificationObjectionNoticeRequired (objectionReceivedInTime : Prop) : Prop :=
  objectionReceivedInTime

/-- O-9 s. 184. Ministerial request triggers public hearing.. -/
def rectificationHearingRequired (ministerRequests : Prop) : Prop :=
  ministerRequests

/-- O-9 s. 185. Report and certified-copy routing.. -/
def rectificationHearingReportRouted
    (commissionSentReportToMinister certifiedCopyToCounty certifiedCopyToLocalMunicipality : Prop) :
    Prop :=
  commissionSentReportToMinister ∧ certifiedCopyToCounty ∧ certifiedCopyToLocalMunicipality

/-- O-9 s. 186. Referendum setup. -/
def rectificationReferendumArrangements
    (ministerOrders eligibleElectorate pollFollowsElectionAct pollOnMinisterDate
    transferTerritoryVote ministerDesignatedConductingMunicipality : Prop) : Prop :=
  ministerOrders ∧ eligibleElectorate ∧ pollFollowsElectionAct ∧ pollOnMinisterDate ∧
    (transferTerritoryVote → ministerDesignatedConductingMunicipality)

/-- O-9 s. 187. Ordinary effective-date options. -/
def rectificationOrderDateComplies
    (publicationDate effectiveDate : Nat) (laterDateActuallyIndicated : Prop) : Prop :=
  effectiveDate = publicationDate ∨ (publicationDate < effectiveDate ∧ laterDateActuallyIndicated)

/-- O-9 s. 188. Required contents for retroactivity. -/
def retroactiveRectificationOrderContents
    (includesApplicableBoundaryDescription identifiesDeemedApplicationPeriod : Prop) : Prop :=
  includesApplicableBoundaryDescription ∧ identifiesDeemedApplicationPeriod

/-- O-9 s. 189. Protection of pending cases at first relevant notice receipt.. -/
def pendingCaseProtectedFromRectification
    (pendingOnEarliestReceiptOfSection179Notice : Prop) : Prop :=
  pendingOnEarliestReceiptOfSection179Notice

/-- O-9 s. 190. Public notice in affected municipality. -/
def rectificationPublicationNoticed (clerkGaveMunicipalPublicNotice : Prop) : Prop :=
  clerkGaveMunicipalPublicNotice

/-- O-9 s. 191. Deeming for rectification chapter, including corresponding secretaries.. -/
def rectificationChapterCountyDeemingApplies
    (metropolitanCommunity kativikRegionalGovernment : Prop) : Prop :=
  metropolitanCommunity ∨ kativikRegionalGovernment

/-- O-9 s. 192. Validation order basis. -/
def extraterritorialValidationGround
    (municipalActWithoutRight outsideTerritorialJurisdiction : Prop) : Prop :=
  municipalActWithoutRight ∧ outsideTerritorialJurisdiction

/-- O-9 s. 193. Mandatory routing and invitation. -/
def validationProposalNoticeRouted
    (writtenProposalToActingMunicipality writtenOpinionInvitation noticeToAffectedLocal
    noticeToAffectedCounty : Prop) : Prop :=
  writtenProposalToActingMunicipality ∧ writtenOpinionInvitation ∧ noticeToAffectedLocal ∧
    noticeToAffectedCounty

/-- O-9 s. 193.1. Continue under applicable termination conditions or until order takes effect.. -/
def extraterritorialAdministrationContinues
    (noticeReceived : Prop) (terminationConditionsApply : Bool) (continuesUnderConditions
    beforeOrderInForce : Prop) : Prop :=
  noticeReceived ∧ (if terminationConditionsApply then continuesUnderConditions else beforeOrderInForce)

/-- O-9 s. 194. Deemed county approval after 60 days. -/
def countyValidationApprovalPresumed
    (sixtyDaysElapsed writtenOpinionSentWithinDeadline : Prop) : Prop :=
  sixtyDaysElapsed ∧ ¬ writtenOpinionSentWithinDeadline

/-- O-9 s. 195. Trigger for adapted sections 181–185 independent of rectification application. -/
def validationImportsRectificationProcedure (validationProposal : Prop) : Prop :=
  validationProposal

/-- O-9 s. 196. Territorial-ground bar with protection of pending cases.. -/
def territorialObjectionBarredAfterValidation
    (validated allegationOnlyBasedOnTerritory pendingAtEarliestSection193Notice : Prop) : Prop :=
  validated ∧ allegationOnlyBasedOnTerritory ∧ ¬ pendingAtEarliestSection193Notice

/-- O-9 s. 197. Validation order commencement on Gazette publication or stated later date.. -/
def validationOrderDateComplies
    (publicationDate effectiveDate : Nat) (laterDateActuallyIndicated : Prop) : Prop :=
  rectificationOrderDateComplies publicationDate effectiveDate laterDateActuallyIndicated

/-- O-9 s. 198. Continuation subject to conditions and expiry events. -/
def validatedTerritoryInstrumentContinues
    (adoptedForOutsideTerritory conflictingTerminationConditions expired objectAttained replaced
    repealed : Prop) : Prop :=
  adoptedForOutsideTerritory ∧ ¬ conflictingTerminationConditions ∧ ¬ expired ∧ ¬ objectAttained ∧ ¬
    replaced ∧ ¬ repealed

/-- O-9 s. 176.19. The default award deadline is the earlier of two deadlines. -/
def defaultArbitrationAwardTimely (awardDate lastSittingDate hearingPeriodEnd : Nat) : Prop :=
  awardDate ≤ min (lastSittingDate + 60) (hearingPeriodEnd + 60)

/-- O-9 s. 176.19. Filing is required for effect, including for the special classes under s. 176.22. -/
def arbitrationAwardFilingCondition (copyFiledWithLabourMinister : Prop) : Prop :=
  copyFiledWithLabourMinister

/-- O-9 s. 198. Continued instruments are deemed acts of the municipality with jurisdiction. -/
def continuedInstrumentDeemedActOf (instrumentContinues municipalityHasJurisdiction : Prop) :
    Prop :=
  instrumentContinues ∧ municipalityHasJurisdiction

end QuebecLaw.MunicipalTerritory.Provisions241To280
