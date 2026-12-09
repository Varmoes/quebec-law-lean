namespace QuebecLaw.FrenchLanguage

structure ComplaintClosureGrounds where
  measuresToEndAndPreventRecurrence : Bool
  officeConsidersAbusiveFrivolousOrClearlyUnfounded : Bool
  requestedMaterialWithheldByDeadline : Bool
  officeConsidersInterventionUnjustified : Bool

def section165_20ClosureRequired (grounds : ComplaintClosureGrounds) : Bool :=
  grounds.measuresToEndAndPreventRecurrence ||
    grounds.officeConsidersAbusiveFrivolousOrClearlyUnfounded ||
    grounds.requestedMaterialWithheldByDeadline ||
    grounds.officeConsidersInterventionUnjustified

def section165_20ClosureCommunicationsComply
    (closed collaboratedWithMinister notifiedComplainantOfReasons
      reportedProcessingAndReasonsToMinister : Bool) : Bool :=
  !closed || (notifiedComplainantOfReasons &&
    (!collaboratedWithMinister || reportedProcessingAndReasonsToMinister))

def section165_21QuarterlyReportComplies
    (preparedForQuarter coversComplaintsReceivedCountAndProcessing sentToCommissioner sentToMinister :
      Bool) : Bool :=
  preparedForQuarter && coversComplaintsReceivedCountAndProcessing && sentToCommissioner &&
    sentToMinister

inductive DisclosureSubject where
  | existingFailure
  | imminentFailure
  | requestToFailToComply
  | other
  deriving DecidableEq

def section165_22DisclosurePermissionApplies
    (believedSubject : DisclosureSubject)
    (toOffice thirdPersonHealthInfo protectedByAccessActSection33 lawyerOrNotaryClientSecrecy :
      Bool) : Bool :=
  decide (believedSubject ≠ .other) && toOffice && !thirdPersonHealthInfo &&
    !protectedByAccessActSection33 && !lawyerOrNotaryClientSecrecy

def section165_23IdentityProtectionComplies
    (personMakesDisclosure allNecessaryIdentityProtectionMeasures : Bool) : Bool :=
  !personMakesDisclosure || allNecessaryIdentityProtectionMeasures

def section165_24ReprisalProhibited
    (reprisalForGoodFaithOfficeDisclosure reprisalForChapterIIInvestigationCooperation
      threatToDeterProtectedDisclosureOrCooperation : Bool) : Bool :=
  reprisalForGoodFaithOfficeDisclosure || reprisalForChapterIIInvestigationCooperation ||
    threatToDeterProtectedDisclosureOrCooperation

inductive EmploymentMeasure where
  | demotion
  | suspension
  | dismissal
  | transfer
  | otherMeasure (adverselyAffectsEmploymentOrConditions : Bool)

def section165_25ReprisalPresumed : EmploymentMeasure → Bool
  | .otherMeasure adverse => adverse
  | _ => true

def section165_26CivilImmunityApplies
    (goodFaithReportInAccordanceWithSection165_22 complaintUnderSection165_15 : Bool) : Bool :=
  goodFaithReportInAccordanceWithSection165_22 || complaintUnderSection165_15

def section166OfficeInspectionOrInquiryPermitted
    (forCharterPurpose parliamentaryInstitution agencySubjectToStateLanguagePolicy
      complaint disclosure ministerRequestUnder156_7 : Bool) : Bool :=
  forCharterPurpose && !parliamentaryInstitution &&
    (!agencySubjectToStateLanguagePolicy || complaint || disclosure || ministerRequestUnder156_7)

def section167InspectionProgramRequired (employerOutsideCivilAdministration : Bool) : Bool :=
  employerOutsideCivilAdministration

def section171OfficeMayDesignateInspectorOrInquirer : Bool :=
  true

def section172CommissionerPowersAndImmunityAvailable
    (investigationConcernsOffence designatedPerson officeConfersPowersWhereNecessary : Bool) :
    Bool :=
  !investigationConcernsOffence && (!designatedPerson || officeConfersPowersWhereNecessary)

def section172ImprisonmentPowerAvailable : Bool :=
  false

def section173ProceedingsBarred (inspectorOrInquirer actedWithinFunctions goodFaith : Bool) : Bool :=
  inspectorOrInquirer && actedWithinFunctions && goodFaith

def section174EntryPermitted
    (inspectionForCharter dwelling reasonableHour coveredActivityOrApplicablePropertyThere :
      Bool) : Bool :=
  inspectionForCharter && !dwelling && reasonableHour && coveredActivityOrApplicablePropertyThere

inductive InspectionAct where
  | photographPlaceOrProperty
  | havePersonPresentWithEquipmentAccessHandleRelevantData
  | requireRelatedInformationOrDocuments
  deriving DecidableEq

def section174ActPermitted (_act : InspectionAct) (withinAuthorizedInspection : Bool) : Bool :=
  withinAuthorizedInspection

def section174DocumentCommunicationAndFacilitationRequired
    (hasCustodyPossessionOrControlOfCoveredDocuments : Bool) : Bool :=
  hasCustodyPossessionOrControlOfCoveredDocuments

def section174IdentificationAndCertificateRequired (interestedPersonRequested : Bool) : Bool :=
  interestedPersonRequested

def section175ProductionNoticePermitted
    (authorizedCharterInspector noticeNotified reasonableTime relatedInformationOrDocument : Bool) :
    Bool :=
  authorizedCharterInspector && noticeNotified && reasonableTime && relatedInformationOrDocument

def section176ConductProhibited
    (officeOrDesigneeExercisingFunctions hindered misledByWithholdingOrFalseStatement
      refusedMaterialEntitledToObtain : Bool) : Bool :=
  officeOrDesigneeExercisingFunctions &&
    (hindered || misledByWithholdingOrFalseStatement || refusedMaterialEntitledToObtain)

inductive GoodsLanguageProvision where
  | section51
  | section51_1
  | section52_1
  | section54
  | other
  deriving DecidableEq

inductive OfficeOrderTarget where
  | authorOfFailure
  | marketsOrHoldsProductWithNoncompliantInscriptionsOrCoveredSoftwareGameOrToy
      (provision : GoodsLanguageProvision)
  | establishmentOperatorPresentingNoncompliantMenusOrWineLists
  | technologyEnterpriseOperator
      (specifiedGoodsFailure goodAvailableInQuebec enablesContractAndPayment
        supplierHasQuebecEstablishment : Bool)

def section177TargetCovered : OfficeOrderTarget → Bool
  | .authorOfFailure => true
  | .marketsOrHoldsProductWithNoncompliantInscriptionsOrCoveredSoftwareGameOrToy provision =>
      decide (provision ≠ .other)
  | .establishmentOperatorPresentingNoncompliantMenusOrWineLists => true
  | .technologyEnterpriseOperator specifiedGoodsFailure goodAvailableInQuebec
      enablesContractAndPayment supplierHasQuebecEstablishment =>
      specifiedGoodsFailure && goodAvailableInQuebec && enablesContractAndPayment &&
        !supplierHasQuebecEstablishment

inductive OfficeOrderRemedy where
  | complyOrCeaseContraveningByDeadline
  | stopAllowingPersonsInQuebecToContractForGoodByDeadline
  deriving DecidableEq

def section177OrderRemedy (target : OfficeOrderTarget) : Option OfficeOrderRemedy :=
  if section177TargetCovered target then
    some (match target with
    | .technologyEnterpriseOperator .. => .stopAllowingPersonsInQuebecToContractForGoodByDeadline
    | _ => .complyOrCeaseContraveningByDeadline)
  else none

/-- Covered special targets are deemed authors for notice and the listed cross-references. -/
def section177TreatedAsAuthorForSpecifiedProvisions (target : OfficeOrderTarget) : Bool :=
  section177TargetCovered target

structure OfficeOrderPriorNotice where
  writtenAndNotified : Bool
  daysOfPriorNotice : Nat
  specifiesAllegedProvisionsAndOtherReasons : Bool
  specifiesEffectiveDateAndOpportunityForObservations : Bool

def section177PriorNoticeComplies (administrativeJusticeActSection5Applies : Bool)
    (notice : OfficeOrderPriorNotice) : Bool :=
  !administrativeJusticeActSection5Applies ||
    (notice.writtenAndNotified && decide (15 ≤ notice.daysOfPriorNotice) &&
      notice.specifiesAllegedProvisionsAndOtherReasons &&
      notice.specifiesEffectiveDateAndOpportunityForObservations)

def section178OrderContentsComply (provisions otherReasons deadline : Bool) : Bool :=
  provisions && otherReasons && deadline

def section178EffectiveDate (notificationDate : Nat) (specifiedDate : Option Nat) : Nat :=
  max notificationDate (specifiedDate.getD notificationDate)

def section178BindingPeriodYears : Nat :=
  2

def section179ComplianceNoticeComplies
    (sentToOffice bySpecifiedDeadline describesComplianceMeasures : Bool) : Bool :=
  sentToOffice && bySpecifiedDeadline && describesComplianceMeasures

def section180RevocationOrAmendmentAvailable (orderIssuedUnderDivision : Bool) : Bool :=
  orderIssuedUnderDivision

def section181ContestAvailable (orderUnderSection177 : Bool) (daysSinceNotification : Nat) : Bool :=
  orderUnderSection177 && decide (daysSinceNotification ≤ 30)

inductive OrderReviewOutcome where
  | confirm
  | quash
  | other
  deriving DecidableEq

def section181ReviewOutcomePermitted (outcome : OrderReviewOutcome) : Bool :=
  decide (outcome ≠ .other)

inductive Section182Text where
  | french
  | english

/-- The final sentence has different connective wording in the published versions. -/
def section182OrderBarApplies (version : Section182Text)
    (chapterVTitleIIFailure section150Or151_1Failure section78_1Through78_3Or176Failure
      section184Case policyAgencyOrPersonnel : Bool) : Bool :=
  (chapterVTitleIIFailure && !section150Or151_1Failure) ||
    section78_1Through78_3Or176Failure ||
    match version with
    | .french => section184Case || policyAgencyOrPersonnel
    | .english => section184Case && policyAgencyOrPersonnel

def section183OfficeInjunctionApplicationPermitted
    (relatesToCarryingOutCharter againstPolicyAgencyOrPersonnel : Bool) : Bool :=
  relatesToCarryingOutCharter && !againstPolicyAgencyOrPersonnel

def section183OfficeSuretyshipMayBeRequired : Bool :=
  false

inductive SignOrderRespondent where
  | equipmentOwner
  | placedSign
  | hadSignPlaced
  | other
  deriving DecidableEq

def section184RemovalOrDestructionMayBeOrdered
    (applicationByOffice coveredSignageContravenesCharter : Bool) (respondent : SignOrderRespondent) :
    Bool :=
  applicationByOffice && coveredSignageContravenesCharter && decide (respondent ≠ .other)

def section184DeadlineAfterEffectiveDateDays : Nat :=
  8

def section184CostsBorneByOrderRecipient (courtMakesRemovalOrDestructionOrder : Bool) : Bool :=
  courtMakesRemovalOrDestructionOrder

end QuebecLaw.FrenchLanguage
