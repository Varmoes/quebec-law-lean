namespace QuebecLaw.PrivateInternationalLaw

/-- Uses the applicable law already determined under the general rules on the
content of juridical acts. -/
def article3122ConventionalRegimeLaw (juridicalActContentLaw : State) : State :=
  juridicalActContentLaw

inductive SpousesDomicile (State : Type) where
  | common (state : State)
  | different
  deriving Repr, DecidableEq

/-- Applies to spouses who did not enter a matrimonial or civil union
agreement. Domicile is assessed at the time of solemnization of the union. -/
def article3123RegimeLaw (domicileAtUnion : SpousesDomicile State)
    (firstCommonResidence commonNationality : Option State) (placeOfSolemnization : State) :
    State :=
  match domicileAtUnion with
  | .common state => state
  | .different => firstCommonResidence.getD (commonNationality.getD placeOfSolemnization)

/-- For the validity of an agreed change, common domicile and residence are
assessed at the time of the change. -/
def article3124AgreedChangeValidityLaw (domicileAtChange : SpousesDomicile State)
    (commonResidenceAtChange : Option State) (existingRegimeLaw : State) : State :=
  match domicileAtChange with
  | .common state => state
  | .different => commonResidenceAtChange.getD existingRegimeLaw

inductive Article3125ObligationBasis where
  | managementOfAnothersBusiness
  | receptionOfThingNotDue
  | unjustEnrichment
  deriving Repr, DecidableEq

def article3125ObligationLaw (_basis : Article3125ObligationBasis) (placeOfActOrOmission : State) :
    State :=
  placeOfActOrOmission

/-- The common State under paragraph 2 takes precedence over the connections
under paragraph 1. The injury State is eligible when the injury appeared in a
different State and its manifestation there was reasonably foreseeable. -/
def article3126ReparationLaw (placeOfActOrOmission : State)
    (foreseeableOtherStateOfInjury commonStateOfDomicileOrResidence : Option State) :
    State :=
  commonStateOfDomicileOrResidence.getD (foreseeableOtherStateOfInjury.getD placeOfActOrOmission)

def article3127ContractualNonperformanceLaw (contractLaw : State) : State :=
  contractLaw

inductive Article3128VictimChoice where
  | manufacturerConnection
  | placeOfAcquisition
  deriving Repr, DecidableEq

def article3128ManufacturerLiabilityLaw (choice : Article3128VictimChoice)
    (manufacturerEstablishment : Option State) (manufacturerResidence placeOfAcquisition : State) :
    State :=
  match choice with
  | .manufacturerConnection => manufacturerEstablishment.getD manufacturerResidence
  | .placeOfAcquisition => placeOfAcquisition

inductive Article3129InjuryCause where
  | exposureToRawMaterial
  | useOfRawMaterial
  | other
  deriving Repr, DecidableEq

/-- Covers processed and unprocessed raw materials and injuries wherever
suffered. The cause and Québec origin are classified inputs. -/
def article3129CivilCodeRulesMandatory (cause : Article3129InjuryCause)
    (rawMaterialOriginatingInQuebec : Bool) : Bool :=
  match cause with
  | .exposureToRawMaterial | .useOfRawMaterial => rawMaterialOriginatingInQuebec
  | .other => false

/-- Selects the source of the applicable rule for an individual evidence
issue. Relative favourability to establishing it is a classified input. -/
def article3130EvidenceRuleSource (meritsLaw lawOfCourtSeized : State)
    (courtRuleMoreFavourableToEstablishingEvidence : Bool) : State :=
  if courtRuleMoreFavourableToEstablishingEvidence then lawOfCourtSeized else meritsLaw

def article3131PrescriptionLaw (meritsLaw : State) : State :=
  meritsLaw

def article3132ProcedureLaw (lawOfCourtSeized : State) : State :=
  lawOfCourtSeized

inductive Article3133ArbitrationProcedure (State Rules : Type) where
  | stateLaw (state : State)
  | institutionalRules (rules : Rules)
  | specialRules (rules : Rules)
  deriving Repr, DecidableEq

def article3133ArbitrationProcedure (placeOfArbitration : State)
    (partyDesignation : Option (Article3133ArbitrationProcedure State Rules)) :
    Article3133ArbitrationProcedure State Rules :=
  partyDesignation.getD (.stateLaw placeOfArbitration)

end QuebecLaw.PrivateInternationalLaw
