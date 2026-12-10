import Std.Internal.Rat

namespace QuebecLaw.QuebecPensionPlan.PhasedRetirement

open Std.Internal (Rat)

/-- Verification of the archived regulation's application to the facts and relevant date. -/
structure Context where
  archivedRegulationApplies : Prop

inductive EmployerRule
  | frenchArchive
  | englishArchive

/-- An edition-specific model requires verification of the employer criterion that applies. -/
structure AgreementEligibilityContext extends Context where
  applicableEmployerRule : EmployerRule → Prop

/-- Section 1, paragraphs 1 and 3. Annual tax filings and the two remuneration floors. -/
def commonEligibility (quebecResident annualTaxReturnsFiled : Prop)
    (reducedTimePay deemedPay basicExemption : Rat) : Prop :=
  quebecResident ∧ annualTaxReturnsFiled ∧ basicExemption ≤ reducedTimePay ∧
    (reducedTimePay + deemedPay) * 2 ≤ reducedTimePay * 5

/-- Section 1, paragraph 2, as encoded in each archived edition. -/
def employerCondition (rule : EmployerRule) (sameEmployer newEmployerConsents : Prop) : Prop :=
  match rule with
  | .frenchArchive => sameEmployer ∨ newEmployerConsents
  | .englishArchive => sameEmployer

/-- Section 1. Eligibility conditions for a section 195.1 agreement in a verified edition. -/
def agreementEligibility (context : AgreementEligibilityContext) (rule : EmployerRule)
    (quebecResident annualTaxReturnsFiled sameEmployer newEmployerConsents : Prop)
    (reducedTimePay deemedPay basicExemption : Rat) : Prop :=
  context.archivedRegulationApplies ∧ context.applicableEmployerRule rule ∧
    commonEligibility quebecResident annualTaxReturnsFiled reducedTimePay deemedPay basicExemption ∧
    employerCondition rule sameEmployer newEmployerConsents

/-- Section 2. Required records represented as presence predicates without storing personal data. -/
structure AgreementFields where
  employeeName : Prop
  employeeAddress : Prop
  employeeBirthDate : Prop
  employeeSocialInsuranceNumber : Prop
  employerName : Prop
  employerAddress : Prop
  employerTaxNumber : Prop
  employeePayPeriod : Prop
  regularHoursEachPeriod : Prop
  reducedTimePayEachPeriod : Prop
  deemedPayEachPeriod : Prop
  hoursReducedEachPeriod : Prop
  agreementStartDate : Prop
  agreementEndDate : Prop

def agreementContainsRequiredFields (context : Context) (fields : AgreementFields) : Prop :=
  context.archivedRegulationApplies ∧
    fields.employeeName ∧ fields.employeeAddress ∧ fields.employeeBirthDate ∧
    fields.employeeSocialInsuranceNumber ∧ fields.employerName ∧ fields.employerAddress ∧
    fields.employerTaxNumber ∧ fields.employeePayPeriod ∧ fields.regularHoursEachPeriod ∧
    fields.reducedTimePayEachPeriod ∧ fields.deemedPayEachPeriod ∧ fields.hoursReducedEachPeriod ∧
    fields.agreementStartDate ∧ fields.agreementEndDate

/-- Section 3. A change in conditions or agreement information triggers a notice duty. -/
def noticeRequired (context : Context) (section1ConditionsChanged section2InformationChanged : Prop) :
    Prop :=
  context.archivedRegulationApplies ∧ (section1ConditionsChanged ∨ section2InformationChanged)

/-- Section 3. Either the employer or the employee can provide the notice. -/
def noticeDutyDischarged (employeeNotified employerNotified : Prop) : Prop :=
  employeeNotified ∨ employerNotified

/-- Section 4. Automatic termination at the start of the next sequential pay period. -/
def agreementTerminatesIn (context : Context)
    (section1ConditionFailed deemedPayChanged becameDisabilityOrRetirementPensionBeneficiary : Prop)
    (eventPayPeriod terminationPayPeriod : Nat) : Prop :=
  context.archivedRegulationApplies ∧
    (section1ConditionFailed ∨ deemedPayChanged ∨ becameDisabilityOrRetirementPensionBeneficiary) ∧
    terminationPayPeriod = eventPayPeriod + 1

end QuebecLaw.QuebecPensionPlan.PhasedRetirement
