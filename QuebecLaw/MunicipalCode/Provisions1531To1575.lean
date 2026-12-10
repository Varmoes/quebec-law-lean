namespace QuebecLaw.MunicipalCode.Provisions1531To1575

/-- C-27.1, s. 1104.2: Defines ombudsman as appointed person or created body. -/
def CodeMunicipalOmbudsmanDefinitionSatisfied (appointedPersonUnder1104Point3 bodyCreatedUnder1104Point3 : Prop) : Prop :=
  appointedPersonUnder1104Point3 ∨ bodyCreatedUnder1104Point3

/-- C-27.1, s. 1104.3: Two-thirds majority vote for creation or appointment by resolution. -/
def CodeMunicipalOmbudsmanAppointmentVoteSatisfied (localCouncilResolution : Prop) (affirmativeVotes councilMembers : Nat) : Prop :=
  localCouncilResolution ∧ 2 * councilMembers ≤ 3 * affirmativeVotes

/-- C-27.1, s. 1104.4: Disqualifying council, associate and contract interests. -/
def CodeMunicipalOmbudsmanDisqualified (councilMember associateOfMember directOrIndirectInterestInMunicipalContract : Prop) : Prop :=
  councilMember ∨ associateOfMember ∨ directOrIndirectInterestInMunicipalContract

/-- C-27.1, s. 1104.5: Information thought necessary may be obtained in exercise of functions. -/
def CodeMunicipalOmbudsmanInformationEntitlement (actingWithinFunctions considersInformationNecessary : Prop) : Prop :=
  actingWithinFunctions ∧ considersInformationNecessary

/-- C-27.1, s. 1104.6: No civil action by reason of report. -/
def CodeMunicipalOmbudsmanReportCivilSuitBarApplies (actionByReasonOfOmbudsmanReport : Prop) : Prop :=
  actionByReasonOfOmbudsmanReport

/-- C-27.1, s. 1104.7: Covered personnel protected from compelled testimony or document production. -/
def CodeMunicipalOmbudsmanProtectedInformationCompulsionBar (coveredActor informationObtainedDuringDuties seeksCompelledTestimonyOrDocument : Prop) : Prop :=
  coveredActor ∧ informationObtainedDuringDuties ∧ seeksCompelledTestimonyOrDocument

/-- C-27.1, s. 1104.8: Official-capacity review or injunction bar except jurisdiction questions. -/
def CodeMunicipalOmbudsmanReviewOrInjunctionBar (coveredActor actingInOfficialCapacity reviewOrInjunctionSought questionOfJurisdiction : Prop) : Prop :=
  coveredActor ∧ actingInOfficialCapacity ∧ reviewOrInjunctionSought ∧ ¬ questionOfJurisdiction

/-- C-27.1, s. 1104.9: Government may prescribe municipal dissemination in reusable open format. -/
def CodeMunicipalOpenFormatInformationRuleAvailable (determinesMunicipalInformationToDisseminate requiresReusableOpenDocumentFormat : Prop) : Prop :=
  determinesMunicipalInformationToDisseminate ∧ requiresReusableOpenDocumentFormat

/-- C-27.1, s. 1108: Municipality may institute proceedings for enumerated offences. -/
def CodeMunicipalityMayInstitutePenalProceedings (offenceUnderCodeOrMunicipalBylaw : Prop) : Prop :=
  offenceUnderCodeOrMunicipalBylaw

/-- C-27.1, s. 1110: Municipal entitlement to qualifying fines outside municipal court. -/
def CodeMunicipalityReceivesCoveredPenalFine (municipalityInstitutedProceedings courtOtherThanMunicipal fineUnderCodeOrMunicipalBylaw : Prop) : Prop :=
  municipalityInstitutedProceedings ∧ courtOtherThanMunicipal ∧ fineUnderCodeOrMunicipalBylaw

/-- C-27.1, s. 1112.1: Notice within 60 days, at least 15 days before action, and filing within six months. -/
def CodeMunicipalDamagesActionTimingSatisfied (writtenNoticeToClerkTreasurer filedWithinSixMonthsOfCause : Prop) (noticeDaysAfterCause noticeDaysBeforeAction : Nat) : Prop :=
  writtenNoticeToClerkTreasurer ∧ filedWithinSixMonthsOfCause ∧ noticeDaysAfterCause ≤ 60 ∧ 15 ≤ noticeDaysBeforeAction

/-- C-27.1, s. 1113: Clerk must promptly pay qualifying judgment upon office notification. -/
def CodeMunicipalMoneyJudgmentPaymentDutyTriggered (moneyJudgmentAgainstMunicipality notifiedCopyAtMunicipalOffice : Prop) : Prop :=
  moneyJudgmentAgainstMunicipality ∧ notifiedCopyAtMunicipalOffice

/-- C-27.1, s. 1114: Council levy after judgment notification where insufficient funds. -/
def CodeMunicipalJudgmentLevyRequired (judgmentNotified availableFundsInsufficient : Prop) : Prop :=
  judgmentNotified ∧ availableFundsInsufficient

/-- C-27.1, s. 1115: Court can grant levy time on application. -/
def CodeMunicipalJudgmentLevyExtensionAvailable (applicationToCourt courtDeemsTimeNecessary : Prop) : Prop :=
  applicationToCourt ∧ courtDeemsTimeNecessary

/-- C-27.1, s. 1116: Creditor or lawyer may instruct bailiff after applicable period with proof. -/
def CodeMunicipalJudgmentExecutionInstructionAvailable (judgmentUnsatisfied applicablePeriodExpired proofOfNotificationProduced : Prop) : Prop :=
  judgmentUnsatisfied ∧ applicablePeriodExpired ∧ proofOfNotificationProduced

/-- C-27.1, s. 1117: Formal signature, seal and addressee of notice. -/
def CodeMunicipalExecutionNoticeAuthenticationSatisfied (clerkSigned sealedWithCourtSeal addressedToClerkOfRelevantDistrict : Prop) : Prop :=
  clerkSigned ∧ sealedWithCourtSeal ∧ addressedToClerkOfRelevantDistrict

/-- C-27.1, s. 1118: Clerk has free access to specified local records. -/
def CodeMunicipalExecutionClerkRecordsAccessAvailable (recordsAtMunicipalityWhereMoneyMustBeLevied : Prop) : Prop :=
  recordsAtMunicipalityWhereMoneyMustBeLevied

/-- C-27.1, s. 1119: Clerk takes required documents for execution. -/
def CodeMunicipalExecutionClerkMustTakeRequiredRecords (valuationRollOrDocument neededForExecutingJudgmentAndCourtOrders : Prop) : Prop :=
  valuationRollOrDocument ∧ neededForExecutingJudgmentAndCourtOrders

/-- C-27.1, s. 1120: Trigger for substitute collection basis when rolls cannot be obtained or are absent. -/
def CodeMunicipalExecutionAlternativeValuationTrigger (necessaryValuationRollUnavailableOrAbsent : Prop) : Prop :=
  necessaryValuationRollUnavailableOrAbsent

/-- C-27.1, s. 1121: Special-roll default sale has statutory ordinary tax-sale effects. -/
def CodeMunicipalExecutionSaleHasOrdinaryTaxSaleEffects (clerkSaleOrAdjudication defaultInSpecialRollPayment : Prop) : Prop :=
  clerkSaleOrAdjudication ∧ defaultInSpecialRollPayment

/-- C-27.1, s. 1122: Issuing court judge determines clerk costs in discretion. -/
def CodeMunicipalExecutionClerkCostsTaxedByIssuingJudge (clerkFeeCostOrDisbursement judgeOfIssuingCourt : Prop) : Prop :=
  clerkFeeCostOrDisbursement ∧ judgeOfIssuingCourt

/-- C-27.1, s. 1123: Return documents and special roll copy at end of execution. -/
def CodeMunicipalExecutionRecordReturnDutyApplies (specialRollCopyOrRecordTakenInPossession executionCompleted : Prop) : Prop :=
  specialRollCopyOrRecordTakenInPossession ∧ executionCompleted

/-- C-27.1, s. 1124: Arrears belong to municipality for which levied. -/
def CodeMunicipalSpecialRollArrearsBelongToMunicipality (arrearsUnderSpecialRollOrApportionment municipalityOnWhoseBehalfLevied : Prop) : Prop :=
  arrearsUnderSpecialRollOrApportionment ∧ municipalityOnWhoseBehalfLevied

/-- C-27.1, s. 1125: Ordinary seizure and execution under Code of Civil Procedure. -/
def CodeMunicipalOwnNamePropertyOrdinarySeizureAvailable (moneyJudgmentAgainstMunicipality propertyHeldInItsOwnName : Prop) : Prop :=
  moneyJudgmentAgainstMunicipality ∧ propertyHeldInItsOwnName

/-- C-27.1, s. 1126: Clerk may obtain court order to facilitate execution. -/
def CodeMunicipalExecutionAssistanceOrderAvailable (orderWouldFacilitateAndEnsureCompleteExecutionOfFiledNotice : Prop) : Prop :=
  orderWouldFacilitateAndEnsureCompleteExecutionOfFiledNotice

/-- C-27.1, s. 1127: Regional county clerk-treasurer may not sell on same-day conflict. -/
def CodeMunicipalSameDaySaleBarsRegionalCountySale (sameImmovable advertisedForSaleByBothClerks sameSaleDay : Prop) : Prop :=
  sameImmovable ∧ advertisedForSaleByBothClerks ∧ sameSaleDay

/-- C-27.1, s. 1127.1: Exclusion for covered accident unless municipal negligence or fault established as cause. -/
def CodeMunicipalSnowIceLiabilityExclusionApplies (accidentOnCoveredPlace dueToSnowOrIce municipalFaultCausationEstablished : Prop) : Prop :=
  accidentOnCoveredPlace ∧ dueToSnowOrIce ∧ ¬ municipalFaultCausationEstablished

/-- C-27.1, s. 1127.2: No municipal liability for damage caused by object on covered surface. -/
def CodeMunicipalRoadObjectDamageLiabilityBar (damageCausedByObjectOnRoadwayWalkwayOrBikeway : Prop) : Prop :=
  damageCausedByObjectOnRoadwayWalkwayOrBikeway

/-- C-27.1, s. 1127.3: No municipal liability for stated absence of boundary fence. -/
def CodeMunicipalNoFenceDamageLiabilityBar (damageFromAbsenceOfFenceAtCoveredRightOfWayBoundary : Prop) : Prop :=
  damageFromAbsenceOfFenceAtCoveredRightOfWayBoundary

/-- C-27.1, s. 1127.4: Exclusion for entrusted builder or contractor fault during work. -/
def CodeMunicipalEntrustedWorksContractorFaultBar (damageDueToEntrustedBuilderOrContractorFault duringCoveredWork : Prop) : Prop :=
  damageDueToEntrustedBuilderOrContractorFault ∧ duringCoveredWork

/-- C-27.1, s. 1127.5: No narrowing of article 1127.1 by the three following exclusions. -/
def CodeMunicipalSnowIceExonerationNotReduced (purportedLimitationFrom1127Point2Through1127Point4 : Prop) : Prop :=
  purportedLimitationFrom1127Point2Through1127Point4

/-- C-27.1, s. 1132: Three territorial routes to additional historic county powers. -/
def CodeSpecialLocalMunicipalityHistoricCountyPowersApply (territoryOnIleAuxCoudres territoryOnIleAuxGrues territoryInHistoricSaguenayCountyEastOfBetsiamites : Prop) : Prop :=
  territoryOnIleAuxCoudres ∨ territoryOnIleAuxGrues ∨ territoryInHistoricSaguenayCountyEastOfBetsiamites

/-- C-27.1, s. 1132.1: Covered municipality has regional county powers for immovable tax sales. -/
def CodeNorthShoreReorganizedMunicipalityTaxSalePowersApply (localMunicipalityConstitutedUnder1988Chapter55 : Prop) : Prop :=
  localMunicipalityConstitutedUnder1988Chapter55

/-- C-27.1, s. 1133: Government exemption from provisions of title on petition by letters patent. -/
def CodeSpecialMunicipalityExemptionAvailableByLettersPatent (municipalityCoveredByTitle petitionSubmitted : Prop) : Prop :=
  municipalityCoveredByTitle ∧ petitionSubmitted

end QuebecLaw.MunicipalCode.Provisions1531To1575
