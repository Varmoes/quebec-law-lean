namespace QuebecLaw.HealthInsurance.HearingAidTariff

/-- Verify the regulation and incorporated schedule version applicable to the service. -/
structure Applicability where
  verifiedArchivedApplicability : Prop

/-- A-29, r. 8, s. 1. The tariff applies to hearing devices and insured
services listed in the incorporated Schedule I, complementing A-29, r. 2. -/
def tariffApplies (law : Applicability)
    (hearingDeviceOrInsuredService listedInScheduleI : Prop) : Prop :=
  law.verifiedArchivedApplicability ∧ hearingDeviceOrInsuredService ∧ listedInScheduleI

inductive Edition where
  | french
  | english
  deriving DecidableEq

/-- The publisher's archived Schedule I external link in each edition. -/
def scheduleIExternalSource : Edition → String
  | .french => "https://www.ramq.gouv.qc.ca/fr/media/35061"
  | .english => "https://www.ramq.gouv.qc.ca/en/media/35061"

end QuebecLaw.HealthInsurance.HearingAidTariff
