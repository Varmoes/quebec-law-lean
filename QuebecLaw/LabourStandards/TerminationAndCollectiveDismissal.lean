namespace QuebecLaw.LabourStandards

inductive IndividualTerminationEvent where
  | employerTerminatesContract
  | layoff (durationAtLeastSixMonths : Bool)
  | other

def section82EventRequiresNotice : IndividualTerminationEvent → Bool
  | .employerTerminatesContract => true
  | .layoff qualifying => qualifying
  | .other => false

def section82_1NoticeRuleExcluded (uninterruptedServiceMonths : Nat)
    (fixedTermOrUndertakingExpires seriousFault superiorForce : Bool) : Bool :=
  decide (uninterruptedServiceMonths < 3) || fixedTermOrUndertakingExpires ||
    seriousFault || superiorForce

def section82NoticeWeeks (uninterruptedServiceMonths : Nat) : Nat :=
  if uninterruptedServiceMonths < 12 then 1
  else if uninterruptedServiceMonths < 60 then 2
  else if uninterruptedServiceMonths < 120 then 4
  else 8

def section82NoticeAbsolutelyNull
    (terminationNoticeDuringLayoff seasonalEmploymentUsuallyAtMostSixMonthsPerYear : Bool) :
    Bool :=
  terminationNoticeDuringLayoff && !seasonalEmploymentUsuallyAtMostSixMonthsPerYear

def section82NoticeComplies (requiredWeeks weeksGiven : Nat)
    (written beforeEvent absolutelyNull : Bool) : Bool :=
  requiredWeeks == 0 || (written && beforeEvent && !absolutelyNull && decide (requiredWeeks ≤ weeksGiven))

def section82OtherStatutoryRightPreserved (rightGrantedByAnotherAct : Bool) : Bool :=
  rightGrantedByAnotherAct

/-- Credit only the portion of notice that is legally effective. -/
def section83UnservedNoticeWeeks (requiredWeeks effectiveWeeksGiven : Nat) : Nat :=
  requiredWeeks - effectiveWeeksGiven

def section83Indemnity (regularWeeklyWageExcludingOvertime unservedWeeks : Nat) : Nat :=
  regularWeeklyWageExcludingOvertime * unservedWeeks

/-- The quotient is represented by its numerator and denominator for exact calculation. -/
def section83CommissionWeeklyWageRatio
    (wagesInCompletePayPeriodsFromPriorThreeMonths weeksInThosePeriods : Nat) : Option (Nat × Nat) :=
  if weeksInThosePeriods = 0 then none
  else some (wagesInCompletePayPeriodsFromPriorThreeMonths, weeksInThosePeriods)

inductive TerminationPaymentEvent where
  | endOfEmployment
  | layoffExpectedToExceedSixMonths
  | indeterminateLayoffReachesSixMonths
  | layoffExpectedUnderSixMonthsButExceedsSixMonths
  | other

inductive TerminationPaymentTime where
  | atTerminationOrLayoff
  | atSixMonthsAfterLayoff
  deriving DecidableEq

def section83IndemnityPaymentTime : TerminationPaymentEvent → Option TerminationPaymentTime
  | .endOfEmployment | .layoffExpectedToExceedSixMonths => some .atTerminationOrLayoff
  | .indeterminateLayoffReachesSixMonths | .layoffExpectedUnderSixMonthsButExceedsSixMonths =>
      some .atSixMonthsAfterLayoff
  | .other => none

def section83_1RecallRuleApplies (collectiveAgreementGrantsRecallForMoreThanSixMonths : Bool) :
    Bool :=
  collectiveAgreementGrantsRecallForMoreThanSixMonths

def section83_1PaymentDate (recallExpiryDate oneYearAfterLayoffDate : Nat) : Nat :=
  min recallExpiryDate oneYearAfterLayoffDate

def section83_1IndemnityExcluded (recalledBeforePaymentDate noRecallBecauseOfSuperiorForce : Bool)
    (subsequentWeeksWorked requiredNoticeWeeks : Nat) : Bool :=
  (recalledBeforePaymentDate && decide (requiredNoticeWeeks ≤ subsequentWeeksWorked)) ||
    noRecallBecauseOfSuperiorForce

def section83_2AlternativeRegulatoryStandardsPermitted
    (governedByPublicServiceAct permanent recallEntitlementUnderEmploymentConditions : Bool) :
    Bool :=
  governedByPublicServiceAct && !permanent && recallEntitlementUnderEmploymentConditions

def section84CertificateRequired (employmentContractExpired employeeRequested : Bool) : Bool :=
  employmentContractExpired && employeeRequested

def section84CertificateComplies
    (natureAndDuration startAndEndDates employerNameAndAddress containsOtherInformation : Bool) :
    Bool :=
  natureAndDuration && startAndEndDates && employerNameAndAddress && !containsOtherInformation

def section84_0_1CollectiveDismissal
    (countQualifyingEmployerTerminationsOrLayoffsInSameEstablishmentAndTwoMonthPeriod : Nat) :
    Bool :=
  decide (10 ≤ countQualifyingEmployerTerminationsOrLayoffsInSameEstablishmentAndTwoMonthPeriod)

def section84_0_2EmployeeExcluded (uninterruptedServiceMonths : Nat)
    (fixedTermOrUndertakingExpires publicServiceActSection83Applies seriousFault
      section3Employee : Bool) : Bool :=
  decide (uninterruptedServiceMonths < 3) || fixedTermOrUndertakingExpires ||
    publicServiceActSection83Applies || seriousFault || section3Employee

def section84_0_3DivisionExcluded
    (indeterminateLayoffActuallyShorterThanSixMonths seasonalOrIntermittentEstablishment
      establishmentAffectedByLabourCodeStrikeOrLockout : Bool) : Bool :=
  indeterminateLayoffActuallyShorterThanSixMonths || seasonalOrIntermittentEstablishment ||
    establishmentAffectedByLabourCodeStrikeOrLockout

def section84_0_4MinisterNoticeWeeks
    (collectiveDismissalForTechnologicalOrEconomicReasons : Bool) (employeesAffected : Nat) :
    Option Nat :=
  if !collectiveDismissalForTechnologicalOrEconomicReasons || employeesAffected < 10 then none
  else if employeesAffected < 100 then some 8
  else if employeesAffected < 300 then some 12
  else some 16

def section84_0_4SeparateSection82DutyPreserved (section82NoticeOtherwiseRequired : Bool) : Bool :=
  section82NoticeOtherwiseRequired

def section84_0_5NoticeAsSoonAsAbleRequired
    (superiorForce unforeseeableEventPreventedTimelyNotice : Bool) : Bool :=
  superiorForce || unforeseeableEventPreventedTimelyNotice

def section84_0_6NoticeDistributionComplies
    (hasCertifiedRepresentative transmittedToCertifiedAssociation
      postedConspicuouslyAndAccessibly disseminatedTechnologicallyToInformAffectedEmployees : Bool) :
    Bool :=
  (!hasCertifiedRepresentative || transmittedToCertifiedAssociation) &&
    (postedConspicuouslyAndAccessibly || disseminatedTechnologicallyToInformAffectedEmployees)

def section84_0_7MinisterNoticeComplies
    (sentToMinisterAtPrescribedPlace includesPrescribedInformation : Bool) : Bool :=
  sentToMinisterAtPrescribedPlace && includesPrescribedInformation

def section84_0_7MinisterMustCopyCommission (commissionRequested : Bool) : Bool :=
  commissionRequested

def section84_0_8ChangeProhibited
    (withinCollectiveNoticePeriod changesCoveredWagesInsuranceOrPensionOfAffectedEmployee
      consentInWritingByEmployeeOrCertifiedRepresentative : Bool) : Bool :=
  withinCollectiveNoticePeriod && changesCoveredWagesInsuranceOrPensionOfAffectedEmployee &&
    !consentInWritingByEmployeeOrCertifiedRepresentative

def section84_0_9CommitteeParticipationAndCollaborationRequired (ministerRequested : Bool) : Bool :=
  ministerRequested

def section84_0_9CommitteeCompositionComplies
    (certifiedAssociationOrEmployeeChosenRepresentatives equalOrAgreedNumbers : Bool)
    (votesPerParty : Nat) : Bool :=
  certifiedAssociationOrEmployeeChosenRepresentatives && equalOrAgreedNumbers &&
    decide (votesPerParty = 1)

def section84_0_10CommitteeMissionComplies
    (providedAgreedAssistance evaluatedSituationAndNeeds developedReclassificationPlan
      oversawImplementation : Bool) : Bool :=
  providedAgreedAssistance && evaluatedSituationAndNeeds && developedReclassificationPlan &&
    oversawImplementation

def section84_0_11EmployerContribution
    (amountAgreedWithMinister : Option Nat) (regulatoryAmountPerEmployee employeesAffected : Nat) :
    Nat :=
  amountAgreedWithMinister.getD (regulatoryAmountPerEmployee * employeesAffected)

def section84_0_11MinisterMayClaimContributionInCourt (employerFailedToContribute : Bool) : Bool :=
  employerFailedToContribute

def section84_0_12ExemptionPermitted
    (requested interestedPartiesCouldSubmitObservations offersEquivalentOrBetterMeasures
      offerAtAffectedEstablishmentForAffectedEmployees : Bool) : Bool :=
  requested && interestedPartiesCouldSubmitObservations && offersEquivalentOrBetterMeasures &&
    offerAtAffectedEstablishmentForAffectedEmployees

def section84_0_13Indemnity
    (section84_0_5Applies : Bool) (regularWeeklyWageExcludingOvertime requiredWeeks effectiveWeeks : Nat) :
    Nat :=
  if section84_0_5Applies then 0
  else regularWeeklyWageExcludingOvertime * (requiredWeeks - effectiveWeeks)

def section84_0_13IndemnityPaymentTime : TerminationPaymentEvent → Option TerminationPaymentTime
  | .endOfEmployment | .layoffExpectedToExceedSixMonths => some .atTerminationOrLayoff
  | .indeterminateLayoffReachesSixMonths | .layoffExpectedUnderSixMonthsButExceedsSixMonths =>
      some .atSixMonthsAfterLayoff
  | .other => none

def section84_0_14IndemnityPayable (individualIndemnity collectiveIndemnity : Nat) : Nat :=
  max individualIndemnity collectiveIndemnity

def section84_0_15CommitteeProvisionsExcluded (employeesAffected : Nat) : Bool :=
  decide (employeesAffected < 50)

end QuebecLaw.LabourStandards
