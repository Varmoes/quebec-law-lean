namespace QuebecLaw.MunicipalTerritory.Provisions361To400

/-- O-9, s. 210.51: Chapter subject to constitution conditions in the order. -/
def RegionalCountyConstitutionChapterSubjectToOrder (constitutionConditionInOrderApplies : Prop) : Prop :=
  constitutionConditionInOrderApplies

/-- O-9, s. 210.52: Government division and creation by order covering the divided territory. -/
def RegionalCountyTerritoryDivisionOrderAvailable (governmentActsByOrder resultingAreasCoverDividedTerritory : Prop) : Prop :=
  governmentActsByOrder ∧ resultingAreasCoverDividedTerritory

/-- O-9, s. 210.53: Common commencement required for resulting regional county municipalities. -/
def RegionalCountyDivisionOrdersShareEffectiveDate (allOrdersHaveSameCommencement : Prop) : Prop :=
  allOrdersHaveSameCommencement

/-- O-9, s. 210.54: Predecessor ceases and is replaced when orders take effect. -/
def DividedRegionalCountyMunicipalityReplaced (divisionOrdersInForce : Prop) : Prop :=
  divisionOrdersInForce

/-- O-9, s. 210.55: Territorial succession to rights and obligations. -/
def RegionalCountyDivisionTerritorialRightsAndObligationsSuccession (resultingRegionalCounty matterRelatesToItsTerritory : Prop) : Prop :=
  resultingRegionalCounty ∧ matterRelatesToItsTerritory

/-- O-9, s. 210.56: Prior acts and instruments continue until statutory terminating event. -/
def RegionalCountyDivisionInstrumentContinues (predecessorInstrument expired purposeAttained replacedOrRepealed : Prop) : Prop :=
  predecessorInstrument ∧ ¬ (expired ∨ purposeAttained ∨ replacedOrRepealed)

/-- O-9, s. 210.57: Acts retain effects insofar as expedient. -/
def RegionalCountyDivisionActRetainsEffects (priorAct remainsExpedient : Prop) : Prop :=
  priorAct ∧ remainsExpedient

/-- O-9, s. 210.58: Successor must complete missing first fiscal year budget or shares. -/
def RegionalCountyDivisionFirstYearFiscalActRequired (coveredFiscalAct predecessorDidActBeforeOrdersEffective successorTerritoryConcerned : Prop) : Prop :=
  coveredFiscalAct ∧ ¬ predecessorDidActBeforeOrdersEffective ∧ successorTerritoryConcerned

/-- O-9, s. 210.59: No layoff or dismissal solely because of division. -/
def RegionalCountyDivisionSoleGroundEmploymentTerminationBar (officerOrEmployeeOfPredecessor divisionIsSoleGround : Prop) : Prop :=
  officerOrEmployeeOfPredecessor ∧ divisionIsSoleGround

/-- O-9, s. 210.60: Division chapter subject to order conditions, notably succession. -/
def RegionalCountyDivisionChapterSubjectToOrderConditions (constitutionOrSuccessionConditionInOrdersApplies : Prop) : Prop :=
  constitutionOrSuccessionConditionInOrdersApplies

/-- O-9, s. 210.61: Transfer by order following local municipality application. -/
def RegionalCountyTerritoryTransferOrderAvailable (localMunicipalityApplied movesWholeLocalTerritoryToAnotherRegionalCounty : Prop) : Prop :=
  localMunicipalityApplied ∧ movesWholeLocalTerritoryToAnotherRegionalCounty

/-- O-9, s. 210.62: Applicant may include transfer conditions in resolution. -/
def RegionalTerritoryTransferApplicationConditionAvailable (applicationResolutionUnder210Point61 conditionApplicableToTransfer : Prop) : Prop :=
  applicationResolutionUnder210Point61 ∧ conditionApplicableToTransfer

/-- O-9, s. 210.63: Certified resolution to Minister and each regional county municipality concerned. -/
def RegionalTerritoryTransferResolutionCopiesTransmitted (clerkTransmitsCertifiedCopy sentToMinister sentToAllConcernedRegionalCounties : Prop) : Prop :=
  clerkTransmitsCertifiedCopy ∧ sentToMinister ∧ sentToAllConcernedRegionalCounties

/-- O-9, s. 210.64: Ministerial direction triggers applicant clerk publication. -/
def RegionalTerritoryTransferPublicationDutyTriggered (ministerRequiresPublication : Prop) : Prop :=
  ministerRequiresPublication

/-- O-9, s. 210.65: Any person may raise written objection within 30 days of notice. -/
def RegionalTerritoryTransferInitialObjectionTimely (submittedInWritingToMinister : Prop) (elapsedDays : Nat) : Prop :=
  submittedInWritingToMinister ∧ elapsedDays ≤ 30

/-- O-9, s. 210.66: Minister notifies applicant and concerned regional counties in writing. -/
def RegionalTerritoryTransferInitialObjectionNoticeRequired (objectionReceivedWithinPrescribedTime : Prop) : Prop :=
  objectionReceivedWithinPrescribedTime

/-- O-9, s. 210.67: Commission holds public hearing on initial transfer at request. -/
def RegionalTerritoryTransferInitialPublicHearingRequired (ministerRequestsHearing : Prop) : Prop :=
  ministerRequestsHearing

/-- O-9, s. 210.68: Report to Minister and certified copies to applicant and concerned regional counties. -/
def RegionalTerritoryTransferInitialHearingReportDuty (hearingHeld : Prop) : Prop :=
  hearingHeld

/-- O-9, s. 210.69: Discretionary consultation through referendum poll. -/
def RegionalTerritoryTransferInitialReferendumAvailable (qualifiedVotersOfApplicant referendumPollUnderMunicipalElectionAct : Prop) : Prop :=
  qualifiedVotersOfApplicant ∧ referendumPollUnderMunicipalElectionAct

/-- O-9, s. 210.70: Written notice to applicant identifying proposed amendment. -/
def RegionalTerritoryTransferProposedAmendmentNoticeRequired (ministerThinksApplicationNeedsAmendment : Prop) : Prop :=
  ministerThinksApplicationNeedsAmendment

/-- O-9, s. 210.71: Written applicant council decision within 30 days. -/
def RegionalTerritoryTransferApplicantDecisionTimely (writtenCouncilDecisionSentToMinister : Prop) (daysAfterReceipt : Nat) : Prop :=
  writtenCouncilDecisionSentToMinister ∧ daysAfterReceipt ≤ 30

/-- O-9, s. 210.72: Approval and receipt needed for sections 210.73–210.79. -/
def RegionalTerritoryTransferAmendmentFollowupApplies (applicantApproves ministerReceivesResolutionInTime : Prop) : Prop :=
  applicantApproves ∧ ministerReceivesResolutionInTime

/-- O-9, s. 210.73: Clerk sends notice and resolution copies to concerned regional county municipalities on request. -/
def RegionalTerritoryTransferAmendmentCopiesRequired (ministerRequestsCopies : Prop) : Prop :=
  ministerRequestsCopies

/-- O-9, s. 210.74: Request triggers amendment publication duty. -/
def RegionalTerritoryTransferAmendmentPublicationRequired (ministerRequiresPublication : Prop) : Prop :=
  ministerRequiresPublication

/-- O-9, s. 210.75: Any person's written amendment objection within 30 days. -/
def RegionalTerritoryTransferAmendmentObjectionTimely (submittedInWritingToMinister : Prop) (elapsedDays : Nat) : Prop :=
  submittedInWritingToMinister ∧ elapsedDays ≤ 30

/-- O-9, s. 210.76: Written notice of timely amendment objection to affected municipalities. -/
def RegionalTerritoryTransferAmendmentObjectionNoticeRequired (objectionReceivedWithinPrescribedTime : Prop) : Prop :=
  objectionReceivedWithinPrescribedTime

/-- O-9, s. 210.77: Commission public amendment hearing at Minister's request. -/
def RegionalTerritoryTransferAmendmentHearingRequired (ministerRequestsHearing : Prop) : Prop :=
  ministerRequestsHearing

/-- O-9, s. 210.78: Commission reports and Minister sends certified copies. -/
def RegionalTerritoryTransferAmendmentHearingReportDuty (hearingHeld : Prop) : Prop :=
  hearingHeld

/-- O-9, s. 210.79: Consultation by referendum on amendment may be ordered. -/
def RegionalTerritoryTransferAmendmentReferendumAvailable (qualifiedVotersOfApplicant referendumPollUnderMunicipalElectionAct : Prop) : Prop :=
  qualifiedVotersOfApplicant ∧ referendumPollUnderMunicipalElectionAct

/-- O-9, s. 210.79.1: Sections 59–65 apply to covered transfer with adaptations. -/
def RegionalTerritoryTransferAgreementProcedureApplies (qualifyingTransferOfTerritory : Prop) : Prop :=
  qualifyingTransferOfTerritory

/-- O-9, s. 210.80: Council and applicable voter approval before amended recommendation. -/
def RegionalTerritoryTransferRecommendationAmendmentApprovalSatisfied (applicantCouncilApproved voterApprovalApplicable qualifiedVotersApproved : Prop) : Prop :=
  applicantCouncilApproved ∧ (voterApprovalApplicable → qualifiedVotersApproved)

/-- O-9, s. 210.81: Government can amend constituting orders to implement recommendation. -/
def RegionalTerritoryTransferAmendingOrderAvailable (givesEffectToMinisterRecommendation amendsOrdersOfAffectedRegionalCounties : Prop) : Prop :=
  givesEffectToMinisterRecommendation ∧ amendsOrdersOfAffectedRegionalCounties

/-- O-9, s. 210.82: Publication date or stated later date controls commencement. -/
def RegionalTerritoryTransferOrderEffectiveDate (publication : Nat) (indicatedLaterDate : Option Nat) : Nat :=
  indicatedLaterDate.getD publication

/-- O-9, s. 210.83: Prior regional county instrument continues for detached applicant until terminating event. -/
def RegionalTerritoryTransferPriorInstrumentContinues (coveredPriorInstrument expired objectsAttained replacedOrRepealed : Prop) : Prop :=
  coveredPriorInstrument ∧ ¬ (expired ∨ objectsAttained ∨ replacedOrRepealed)

/-- O-9, s. 210.84: Continuing effects of former regional county's acts insofar as expedient. -/
def RegionalTerritoryTransferPriorActRetainsEffects (actOfFormerRegionalCounty relatesToApplicantMunicipality remainsExpedient : Prop) : Prop :=
  actOfFormerRegionalCounty ∧ relatesToApplicantMunicipality ∧ remainsExpedient

/-- O-9, s. 210.85: Transfer division subject to amending order conditions. -/
def RegionalTerritoryTransferDivisionSubjectToOrder (transferConditionInAmendingOrderApplies : Prop) : Prop :=
  transferConditionInAmendingOrderApplies

/-- O-9, s. 211: Nonobservance alone does not invalidate without serious prejudice. -/
def MunicipalTerritoryRuleBreachDoesNotInvalidateAct (actBreachesRuleUnderAct causesSeriousPrejudice : Prop) : Prop :=
  actBreachesRuleUnderAct ∧ ¬ causesSeriousPrejudice

/-- O-9, s. 212: Required signature by mark witnessed and countersigned when unable to sign. -/
def MunicipalTerritorySignatureByMarkSatisfied (requiredToSign unableToSign affixedMarkInPresence witnessCountersigned : Prop) : Prop :=
  requiredToSign ∧ unableToSign ∧ affixedMarkInPresence ∧ witnessCountersigned

end QuebecLaw.MunicipalTerritory.Provisions361To400
