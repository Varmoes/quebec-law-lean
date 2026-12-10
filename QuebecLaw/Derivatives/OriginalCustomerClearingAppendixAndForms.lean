namespace QuebecLaw.Derivatives.OriginalCustomerClearingAppendixAndForms

inductive Jurisdiction where
  | europeanUnion
  | unitedStates
  deriving DecidableEq

inductive RegulatedRole where
  | clearingIntermediary
  | regulatedClearingAgency
  deriving DecidableEq

inductive ForeignInstrument where
  | eu648_2012AsAmendedBy600_2014
  | eu149_2013
  | directive2004_39
  | eu153_2013AsAmendedBy822_2016
  | cfr17Part (part : Nat)
  deriving DecidableEq

def originalForeignInstruments : RegulatedRole → Jurisdiction → List ForeignInstrument
  | .clearingIntermediary, .europeanUnion =>
    [.eu648_2012AsAmendedBy600_2014, .eu149_2013, .directive2004_39]
  | .regulatedClearingAgency, .europeanUnion =>
    [.eu648_2012AsAmendedBy600_2014, .eu149_2013, .eu153_2013AsAmendedBy822_2016, .directive2004_39]
  | .clearingIntermediary, .unitedStates =>
    [.cfr17Part 1, .cfr17Part 3, .cfr17Part 22, .cfr17Part 190]
  | .regulatedClearingAgency, .unitedStates =>
    [.cfr17Part 1, .cfr17Part 22, .cfr17Part 39, .cfr17Part 40, .cfr17Part 45, .cfr17Part 190]

inductive Provision where
  | section (number : Nat)
  | subsection (sectionNumber subsectionNumber : Nat)
  deriving DecidableEq

def provisionsRetained : RegulatedRole → Jurisdiction → List Provision
  | .clearingIntermediary, .europeanUnion =>
    [.subsection 6 2, .subsection 6 3, .section 12, .section 25, .section 26]
  | .clearingIntermediary, .unitedStates =>
    [.section 12, .section 25, .section 26]
  | .regulatedClearingAgency, .europeanUnion =>
    [.section 28, .subsection 32 2, .subsection 32 3, .section 36, .section 43, .section 44]
  | .regulatedClearingAgency, .unitedStates =>
    [.section 36, .section 43, .section 44]

inductive ReportForm where
  | directIntermediary
  | indirectIntermediary
  | regulatedClearingAgency
  deriving DecidableEq

def reportingProvision : ReportForm → Provision
  | .directIntermediary => .subsection 25 1
  | .indirectIntermediary => .subsection 25 2
  | .regulatedClearingAgency => .section 43

inductive FilingType where
  | initial
  | amendment
  deriving DecidableEq

def expectedFilingType (correctsOrReplacesFormForSamePeriod : Bool) : FilingType :=
  if correctsOrReplacesFormForSamePeriod then .amendment else .initial

def reportingHeaderSufficient (marked : FilingType) (correctsOrReplacesFormForSamePeriod
    periodIsCalendarMonth : Bool) (businessDaysAfterPeriodEnd : Nat) : Bool :=
  marked == expectedFilingType correctsOrReplacesFormForSamePeriod &&
    periodIsCalendarMonth && businessDaysAfterPeriodEnd <= 10

def filerIdentificationSufficient (leiAvailable leiProvided fullLegalNameProvided
    fullHeadOfficeAddressProvided : Bool) : Bool :=
  if leiAvailable then leiProvided else fullLegalNameProvided && fullHeadOfficeAddressProvided

inductive TableContent where
  | aggregateCustomerCollateralIncludingCount
  | valuesByPostingIndirectIntermediary
  | permittedDepositoriesByLocation
  | valuesByReceivingClearingAgency
  | valuesByReceivingDirectIntermediary
  | valuesByPostingDirectIntermediary
  deriving DecidableEq

structure CollateralActivity where
  receivedFromCustomer : Bool
  receivedFromIndirectIntermediary : Bool
  heldByOrForFiler : Bool
  postedWithRegulatedClearingAgency : Bool
  postedWithDirectIntermediary : Bool
  receivedFromDirectIntermediary : Bool

inductive TableLabel where
  | a | b | c | d
  deriving DecidableEq

def requiredTable (activity : CollateralActivity) : ReportForm → TableLabel → Option TableContent
  | .directIntermediary, .a =>
    if activity.receivedFromCustomer then some .aggregateCustomerCollateralIncludingCount else none
  | .directIntermediary, .b =>
    if activity.receivedFromIndirectIntermediary then some .valuesByPostingIndirectIntermediary else none
  | .directIntermediary, .c =>
    if activity.receivedFromCustomer || activity.receivedFromIndirectIntermediary then
      some .permittedDepositoriesByLocation else none
  | .directIntermediary, .d =>
    if activity.postedWithRegulatedClearingAgency then some .valuesByReceivingClearingAgency else none
  | .indirectIntermediary, .a =>
    if activity.receivedFromCustomer then some .aggregateCustomerCollateralIncludingCount else none
  | .indirectIntermediary, .b =>
    if activity.receivedFromCustomer then some .permittedDepositoriesByLocation else none
  | .indirectIntermediary, .c =>
    if activity.postedWithDirectIntermediary then some .valuesByReceivingDirectIntermediary else none
  | .regulatedClearingAgency, .a =>
    if activity.receivedFromDirectIntermediary then some .valuesByPostingDirectIntermediary else none
  | .regulatedClearingAgency, .b =>
    if activity.heldByOrForFiler then some .permittedDepositoriesByLocation else none
  | _, _ => none

end QuebecLaw.Derivatives.OriginalCustomerClearingAppendixAndForms
