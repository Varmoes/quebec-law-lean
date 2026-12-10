import Std.Internal.Rat
import QuebecLaw.ManagementPersonnelPension.Schedules

namespace QuebecLaw.ManagementPersonnelPension.SupplementaryBenefitsRegulation

/-- Section 0.1. Selected requirements for a supplementary-plan statement. -/
def statementRequest
    (verifiedRegulationApplies designatedEmployee signedByEmployeeOrFormerEmployee
      signedBySpouse requiredInformationAndDocuments : Prop) : Prop :=
  verifiedRegulationApplies ∧ designatedEmployee ∧ signedByEmployeeOrFormerEmployee ∧
    signedBySpouse ∧ requiredInformationAndDocuments

/-- Section 1. Distribution-of-benefits weighting, with actuarial values supplied. -/
def actuarialValue (maleValue femaleValue : Std.Internal.Rat) : Std.Internal.Rat :=
  (2 / 5) * maleValue + (3 / 5) * femaleValue

/-- Section 2. Selects the basis-point rate at the assessment date.
    The dates must be validated before calling this lookup. -/
def assessmentRate (assessmentDate : Nat) : Option Int :=
  if assessmentDate < 20020701 then some 534 else Schedules.externalIndexRateOn assessmentDate

/-- Section 2.1. Selected civil-union statement documentation. -/
def civilUnionStatementDocuments
    (verifiedRegulationApplies requiredInformation certificate notarialConfirmation
      jointDeclarationAndNotarizedContract annulmentOrDissolutionApplication : Prop) : Prop :=
  verifiedRegulationApplies ∧ requiredInformation ∧ certificate ∧
    (notarialConfirmation ∨ jointDeclarationAndNotarizedContract ∨ annulmentOrDissolutionApplication)

/-- Section 2.2. The adaptation expands the qualifying period to a civil union. -/
def relationshipPeriodCovered
    (verifiedRegulationApplies stipulatedDecreeReference marriagePeriod civilUnionPeriod : Prop) :
    Prop :=
  verifiedRegulationApplies ∧ stipulatedDecreeReference ∧ (marriagePeriod ∨ civilUnionPeriod)

/-- Section 2.3(1). Alternative documentation for a civil-union payment application. -/
def civilUnionPaymentDocuments
    (verifiedRegulationApplies judgmentOfAnnulmentOrDissolution
      jointDeclarationAndNotarizedContract : Prop) : Prop :=
  verifiedRegulationApplies ∧
    (judgmentOfAnnulmentOrDissolution ∨ jointDeclarationAndNotarizedContract)

/-- Section 3. The first paragraph uses the assessment method and assumptions. -/
def pensionValuedAtAssessment
    (verifiedRegulationApplies assessedAtRelevantDate sameMethod sameAssumptions : Prop) : Prop :=
  verifiedRegulationApplies ∧ assessedAtRelevantDate ∧ sameMethod ∧ sameAssumptions

/-- Section 4. Schedule I section 5 is saved in the first-paragraph section 3 case. -/
def decreeSection5RemainsApplicable
    (verifiedRegulationApplies situationUnderFirstParagraphOfSection3 : Prop) : Prop :=
  verifiedRegulationApplies ∧ situationUnderFirstParagraphOfSection3

end QuebecLaw.ManagementPersonnelPension.SupplementaryBenefitsRegulation
