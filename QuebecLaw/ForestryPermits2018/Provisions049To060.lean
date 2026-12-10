import QuebecLaw.ForestryPermits2018.Provisions013To024

namespace QuebecLaw.ForestryPermits2018.Provisions049To060

open QuebecLaw.ForestryPermits2018.Provisions013To024 (OriginalEditionContext)

/-- Section 49. Scope fields and dues are checked to the extent applicable. -/
def permitRequiredContents (context : OriginalEditionContext)
    (identityAndTerm holderDetails activityAndHarvestDetails conditions
      scalingRequired duesAmountStated : Prop) : Prop :=
  context.applies ∧ identityAndTerm ∧ holderDetails ∧ activityAndHarvestDetails ∧ conditions ∧
    (¬ scalingRequired → duesAmountStated)

/-- Section 50. Ordinary payment triggers, subject to a special agreement. -/
def permitDuesDueUnderOrdinaryRule (context : OriginalEditionContext)
    (scalingRequired issued assessedVolumesBasis billingOrPermitPaymentDateReached : Prop)
    (specialPaymentAgreement : Bool) : Prop :=
  context.applies ∧ specialPaymentAgreement = false ∧
    ((¬ scalingRequired ∧ issued ∧ assessedVolumesBasis) ∨
      (scalingRequired ∧ billingOrPermitPaymentDateReached))

/-- Section 50. Dues paid in the no-scaling branch are non-refundable. -/
def unscaledDuesNonRefundable (context : OriginalEditionContext) (scalingRequired : Bool) : Prop :=
  context.applies ∧ scalingRequired = false

inductive Modification
  | location
  | area
  | harvestVolumeQuantityOrSpecies
  | plannedPeriod
  | permitConditions

/-- Section 51. For the harvest branch, the application must seek an increase
    in the initially authorized volume or quantity. -/
def permitModificationWithinScope (context : OriginalEditionContext)
    (issuedUnderChapter requestsVolumeOrQuantityIncrease : Prop) (modification : Modification) : Prop :=
  context.applies ∧ issuedUnderChapter ∧
    match modification with
    | .harvestVolumeQuantityOrSpecies => requestsVolumeOrQuantityIncrease
    | _ => True

/-- Section 52. A covered harvest change requires the additional assessment. -/
def writtenModificationApplicationComplete (context : OriginalEditionContext)
    (writtenToMinister identificationAndPermitDetails modificationDescribed
      modifiesHarvestVolumeQuantityOrSpecies assessmentAttached : Prop) : Prop :=
  context.applies ∧ writtenToMinister ∧ identificationAndPermitDetails ∧ modificationDescribed ∧
    (modifiesHarvestVolumeQuantityOrSpecies → assessmentAttached)

/-- Section 53. Payment concerns dues payable at the time of application. -/
def modificationDuesGate (context : OriginalEditionContext) (allDuesPayableOnApplicationPaid : Prop) : Prop :=
  context.applies ∧ allDuesPayableOnApplicationPaid

/-- Section 54. Renewal may only complete work already permitted. -/
def renewalEligibility (context : OriginalEditionContext)
    (permitUnderChapter duesPaid permitAndLegalConditionsObservance forCompletionOfAuthorizedWork : Prop) : Prop :=
  context.applies ∧ permitUnderChapter ∧ duesPaid ∧ permitAndLegalConditionsObservance ∧
    forCompletionOfAuthorizedWork

/-- Section 55. Written renewal application with the applicable details. -/
def writtenRenewalApplicationComplete (context : OriginalEditionContext)
    (writtenToMinister permitNumberAndActivity applicantIdentityAndAuthorityDetails : Prop) : Prop :=
  context.applies ∧ writtenToMinister ∧ permitNumberAndActivity ∧ applicantIdentityAndAuthorityDetails

/-- Section 56. Public interest can justify new conditions on renewal. -/
def mayAddRenewalConditions (context : OriginalEditionContext) (publicInterestWarrants : Prop) : Prop :=
  context.applies ∧ publicInterestWarrants

/-- Section 57 refers to the fine prescribed by A-18.1, s. 244, para. 3. -/
def section57OffenceScope (context : OriginalEditionContext) (sectionNumber : Nat)
    (paragraph : Nat) : Prop :=
  context.applies ∧
    ((20 ≤ sectionNumber ∧ sectionNumber ≤ 23) ∨
      (sectionNumber = 24 ∧ ((1 ≤ paragraph ∧ paragraph ≤ 3) ∨
        (5 ≤ paragraph ∧ paragraph ≤ 10))))

/-- Section 58 supplies a temporary reading through 31 December 2022.
    Eligibility of the original edition is still an independent finding. -/
def temporarySection24ReadingApplies (context : OriginalEditionContext) : Prop :=
  context.applies ∧ context.date ≤ 20221231

/-- Section 59 identifies both replaced regulations. -/
def originalOrderReplaces (chapter : String) (regulationNumber : Nat) : Prop :=
  chapter = "A-18.1" ∧ (regulationNumber = 2 ∨ regulationNumber = 11)

inductive CommencementProvision
  | section45Paragraph3
  | section46Paragraph3
  | section47SecondParagraphSubparagraph4
  | ordinarilyCommencing

/-- Section 60. O.C. 1255-2018 brought former H-4.2, s. 211 into force on
    20 September 2018. Other provisions ordinarily commence 16 August 2018. -/
def originalCommencementDate : CommencementProvision → Nat
  | .section45Paragraph3
  | .section46Paragraph3
  | .section47SecondParagraphSubparagraph4 => 20180920
  | .ordinarilyCommencing => 20180816

def originalProvisionApplies (context : OriginalEditionContext)
    (provision : CommencementProvision) : Prop :=
  context.verifiedOriginalEdition ∧ originalCommencementDate provision ≤ context.date

end QuebecLaw.ForestryPermits2018.Provisions049To060
