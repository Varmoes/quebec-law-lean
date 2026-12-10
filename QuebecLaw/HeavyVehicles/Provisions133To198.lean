namespace QuebecLaw.HeavyVehicles.Provisions133To198

/-- P-30.3 s. 173. Historical certification exemption. -/
def experimentalMaintenanceProgramCertificationExempt
    (experimentalProgram saaqCertifiedBeforeDec24_1998 : Prop) : Prop :=
  experimentalProgram ∧ saaqCertifiedBeforeDec24_1998

/-- P-30.3 s. 174. Historical notice of April 1, 1999 registration and rating while unchanged. -/
def historicalSatisfactoryRegistrationNoticeRequired
    (informationSufficientInCommissionsOpinion supportsSatisfactoryRating : Prop) : Prop :=
  informationSufficientInCommissionsOpinion ∧ supportsSatisfactoryRating

/-- P-30.3 s. 175. Thirty-day compliance condition on registration under section 174.. -/
def historicalRegistrationNoticeFollowUpComplies
    (daysSinceNotice : Nat) (feesPaid requiredSection7InformationSent : Prop) : Prop :=
  daysSinceNotice ≤ 30 ∧ feesPaid ∧ requiredSection7InformationSent

/-- P-30.3 s. 176. Permissive evidentiary source for historic rating.. -/
def historicCarrierDemeritFileMayBeConsidered
    (usedForSection174 informationUnderListedDemeritRegulation : Prop) : Prop :=
  usedForSection174 ∧ informationUnderListedDemeritRegulation

/-- P-30.3 s. 177. Continues qualifying pre-existing regulations until stated event.. -/
def preexistingTransportRegulationContinues
    (underAmendedOrReplacedHighwaySafetyCodeOrTransportActProvision
      subsequentlyReplacedAmendedOrRepealed : Prop) : Prop :=
  underAmendedOrReplacedHighwaySafetyCodeOrTransportActProvision ∧ ¬ subsequentlyReplacedAmendedOrRepealed

/-- P-30.3 s. 178. Limited exception to R-18.1 section 8.. -/
def ordinaryDraftRegulationPublicationRequirementDisapplied
    (firstRegulationUnderListedP303Provisions
      newHighwaySafetyCodeOrTransportActProvisionEnactedByAct : Prop) : Prop :=
  firstRegulationUnderListedP303Provisions ∨ newHighwaySafetyCodeOrTransportActProvisionEnactedByAct

/-- P-30.3 s. 179. Default preservation subject to later order. -/
def historicalFormerTruckTransportPrivilegeCore
    (qualifyingStatusAtJuly21_1998 privilegeCoveredBySection179
      governmentOrderProhibitsOrImposesConditions : Prop) : Prop :=
  qualifyingStatusAtJuly21_1998 ∧ privilegeCoveredBySection179 ∧ ¬
    governmentOrderProhibitsOrImposesConditions

/-- P-30.3 s. 180. Continues listed regulation parts until replacement and preserves Transport Act penalty cross-reference.. -/
def historicalTruckingRegulationContinues
    (ruleInSections19Through30OrScheduleII replacedUnderTransportAct5n : Prop) : Prop :=
  ruleInSections19Through30OrScheduleII ∧ ¬ replacedUnderTransportAct5n

/-- P-30.3 s. 181. Historical government report and Assembly tabling. -/
def heavyVehicleImplementationReportTimely
    (reportToGovernmentByJune20_2001 : Prop) (daysFromApplicableTablingTrigger : Nat) : Prop :=
  reportToGovernmentByJune20_2001 ∧ daysFromApplicableTablingTrigger ≤ 15

/-- P-30.3 s. 182. Responsible Minister.. -/
def heavyVehicleActAdministrationAssigned (ministerOfTransport : Prop) : Prop :=
  ministerOfTransport

/-- P-30.3 s. 174. The other notice branch invites application or attendance. -/
def historicalRegistrationApplicationOrMeetingNoticeRequired
    (informationInsufficient wouldRefuseOrDisqualify : Prop) : Prop :=
  informationInsufficient ∨ wouldRefuseOrDisqualify

end QuebecLaw.HeavyVehicles.Provisions133To198
