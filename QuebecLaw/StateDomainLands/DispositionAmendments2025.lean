namespace QuebecLaw.StateDomainLands.DispositionAmendments2025

/-- An exact location within the text amended by O.C. 1378-2025. -/
inductive TextLocation where
  | section3FourthParagraph | section28_1SecondParagraphBeforeItem1
  | section28_3_1Opening | section28_3_1Item2 | section35_1
  | section35_4ThirdParagraph | section39FirstParagraphLastSentence
  deriving DecidableEq, Repr

inductive TextChange where
  | delete (frenchPhrase : String)
  | replace (formerFrenchPhrase replacementFrenchPhrase : String)
  | deleteSentence
  deriving DecidableEq, Repr

/-- Clauses 1–6 specify textual edits to the body of the base regulation. -/
def bodyTextChanges : List (TextLocation × TextChange) :=
  [(.section3FourthParagraph, .delete "ou par tout autre moyen approprié"),
   (.section28_1SecondParagraphBeforeItem1, .replace "7" "10.1"),
   (.section28_3_1Opening, .replace "correspond à"
     "correspond au plus élevé du loyer minimum fixé à l’article 10.1 de l’annexe I ou de"),
   (.section28_3_1Item2, .replace "7" "10.1"),
   (.section35_1, .delete "minimum"),
   (.section35_1, .replace "7" "12.0.1"),
   (.section35_4ThirdParagraph, .replace "correspond toutefois à 1 % de la valeur marchande de la terre louée"
     "est celui mentionné à l’article 11 de l’annexe I"),
   (.section39FirstParagraphLastSentence, .deleteSentence)]

/-- Clause 7(1). Non-refundable filing fee, including for an amendment of a lease. -/
def filingFeeDollars : Nat := 131

inductive ApplicationFeeClass where
  | ordinaryExamination | saleOrExchange | leaseIssueOrOrdinaryLesseeAmendment
  | temporaryOccupationLicence | coveredTransferOrLongLeaseRenewalOrSuperficiesAmendment
  deriving DecidableEq, Repr

/-- Clause 7(2)(b). Fee cases are classified individually under Schedule I, s. 2. -/
def applicationFeeDollars : ApplicationFeeClass → Nat
  | .ordinaryExamination => 397
  | .saleOrExchange | .leaseIssueOrOrdinaryLesseeAmendment => 1213
  | .temporaryOccupationLicence => 131
  | .coveredTransferOrLongLeaseRenewalOrSuperficiesAmendment => 397

inductive AddedApplicationUse where
  | parkingArea | restArea | dryMaterialsDisposal | boatLaunchAccessRoad
  | observationWell | drillingWell
  deriving DecidableEq, Repr

/-- Clause 7(2)(d). Uses added at the end of Schedule I, s. 2, first paragraph, item 9. -/
def addedApplicationUses : List AddedApplicationUse :=
  [.parkingArea, .restArea, .dryMaterialsDisposal, .boatLaunchAccessRoad, .observationWell, .drillingWell]

inductive RentClass where
  | schedule7 | schedule8 | schedule9 | schedule10 | schedule10_1
  | accessorySection24 | accessoryCottage | accessoryOther
  deriving DecidableEq, Repr

/-- Base amounts as amended by clause 7, before the clause 8 increases. -/
def baseRentDollars : RentClass → Nat
  | .schedule7 | .schedule8 => 429
  | .schedule9 | .accessorySection24 => 137
  | .schedule10 => 232
  | .schedule10_1 => 395
  | .accessoryCottage => 171
  | .accessoryOther => 187

/-- Section 28.3.1 uses the greater of the applicable minimum and the other calculated amount. -/
def section28_3_1Rent (applicableMinimum computedRent : Nat) : Nat :=
  max applicableMinimum computedRent

/-- Clause 7(8) extends the Schedule I s. 11 rent reference to both sections. -/
def schedule11RentReferenceSections : List String := ["34", "35.4"]

def accessoryRentEligible (areaSquareMetres : Nat) (complementaryOrAccessory : Prop) : Prop :=
  areaSquareMetres ≤ 1000 ∧ complementaryOrAccessory

/-- Clause 7(10), in the order of the two substituted amounts in the first paragraph. -/
def schedule13OrdinaryReplacementAmounts : Nat × Nat := (50, 150)

def schedule13MunicipalOrNonprofitLicenceRentDollars : Nat := 150

/-- Clause 7(11), in ten-thousandths of a dollar. -/
def schedule16RateTenThousandths : Nat := 892

inductive GazetteEdition where
  | french | english
  deriving DecidableEq, Repr

inductive LeaseIssuePeriod where
  | before2020 | in2020 | from2021Through2025 | from2026
  deriving DecidableEq, Repr

structure UrbanPoleReferenceValues where
  name : String
  before2020 : Nat
  in2020 : Nat
  from2021Through2025 : Nat
  from2026 : Nat
  deriving DecidableEq, Repr

/-- Clause 7(12), four lease issue periods of the replacement Schedule I s. 17 table. -/
def urbanPoleReferenceTable (edition : GazetteEdition) : List UrbanPoleReferenceValues :=
  [⟨"Municipalité de Chénéville", 38837, 38837, 38837, 45600⟩,
   ⟨"Municipalité de La Pêche", (if edition = .french then 32232 else 3232), 33391, 35770, 40800⟩,
   ⟨"Municipalité de Saint-Côme", 18283, 18283, 18283, 34000⟩,
   ⟨"Municipalité de Saint-Donat", 22939, 22939, 22939, 34200⟩,
   ⟨"Municipalité de Sainte-Thècle", 33271, 33271, 33271, 44700⟩,
   ⟨"Municipalité de Saint-Michel-des-Saints", 17602, 17602, 17602, 26000⟩,
   ⟨"Municipalité de Val-des-Monts", 43491, 43491, 43491, 45600⟩,
   ⟨"Municipalité Les Escoumins", 4315, 4315, 4315, 7000⟩,
   ⟨"Municipalité Les Îles-de-la-Madeleine", 17392, 17392, 17602, 31800⟩,
   ⟨"Paroisse de Saint-Alexis-des-Monts", 21348, 21348, 21348, 29500⟩,
   ⟨"Village de Fort-Coulonge", 28049, 28049, 28049, 29400⟩,
   ⟨"Ville d’Alma", 18897, 20440, 20440, 21200⟩,
   ⟨"Ville d’Amos", 15500, 15500, 15500, 15500⟩,
   ⟨"Ville d’Amqui", 6360, 6360, 6360, 11700⟩,
   ⟨"Ville de Baie-Comeau", 4542, 4542, 4542, 4800⟩,
   ⟨"Ville de Carleton-sur-Mer", 3293, 3293, 3293, 8000⟩,
   ⟨"Ville de Chandler", 3861, 3861, 3861, 8400⟩,
   ⟨"Ville de Chibougamau", 22300, 22300, 22300, 22300⟩,
   ⟨"Ville de Forestville", 3974, 3974, 3974, 4400⟩,
   ⟨"Ville de Gaspé", 4315, 4315, 4315, 5700⟩,
   ⟨"Ville de La Malbaie", 27481, 27481, 27481, 32500⟩,
   ⟨"Ville de La Pocatière", 12600, 12600, 12600, 12600⟩,
   ⟨"Ville de La Sarre", 4315, 4315, 4315, 6200⟩,
   ⟨"Ville de La Tuque", 18202, 18202, 27934, 32900⟩,
   ⟨"Ville de Maniwaki", 30320, 30320, 30320, 30400⟩,
   ⟨"Ville de Matagami", 7769, 7800, 7800, 7800⟩,
   ⟨"Ville de Matane", 5564, 5564, 5564, 8100⟩,
   ⟨"Ville de Mont-Laurier", 23768, 25276, 31796, 40300⟩,
   ⟨"Ville de Montmagny", 13398, 13398, 13398, 24000⟩,
   ⟨"Ville de Mont-Tremblant", 33386, 33386, 33386, 45600⟩,
   ⟨"Ville de Paspébiac", 1702, 1702, 1702, 2200⟩,
   ⟨"Ville de Port-Cartier", 3826, 3942, 4542, 5100⟩,
   ⟨"Ville de Rimouski", 10334, 10334, 10334, 16500⟩,
   ⟨"Ville de Rivière-du-Loup", 13398, 13398, 13398, 14600⟩,
   ⟨"Ville de Rivière-Rouge", 32364, 32364, 32364, 41200⟩,
   ⟨"Ville de Roberval", 10674, 10674, 10674, 11700⟩,
   ⟨"Ville de Rouyn-Noranda", 14725, 15304, 24188, 28500⟩,
   ⟨"Ville de Saguenay (arrondissement Chicoutimi)", 22939, 22939, 22939, 28400⟩,
   ⟨"Ville de Saguenay (arrondissement La Baie)", 15330, 15330, 15330, 22600⟩,
   ⟨"Ville de Sainte-Anne-des-Monts", 4315, 4315, 4315, 12600⟩,
   ⟨"Ville de Saint-Félicien", 9084, 9084, 9084, 9200⟩,
   ⟨"Ville de Saint-Georges", 18283, 18283, 18283, 25000⟩,
   ⟨"Ville de Saint-Raymond", 32703, 32703, 32703, 40000⟩,
   ⟨"Ville de Senneterre", 5564, 5564, 5564, 18800⟩,
   ⟨"Ville de Sept-Îles", 3826, 3942, 6813, 7200⟩,
   ⟨"Ville de Témiscaming", 19700, 19700, 19700, 19700⟩,
   ⟨"Ville de Témiscouata-sur-le-Lac", 13200, 13200, 13200, 13200⟩,
   ⟨"Ville de Val-d’Or", 18168, 18168, 18168, 26900⟩,
   ⟨"Ville de Ville-Marie", 5565, 5565, 11000, 11000⟩]

def urbanPoleReferenceValue (edition : GazetteEdition) (urbanPole : String)
    (period : LeaseIssuePeriod) : Option Nat :=
  (urbanPoleReferenceTable edition).find? (fun row => row.name == urbanPole) |>.map fun row =>
    match period with
    | .before2020 => row.before2020
    | .in2020 => row.in2020
    | .from2021Through2025 => row.from2021Through2025
    | .from2026 => row.from2026

/-- Clause 8(1). Apply the section 3 indexation at each listed date. -/
def transitionalIndexationDates : List Nat := [20260401, 20270401, 20280401]

/-- Clause 8(2) and (3), first component January 2027 and second January 2028. -/
def transitionalFixedIncreasesDollars : RentClass → Nat × Nat
  | .schedule7 | .schedule8 => (86, 85)
  | .schedule9 | .accessorySection24 => (6, 7)
  | .schedule10 => (34, 34)
  | .schedule10_1 => (52, 53)
  | .accessoryCottage => (40, 39)
  | .accessoryOther => (56, 57)

/-- Clause 9, calendar date encoded as YYYYMMDD. -/
def effectiveDate : Nat := 20260101

end QuebecLaw.StateDomainLands.DispositionAmendments2025
