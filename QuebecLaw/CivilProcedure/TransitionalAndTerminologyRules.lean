namespace QuebecLaw.CivilProcedure

def article833NewCodeAppliesByDefault (inForce transitionalExceptionApplies : Bool) : Bool :=
  inForce && !transitionalExceptionApplies

inductive PendingFirstInstanceProceduralIssue where
  | conductAgreement
  | presentationToCourt
  | timeLimitsForThoseSteps
  | other
  deriving DecidableEq

def article833FormerCodeGovernsPendingFirstInstanceIssue
    (originatingApplicationAlreadyFiledAtCommencement : Bool)
    (issue : PendingFirstInstanceProceduralIssue) : Bool :=
  originatingApplicationAlreadyFiledAtCommencement && decide (issue ≠ .other)

inductive PendingJurisdictionShift where
  | toDifferentCourt
  | toSmallClaimsDivisionOfCourtOfQuebec

def article833AlreadySeizedForumContinues (_shift : PendingJurisdictionShift)
    (forumAlreadySeizedAtCommencement : Bool) : Bool :=
  forumAlreadySeizedAtCommencement

def article833ExistingAppealRecordTimeLimitsContinue
    (caseAlreadyInAppealAtCommencement : Bool) : Bool :=
  caseAlreadyInAppealAtCommencement

def article833FormerCodeGovernsExistingExecution
    (executionAlreadyUnderWayAtCommencement proceededUnderVoluntaryDepositRules : Bool) : Bool :=
  executionAlreadyUnderWayAtCommencement && !proceededUnderVoluntaryDepositRules

inductive TransitionalSaleNotice where
  | precedingSale
  | cancelledOrSuspendedSale
  | followingSale
  deriving DecidableEq

structure TransitionalSaleNoticeRequirements where
  publishAsPublicNotice : Bool
  notifyArticle749Paragraph2Recipients : Bool
  notifyPreviousSaleNoticeRecipients : Bool
  fileWhereExecutionNoticeFiled : Bool
  deriving DecidableEq

/-- Once the order has been published, the alternative requirements continue
for cancellation or completion of a sale noticed before its effective date. -/
def article833TransitionalSaleNoticeRequirements
    (saleRegisterOperationalOrderPublished saleNoticePublishedBeforeDateSetByOrder : Bool)
    (notice : TransitionalSaleNotice) : Option TransitionalSaleNoticeRequirements :=
  if saleRegisterOperationalOrderPublished &&
      (!saleNoticePublishedBeforeDateSetByOrder || notice == .precedingSale) then
    none
  else
    match notice with
    | .precedingSale => some ⟨true, true, false, false⟩
    | .cancelledOrSuspendedSale => some ⟨false, false, true, false⟩
    | .followingSale => some ⟨false, false, false, true⟩

def article833PriorSaleNoticeExemptFromRegisterPublication
    (publishedBeforeDateSetByMinisterialOrder : Bool) : Bool :=
  publishedBeforeDateSetByMinisterialOrder

inductive BookEightTransitionalRegulationPurpose where
  | transitionalProvision
  | consequentialProvision
  | necessaryImplementationMeasure

def article834GovernmentRegulationAuthority (purpose : BookEightTransitionalRegulationPurpose)
    (madeBeforeJanuaryFirst2016 necessaryToFacilitateBookEight : Bool) : Bool :=
  madeBeforeJanuaryFirst2016 &&
    match purpose with
    | .transitionalProvision | .consequentialProvision => true
    | .necessaryImplementationMeasure => necessaryToFacilitateBookEight

inductive AttendanceProcessLabel where
  | courtAttendanceSubpoena
  | summons
  | subpoena
  | writ
  | otherSummoningTerminology

/-- Applies to terminology for an act that summons a person under an Act or
statutory instrument, without validating unrelated defects in the process. -/
def article835AttendanceTerminologyEquivalent (_label : AttendanceProcessLabel)
    (summonsPersonUnderActOrStatutoryInstrument : Bool) : Bool :=
  summonsPersonUnderActOrStatutoryInstrument

def article835AttendancePleadingCannotBeInvalidatedForLabel
    (attendanceTerminologyIsSoleGround : Bool) : Bool :=
  attendanceTerminologyIsSoleGround

def article835ServiceAndNotificationEquivalent (lawRequiresBailiffService : Bool) : Bool :=
  !lawRequiresBailiffService

def article835ServicePleadingCannotBeInvalidatedForLabel
    (lawRequiresBailiffService serviceOrNotificationLabelIsSoleGround : Bool) : Bool :=
  !lawRequiresBailiffService && serviceOrNotificationLabelIsSoleGround

end QuebecLaw.CivilProcedure
