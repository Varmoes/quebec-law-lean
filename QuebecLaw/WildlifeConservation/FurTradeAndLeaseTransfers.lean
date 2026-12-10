namespace QuebecLaw.WildlifeConservation.FurTradeAndLeaseTransfers

/-- Section 23. Status and regulated past activity are established facts. -/
structure TransferPartyFacts where
  exclusiveLease : Prop
  writtenApplicationByAugust1 : Prop
  deedRequired : Prop
  reciprocalStructureDeedEnclosed : Prop
  qualifyingUseDuringTransferYear : Prop
  qualifyingDisciplineRecordForPreviousTwoYears : Prop
  noLeaseRevocationNotice : Prop
  amendmentsSignedAndReturned : Prop

def transferPartyComplies (party : TransferPartyFacts) : Prop :=
  party.exclusiveLease ∧ party.writtenApplicationByAugust1 ∧
    (party.deedRequired → party.reciprocalStructureDeedEnclosed) ∧
    party.qualifyingUseDuringTransferYear ∧ party.qualifyingDisciplineRecordForPreviousTwoYears ∧
    party.noLeaseRevocationNotice ∧ party.amendmentsSignedAndReturned

def reciprocalLeaseTransferComplies (left right : TransferPartyFacts)
    (allRightsAndObligationsTransferredBothWays : Prop) : Prop :=
  transferPartyComplies left ∧ transferPartyComplies right ∧
    allRightsAndObligationsTransferredBothWays

-- Section 24
def structureWithinCompensationScope (classifiedUnderSection19 classifiedUnderSection20 : Prop) :
    Prop :=
  classifiedUnderSection19 ∨ classifiedUnderSection20

/-- Section 25. In the chosen currency unit, the numerator of the average is
    the sum of qualifying declared net incomes, and the denominator is five. -/
structure QualifyingAnnualIncome where
  finalYear : Int
  secondLastYear : Int
  thirdLastYear : Int
  fourthLastYear : Int
  fifthLastYear : Int

def compensationAverageNumerator (income : QualifyingAnnualIncome) : Int :=
  income.finalYear + income.secondLastYear + income.thirdLastYear +
    income.fourthLastYear + income.fifthLastYear

def compensationAverageDenominator : Nat := 5

-- Section 28
def importDocumentationComplies (coveredImport originExportForm accompaniesUntilDressed
    polarBear originRegistration : Prop) : Prop :=
  coveredImport → originExportForm ∧ accompaniesUntilDressed ∧ (polarBear → originRegistration)

-- Section 29
def exportFormRequired (coveredExport destinationAuthorityRequires : Prop) : Prop :=
  coveredExport ∧ destinationAuthorityRequires

def exportFormHasFederalAuthorizationEffect (section29MinisterialExportForm : Prop) : Prop :=
  section29MinisterialExportForm

-- Sections 30–31
def quebecPolarBearExportComplies (coveredExport officialTagRequirementSatisfied : Prop) : Prop :=
  coveredExport → officialTagRequirementSatisfied

def polarBearPossessionComplies (coveredPossession fromQuebec originExportForm originRegistration
    documentsAccompanyUntilDressed section30RequirementSatisfied : Prop) : Prop :=
  coveredPossession →
    (fromQuebec → section30RequirementSatisfied) ∧
    (¬ fromQuebec → originExportForm ∧ originRegistration ∧ documentsAccompanyUntilDressed)

-- Section 32
def offenceProvision (sectionNumber : Nat) : Prop :=
  sectionNumber ∈ [5, 6, 7, 11, 13, 17, 19, 20, 28, 29, 30, 31]

def contraventionConstitutesOffence (sectionNumber : Nat) (establishedContravention : Prop) :
    Prop :=
  offenceProvision sectionNumber ∧ establishedContravention

/-- Section 33. Dates use YYYYMMDD. Expiry is an independently determined fact. -/
def formerRulesContinue (issueDate : Nat) (coveredGeneralLicence stillUnexpired : Prop) : Prop :=
  issueDate < 19990915 ∧ coveredGeneralLicence ∧ stillUnexpired

-- Section 34
def predecessorOrderNumber : String := "1289-91"

end QuebecLaw.WildlifeConservation.FurTradeAndLeaseTransfers
