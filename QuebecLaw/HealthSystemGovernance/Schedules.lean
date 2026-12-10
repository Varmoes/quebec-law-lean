namespace QuebecLaw.HealthSystemGovernance

/-- G-1.021, Schedule I cites these sections for the oath. -/
def oathReferences : List Nat := [206, 303, 314, 323, 737]

/-- The three qualities required in the undertaking to fulfill the duties of office. -/
def oathDutyStandard (honest impartial just : Prop) : Prop :=
  honest ∧ impartial ∧ just

/-- The confidentiality undertaking covers information acquired in office and allows
disclosure authorized by law. -/
def oathBarsDisclosure (confidential acquiredInOffice authorizedByLaw : Prop) : Prop :=
  confidential ∧ acquiredInOffice ∧ ¬ authorizedByLaw

/-- G-1.021, Schedule II, as cited in section 328, in the publisher's order. -/
def scheduleIIInstitutions : List String :=
  [
    "HÔPITAL JEFFERY HALE – SAINT BRIGID’S",
    "CENTRE DE RÉADAPTATION EN DÉFICIENCE INTELLECTUELLE ET EN TROUBLES ENVAHISSANTS DU DÉVELOPPEMENT DE L’ESTRIE",
    "CENTRE DE SANTÉ ET DE SERVICES SOCIAUX – INSTITUT UNIVERSITAIRE DE GÉRIATRIE DE SHERBROOKE",
    "INSTITUT UNIVERSITAIRE EN SANTÉ MENTALE DOUGLAS",
    "CENTRE DE SOINS PROLONGÉS GRACE DART",
    "CENTRE HOSPITALIER DE ST. MARY",
    "L’HÔPITAL GÉNÉRAL JUIF SIR MORTIMER B. DAVIS",
    "CENTRE MIRIAM",
    "CHSLD JUIF DE MONTRÉAL",
    "HÔPITAL MONT‑SINAÏ",
    "LA CORPORATION DU CENTRE HOSPITALIER GÉRIATRIQUE MAIMONIDES",
    "CENTRE DE RÉADAPTATION LETHBRIDGE-LAYTON-MACKAY",
    "L’HÔPITAL CHINOIS DE MONTRÉAL (1963)",
    "HÔPITAL SANTA CABRINI",
    "HÔPITAL JUIF DE RÉADAPTATION",
    "LA RÉSIDENCE DE LACHUTE",
    "CENTRE DE SANTÉ ET DE SERVICES SOCIAUX DU HAUT‑SAINT‑LAURENT"
  ]

def scheduleIILists (archivedName : String) : Prop :=
  archivedName ∈ scheduleIIInstitutions

end QuebecLaw.HealthSystemGovernance
