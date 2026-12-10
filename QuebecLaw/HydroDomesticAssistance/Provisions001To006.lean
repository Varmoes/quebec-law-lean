namespace QuebecLaw.HydroDomesticAssistance.Provisions001To006

/-- Verify the statute version and its application to the event. -/
structure Context where
  sectionApplies : String → Prop

/-- Section 1. This power is for assistance with domestic distribution rate increases. -/
def governmentMayEstablishAssistanceProgram (c : Context)
    (domesticDistributionRateIncreasePurpose energyMinisterRecommended financeMinisterRecommended :
      Prop) : Prop :=
  c.sectionApplies "1" ∧ domesticDistributionRateIncreasePurpose ∧
    energyMinisterRecommended ∧ financeMinisterRecommended

def assistanceProgramAdministrationMeetsSection1 (c : Context)
    (governmentEstablishedProgram administeredByHydroQuebec : Prop) : Prop :=
  c.sectionApplies "1" ∧ governmentEstablishedProgram ∧ administeredByHydroQuebec

inductive ProgramTerms
  | application
  | hydroQuebecReporting

def governmentMaySetProgramTerms (c : Context) (_terms : ProgramTerms)
    (governmentEstablishedProgram : Prop) : Prop :=
  c.sectionApplies "1" ∧ governmentEstablishedProgram

/-- Section 2. The dedicated fund is established within the Ministère des Finances. -/
def fundPurposeMet (c : Context) (paymentNecessaryForHydroQuebecProgramAdministration : Prop) :
    Prop :=
  c.sectionApplies "2" ∧ paymentNecessaryForHydroQuebecProgramAdministration

inductive CreditSource
  | hydroQuebecActSection15Point1Point2
  | parliamentaryAppropriationTransfer
  | financialAdministrationActSections53And54Transfer
  | giftLegacyOrOtherContribution

/-- Section 3. The facts establishing the qualifying contribution or transfer are verified. -/
def fundCreditRequired (c : Context) (_source : CreditSource) (sourceConditionsMet : Prop) :
    Prop :=
  c.sectionApplies "3" ∧ sourceConditionsMet

def financeMinisterMayDebitFund (c : Context)
    (financeMinister paymentNecessaryForHydroQuebecProgramAdministration : Prop) : Prop :=
  c.sectionApplies "4" ∧ financeMinister ∧ paymentNecessaryForHydroQuebecProgramAdministration

def surplusTransferToGeneralFundRequired (c : Context)
    (accumulatedSurplus governmentDeterminedDateReached amountWithinGovernmentDetermination : Prop) :
    Prop :=
  c.sectionApplies "5" ∧ accumulatedSurplus ∧ governmentDeterminedDateReached ∧
    amountWithinGovernmentDetermination

inductive ResponsibleMinister
  | energy
  | finance
  deriving DecidableEq

/-- Section 6. The Finance Minister administers precisely sections 2 to 5. -/
def administratorAssigned (c : Context) (provision : Nat) (minister : ResponsibleMinister) :
    Prop :=
  c.sectionApplies "6" ∧ 1 ≤ provision ∧ provision ≤ 6 ∧
    minister = (if 2 ≤ provision ∧ provision ≤ 5 then .finance else .energy)

end QuebecLaw.HydroDomesticAssistance.Provisions001To006
