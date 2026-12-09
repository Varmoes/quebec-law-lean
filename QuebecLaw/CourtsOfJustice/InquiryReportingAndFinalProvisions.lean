namespace QuebecLaw.CourtsOfJustice.InquiryReportingAndFinalProvisions

/-- T-16, s. 275. The power to adopt inquiry rules belongs to the committee. -/
def inquiryRulesMayBeAdopted (adoptedByCommittee forInquiryConduct : Prop) : Prop :=
  adoptedByCommittee ∧ forInquiryConduct

def inquiryOrderRequired (committeeOrMember necessaryForDuties basedOnCivilProcedure : Prop) :
    Prop :=
  committeeOrMember ∧ necessaryForDuties ∧ basedOnCivilProcedure

/-- T-16, s. 276. The council’s discretionary suspension is limited to the inquiry. -/
def interimSuspensionAuthorized (councilActing inquiryPendingForJudge : Prop) : Prop :=
  councilActing ∧ inquiryPendingForJudge

/-- T-16, s. 277. Add the inquiry record for a referral recommendation. -/
def inquiryReportDelivered (reportAndRecommendationsToCouncil reportToMinister
    referralRecommended recordCopyToMinister : Prop) : Prop :=
  reportAndRecommendationsToCouncil ∧ reportToMinister ∧
    (referralRecommended → recordCopyToMinister)

/-- T-16, s. 278. The notice of an unfounded complaint is reasoned. -/
def unfoundedComplaintNotice (judgeNotified ministerNotified complainantNotified givesReasons :
    Prop) : Prop :=
  judgeNotified ∧ ministerNotified ∧ complainantNotified ∧ givesReasons

inductive FoundedComplaintOutcome where
  | reprimand
  | recommendCourtApplication

/-- T-16, s. 279. A referral recommendation carries a thirty-day suspension. -/
def suspensionDaysForOutcome : FoundedComplaintOutcome → Option Nat
  | .reprimand => none
  | .recommendCourtApplication => some 30

/-- T-16, s. 280. An actual application under s. 95 or s. 167 triggers suspension. -/
def courtApplicationSuspends (qualifyingMinisterialApplication courtReported : Prop) : Prop :=
  qualifyingMinisterialApplication ∧ ¬ courtReported

/-- T-16, s. 281. The council may retain an advocate or other expert to assist the inquiry. -/
def mayRetainInquiryExpert (retainedByCouncil advocateOrExpert assistsCommittee : Prop) : Prop :=
  retainedByCouncil ∧ advocateOrExpert ∧ assistsCommittee

/-- T-16, s. 281.1. Fiscal year-end as a month and day. -/
def councilFiscalYearEnd : Nat × Nat := (3, 31)

/-- T-16, s. 281.2. Annual estimates are for the ensuing fiscal year. -/
def annualEstimatesSubmitted (nextYearEstimates sentByChair sentToCouncil copiedToMinister :
    Prop) : Prop :=
  nextYearEstimates ∧ sentByChair ∧ sentToCouncil ∧ copiedToMinister

/-- T-16, s. 281.3. Both the annual rule and government orders require an audit. -/
def councilAuditRequired (annualAuditDue governmentOrdered : Prop) : Prop :=
  annualAuditDue ∨ governmentOrdered

structure AnnualCouncilReport where
  publishedOnCouncilWebsite : Prop
  trainingAndDevelopmentWithList : Prop
  judicialEthics : Prop
  complaintProcessingWithCounts : Prop
  judgesSubjectToComplaintsCount : Prop
  spendingDetailedByFunction : Prop

/-- T-16, s. 281.4. Required publication and principal content. -/
def councilReportMeetsContent (facts : AnnualCouncilReport) : Prop :=
  facts.publishedOnCouncilWebsite ∧ facts.trainingAndDevelopmentWithList ∧
    facts.judicialEthics ∧ facts.complaintProcessingWithCounts ∧
    facts.judgesSubjectToComplaintsCount ∧ facts.spendingDetailedByFunction

inductive CouncilFundingSource where
  | annualAssemblyAppropriations
  | consolidatedRevenueFund
  deriving DecidableEq

/-- T-16, s. 282. Judicial ethics expenses under Chapter III, Divisions III and IV. -/
def councilFundingSource (ethicsDivisionsThreeOrFour : Bool) : CouncilFundingSource :=
  if ethicsDivisionsThreeOrFour then .consolidatedRevenueFund else .annualAssemblyAppropriations

/-- T-16, s. 282.0.1. Responsibility in the respective portfolio for covered court premises. -/
def ministerResponsibleForCourtSecurity (coveredCourtPremises inMinisterPortfolio : Prop) : Prop :=
  coveredCourtPremises ∧ inMinisterPortfolio

/-- T-16, s. 282.0.2. Possession prohibition on already classified legal facts. -/
def statutoryPossessionProhibited (coveredPremises classifiedProhibitedPossession
    statutoryExceptionApplies : Prop) : Prop :=
  coveredPremises ∧ classifiedProhibitedPossession ∧ ¬ statutoryExceptionApplies

/-- T-16, s. 282.0.3. Duty concerning legally applicable screening. -/
def obligationToSubmit (coveredPremises screeningLegallyApplies : Prop) : Prop :=
  coveredPremises ∧ screeningLegallyApplies

/-- T-16, s. 282.0.4. Refusal when the duty applies bars admission. -/
def refusalBarsAdmission (submissionRequired refused : Prop) : Prop :=
  submissionRequired ∧ refused

def refusalMayResultInEjection (immediateDepartureRequired refusedToLeave : Prop) : Prop :=
  immediateDepartureRequired ∧ refusedToLeave

/-- T-16, s. 282.0.5. Consultation requirements governing ministerial decisions. -/
def consultationCompleted (chiefJusticesOrJudgesConsulted professionalOrdersAffected
    relevantProfessionalOrdersConsulted : Prop) : Prop :=
  chiefJusticesOrJudgesConsulted ∧
    (professionalOrdersAffected → relevantProfessionalOrdersConsulted)

/-- T-16, s. 282.0.6. Threshold governing authorized in-premises re-screening. -/
def interiorScreeningGrounds (reasonableSuspicionOfSafetyRisk
    reasonableSuspicionOfProhibitedPossession : Prop) : Prop :=
  reasonableSuspicionOfSafetyRisk ∨ reasonableSuspicionOfProhibitedPossession

/-- T-16, s. 282.0.7. Scope for site-specific variation under the statute. -/
def permitsSiteSpecificScreening (coveredCourtPremises lawfulMeasures : Prop) : Prop :=
  coveredCourtPremises ∧ lawfulMeasures

/-- T-16, s. 282.0.8. Distinct authorization for conducting or assisting with screening. -/
def screeningStaffAuthorized (peaceOfficerConducts guardAssists assistanceAuthorized : Prop) :
    Prop :=
  peaceOfficerConducts ∧ (guardAssists → assistanceAuthorized)

/-- T-16, s. 282.0.9. A designated exemption must be verified and currently applicable. -/
def exceptionLegallyEstablished (identityAndStatusProved lawfulExceptionApplies : Prop) : Prop :=
  identityAndStatusProved ∧ lawfulExceptionApplies

/-- T-16, s. 282.0.10. Scope of joint regulation of statutory access arrangements. -/
def jointAccessRegulationAuthorized (madeJointly prescribesAccessConditions : Prop) : Prop :=
  madeJointly ∧ prescribesAccessConditions

/-- T-16, s. 282.0.11. An entry exemption leaves lawful interior screening applicable. -/
theorem entryExemptionDoesNotDisplaceInteriorGrounds (entryExemption safety possession : Prop)
    (facts : entryExemption ∧ interiorScreeningGrounds safety possession) :
    interiorScreeningGrounds safety possession :=
  facts.2

/-- T-16, s. 282.0.12. Required public notice and its consequences. -/
def securityNoticeCompliant (prominent describesProhibitionsAndScreening explainsRefusal
    explainsIndependentAttendanceDuty : Prop) : Prop :=
  prominent ∧ describesProhibitionsAndScreening ∧ explainsRefusal ∧
    explainsIndependentAttendanceDuty

/-- T-16, s. 282.0.13. Judicial access protected by this Part. -/
def judicialAccessPreserved (judgeOfCourt subjectPremises : Prop) : Prop :=
  judgeOfCourt ∧ subjectPremises

inductive AdministeringMinister where
  | justice

/-- T-16, s. 282.1. Minister responsible for administering the Act. -/
def administeringMinister : AdministeringMinister := .justice

end QuebecLaw.CourtsOfJustice.InquiryReportingAndFinalProvisions
