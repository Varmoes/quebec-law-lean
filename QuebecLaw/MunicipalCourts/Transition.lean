namespace QuebecLaw.MunicipalCourts.Transition

structure ScheduledCourt where
  number : Nat
  archivedName : String
  markedNotInForce : Bool
  deriving DecidableEq, Repr

/-- The archived Schedule I names and publisher commencement annotations. -/
def scheduledCourts : List ScheduledCourt :=
  [⟨1, "ACTON VALE", false⟩,
   ⟨2, "ALMA", false⟩,
   ⟨3, "ANJOU", false⟩,
   ⟨4, "ASBESTOS", false⟩,
   ⟨5, "AYLMER", false⟩,
   ⟨6, "BARKMERE", false⟩,
   ⟨7, "BEACONSFIELD", false⟩,
   ⟨8, "BEAUHARNOIS", false⟩,
   ⟨9, "BEAUPORT", false⟩,
   ⟨10, "BEAUPRÉ", false⟩,
   ⟨11, "BEDFORD", false⟩,
   ⟨12, "BELOEIL", false⟩,
   ⟨13, "BERTHIERVILLE", false⟩,
   ⟨14, "BLAINVILLE", false⟩,
   ⟨15, "BOISBRIAND", false⟩,
   ⟨16, "BOUCHERVILLE", false⟩,
   ⟨17, "BROMPTONVILLE", false⟩,
   ⟨18, "BROSSARD", false⟩,
   ⟨19, "BUCKINGHAM", false⟩,
   ⟨20, "CANDIAC", false⟩,
   ⟨21, "CAP-DE-LA-MADELEINE", false⟩,
   ⟨22, "CHAMBLY", false⟩,
   ⟨23, "CHARLESBOURG", false⟩,
   ⟨24, "CHARNY", false⟩,
   ⟨25, "CHÂTEAU-RICHER", false⟩,
   ⟨26, "CHÂTEAUGUAY", false⟩,
   ⟨27, "CHIBOUGAMAU", false⟩,
   ⟨28, "CHICOUTIMI", false⟩,
   ⟨29, "COATICOOK", false⟩,
   ⟨30, "CÔTE-SAINT-LUC", false⟩,
   ⟨31, "COWANSVILLE", false⟩,
   ⟨32, "DELSON", false⟩,
   ⟨33, "DEUX-MONTAGNES", false⟩,
   ⟨34, "DOLBEAU", false⟩,
   ⟨35, "DONNACONA", false⟩,
   ⟨36, "DORION", false⟩,
   ⟨37, "DORVAL", false⟩,
   ⟨38, "DRUMMONDVILLE", false⟩,
   ⟨39, "EAST ANGUS", false⟩,
   ⟨40, "FARNHAM", false⟩,
   ⟨41, "GATINEAU", false⟩,
   ⟨42, "GRANBY", false⟩,
   ⟨43, "GRAND-MÈRE", false⟩,
   ⟨44, "GREENFIELD PARK", false⟩,
   ⟨45, "HAMPSTEAD", false⟩,
   ⟨46, "HUDSON", false⟩,
   ⟨47, "HULL", false⟩,
   ⟨48, "IBERVILLE", false⟩,
   ⟨49, "ÎLE PERROT", false⟩,
   ⟨50, "JOLIETTE", false⟩,
   ⟨51, "JONQUIÈRE", false⟩,
   ⟨52, "LA BAIE", false⟩,
   ⟨53, "LACHINE", false⟩,
   ⟨54, "LACHUTE", false⟩,
   ⟨55, "LAC MÉGANTIC", false⟩,
   ⟨56, "LA POCATIÈRE", false⟩,
   ⟨57, "LA PRAIRIE", false⟩,
   ⟨58, "LASALLE", false⟩,
   ⟨59, "L’ASSOMPTION", false⟩,
   ⟨60, "LAUZON", true⟩,
   ⟨61, "LENNOXVILLE", true⟩,
   ⟨62, "LÉVIS", false⟩,
   ⟨63, "LONGUEUIL", false⟩,
   ⟨64, "LORETTEVILLE", false⟩,
   ⟨65, "LOUISEVILLE", false⟩,
   ⟨66, "MAGOG", false⟩,
   ⟨67, "MARIEVILLE", false⟩,
   ⟨68, "MIRABEL", false⟩,
   ⟨69, "MISTASSINI", false⟩,
   ⟨70, "MONTMAGNY", false⟩,
   ⟨71, "MONT-ROYAL", false⟩,
   ⟨72, "MONT SAINT-HILAIRE", false⟩,
   ⟨73, "MONTRÉAL-EST", false⟩,
   ⟨74, "MONTRÉAL-NORD", false⟩,
   ⟨75, "MONTRÉAL-OUEST", false⟩,
   ⟨76, "NICOLET", false⟩,
   ⟨77, "OUTREMONT", false⟩,
   ⟨78, "PIERREFONDS", false⟩,
   ⟨79, "PINCOURT", false⟩,
   ⟨80, "PLESSISVILLE", false⟩,
   ⟨81, "POINTE-CLAIRE", false⟩,
   ⟨82, "REPENTIGNY", false⟩,
   ⟨83, "RIGAUD", false⟩,
   ⟨84, "RIMOUSKI", false⟩,
   ⟨85, "ROBERVAL", false⟩,
   ⟨86, "ROSEMÈRE", false⟩,
   ⟨87, "ROXBORO", false⟩,
   ⟨88, "SAINTE-ADÈLE", false⟩,
   ⟨89, "SAINTE-AGATHE-DES-MONTS", false⟩,
   ⟨90, "SAINTE-ANNE-DE-BELLEVUE", false⟩,
   ⟨91, "SAINT-BRUNO-DE-MONTARVILLE", false⟩,
   ⟨92, "SAINT-CÉSAIRE", false⟩,
   ⟨93, "SAINT-CONSTANT", false⟩,
   ⟨94, "SAINT-EUSTACHE", false⟩,
   ⟨95, "SAINT-FÉLICIEN", false⟩,
   ⟨96, "SAINTE-FOY", false⟩,
   ⟨97, "SAINT-GEORGES", false⟩,
   ⟨98, "SAINT-HYACINTHE", false⟩,
   ⟨99, "SAINT-JEAN-CHRYSOSTOME", false⟩,
   ⟨100, "SAINT-JEAN-SUR-RICHELIEU", false⟩,
   ⟨101, "SAINT-JÉRÔME", false⟩,
   ⟨102, "SAINT-LAMBERT", false⟩,
   ⟨103, "SAINT-LAURENT", false⟩,
   ⟨104, "SAINT-LÉONARD", false⟩,
   ⟨105, "SAINT-LUC", false⟩,
   ⟨106, "SAINTE-MARTHE-SUR-LE-LAC", false⟩,
   ⟨107, "SAINT-PIERRE", false⟩,
   ⟨108, "SAINT-RAYMOND", false⟩,
   ⟨109, "SAINT-RÉMI", false⟩,
   ⟨110, "SAINTE-THÉRÈSE", false⟩,
   ⟨111, "SAINT-TITE", false⟩,
   ⟨112, "SALABERRY-DE-VALLEYFIELD", false⟩,
   ⟨113, "SENNEVILLE", false⟩,
   ⟨114, "SEPT-ÎLES", false⟩,
   ⟨115, "SHAWINIGAN", false⟩,
   ⟨116, "SHAWINIGAN-SUD", false⟩,
   ⟨117, "SHERBROOKE", false⟩,
   ⟨118, "SILLERY", false⟩,
   ⟨119, "SOREL", false⟩,
   ⟨120, "TERREBONNE", false⟩,
   ⟨121, "TRACY", false⟩,
   ⟨122, "TROIS-RIVIÈRES OUEST", false⟩,
   ⟨123, "TROIS-RIVIÈRES", false⟩,
   ⟨124, "VAL-BÉLAIR", false⟩,
   ⟨125, "VAL-D’OR", false⟩,
   ⟨126, "VANIER", false⟩,
   ⟨127, "VERDUN", false⟩,
   ⟨128, "VICTORIAVILLE", false⟩,
   ⟨129, "WATERLOO", false⟩,
   ⟨130, "WESTMOUNT", false⟩,
   ⟨131, "WINDSOR", true⟩]

/-- Section 205 deemed establishment, restricted to entries without the publisher marker. -/
def deemedEstablished (number : Nat) : Bool :=
  scheduledCourts.any fun court => court.number == number && !court.markedNotInForce

/-- Section 205 preserves territorial jurisdiction held on 31 March 1991. -/
def retainedTerritory (heldOnMarch31 : Bool) : Bool := heldOnMarch31

/-- Section 207 also includes courts governed by the three specified city charters. -/
def exceptionToSection6 (number : Nat) (charterCourt heldOtherTerritory meetsSection6 : Bool) : Bool :=
  (deemedEstablished number || charterCourt) && heldOtherTerritory && !meetsSection6

/-- Section 208 treats the affected municipalities as parties to an approved agreement. -/
def deemedApprovedAgreement (number : Nat) (heldOtherTerritory : Bool) : Bool :=
  deemedEstablished number && heldOtherTerritory

/-- Section 209 deems both appointment and oath for a sitting appointed judge. -/
def deemedAppointmentAndOath (appointed sittingOnMarch31 : Bool) : Bool :=
  appointed && sittingOnMarch31

/-- Section 210 preserves office for clerks appointed and in office at the same court. -/
def continuesAsClerk (appointed inOfficeOnMarch31 : Bool) : Bool :=
  appointed && inOfficeOnMarch31

/-- Section 211 preserves the court and any roll position, and preserves the judge once hearing began. -/
def continuation {Court Judge : Type} (court : Court) (roll : Option Nat)
    (hearingJudge : Option Judge) : Court × Option Nat × Option Judge :=
  (court, roll, hearingJudge)

/-- Section 212. Days share an externally supplied epoch. -/
def oldTariffApplies (pending onApril1Tariff : Bool) (day : Nat)
    (firstRegulationCommencement : Option Nat) : Bool :=
  pending && onApril1Tariff && (firstRegulationCommencement.map (fun commencement => decide (day < commencement))).getD true

inductive DelayedProvision
  | section55 | section71Paragraph2 | section72Paragraph2
  deriving DecidableEq

/-- Section 213 takes the anniversary of each commencement as a calendar input. -/
def delayExpired (anniversary : DelayedProvision → Nat) (provision : DelayedProvision) (day : Nat) :
    Bool :=
  decide (anniversary provision ≤ day)

inductive CityCharter
  | laval | montreal | quebec | other
  deriving DecidableEq

/-- Section 214 precedence compares previous enactments or amendments of city or town charters. -/
def takesPrecedence (charter : CityCharter) (previousCharterLaw inconsistent : Bool) : Bool :=
  charter == .other && previousCharterLaw && inconsistent

/-- Section 216 replacement references in the original Act. -/
def statusActReplacedSections : List Nat := [1, 2, 3, 5]

def replacementSections : List Nat :=
  [25, 32, 33, 34, 35, 36, 37, 38, 39, 41, 42, 45, 46, 48, 49, 50, 51, 79, 85, 86]

inductive Minister
  | justice
  deriving DecidableEq

/-- Section 217 assigns administration to the Minister of Justice. -/
def responsibleMinister : Minister := .justice

/-- The repeal schedule preserves the listed sections of 1989, c. 52. -/
def originalChapterExceptions : List Nat := [139, 141, 143, 188, 218]

def originalSectionRepealedByConsolidation (inForceOnSeptember1 : Bool) (sectionNumber : Nat) : Bool :=
  inForceOnSeptember1 && !originalChapterExceptions.contains sectionNumber

end QuebecLaw.MunicipalCourts.Transition
