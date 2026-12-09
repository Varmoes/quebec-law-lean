namespace QuebecLaw.ProfessionalCode.OrderContributionAndHistoricalDirectorAllowances

/-- C-26, r. 5, s. 1. The contribution is in Canadian cents. -/
def contributionCents (fiscalYearStart fiscalYearEnd : Nat) : Option Nat :=
  if fiscalYearStart = 2026 ∧ fiscalYearEnd = 2027 then some 3760 else none

/-- The order setting historical director allowances was implicitly replaced
effective January 1, 2012. The archive's section date is later than that
replacement. The governing text must be verified independently. -/
def historicalAllowanceApplies (versionVerified : Prop) (date : Nat) : Prop :=
  versionVerified ∧ date < 20120101

inductive CoveredMeeting where
  | orderBoard
  | executiveCommittee
  | orderGeneralMeeting
  | officeConvocation
  deriving DecidableEq, Repr

/-- C-26, r. 1, s. 1. In-person rate for an eligible appointed director.
The caller supplies the meeting duration in minutes. -/
def meetingRateCents (minutes : Nat) : Nat :=
  if minutes ≤ 210 then 5000 else 10000

def attendanceAllowanceApplies (date : Nat) (meeting : Option CoveredMeeting)
    (historicalVersionVerified officeAppointedDirector attendedMeeting : Prop) : Prop :=
  historicalAllowanceApplies historicalVersionVerified date ∧
    officeAppointedDirector ∧ attendedMeeting ∧ meeting.isSome = true

/-- Section 2 uses the first-hour rate plus the additional-hour rate up to
the cap. Confirm chargeable additional hours separately. -/
def telephoneRateCents (chargeableAdditionalHours : Nat) : Nat :=
  min 5000 (1500 + 1500 * chargeableAdditionalHours)

structure AttendanceCertificate where
  directorSigned : Prop
  secretaryOrDelegateSigned : Prop
  natureDateAndLocationRecorded : Prop
  participationTimeRecorded : Prop

/-- Section 3. Evidence presented to the Office for payment. -/
def AttendanceCertificate.conforms (certificate : AttendanceCertificate) : Prop :=
  certificate.directorSigned ∧ certificate.secretaryOrDelegateSigned ∧
    certificate.natureDateAndLocationRecorded ∧ certificate.participationTimeRecorded

/-- Sections 4–5. Reimbursement depends on the referenced fee-engaged
travel rules and on advance authorization outside Québec. -/
def travelReimbursementApplies (meetsReferencedTravelRules outsideQuebec
    priorOfficePresidentAuthorization : Prop) : Prop :=
  meetsReferencedTravelRules ∧ (outsideQuebec → priorOfficePresidentAuthorization)

end QuebecLaw.ProfessionalCode.OrderContributionAndHistoricalDirectorAllowances
