namespace QuebecLaw.CourtsOfJustice.StatutorySchedules

inductive Office where
  | courtOfQuebecJudge | municipalJudge | justiceOfThePeace

/-- Schedule II. Selected duties and exercise of powers covered by the oath. -/
def judicialOathObserved (_office : Office) (dutiesFulfilledAndPowersExercisedFaithfully
    impartially honestly toBestOfKnowledgeAndAbilities : Prop) : Prop :=
  dutiesFulfilledAndPowersExercisedFaithfully ∧ impartially ∧ honestly ∧ toBestOfKnowledgeAndAbilities

/-- Schedule III. Matters learned in office may be disclosed only with
legal authorization. -/
def oathOfDiscretionObserved (disclosedMatterLearnedInOffice legallyAuthorized : Prop) : Prop :=
  disclosedMatterLearnedInOffice → legallyAuthorized

inductive TerritoryClass where
  | countyMunicipality | city | agglomeration | regionalGovernment
  deriving DecidableEq, Repr

structure CoordinatingTerritory where
  region : Nat
  territoryClass : TerritoryClass
  name : String
  deriving DecidableEq, Repr

/-- Schedule VI. English-edition territory names and regional classifications.
Verify legal boundaries and name changes independently. -/
def coordinatingTerritories : List CoordinatingTerritory := [
  ⟨1, .countyMunicipality, "Abitibi"⟩,
  ⟨1, .countyMunicipality, "Abitibi-Ouest"⟩,
  ⟨1, .countyMunicipality, "Antoine-Labelle"⟩,
  ⟨1, .countyMunicipality, "Argenteuil"⟩,
  ⟨1, .countyMunicipality, "L’Assomption"⟩,
  ⟨1, .countyMunicipality, "Les Collines-de-l’Outaouais"⟩,
  ⟨1, .countyMunicipality, "D’Autray"⟩,
  ⟨1, .countyMunicipality, "Deux-Montagnes"⟩,
  ⟨1, .countyMunicipality, "Joliette"⟩,
  ⟨1, .countyMunicipality, "Les Laurentides"⟩,
  ⟨1, .countyMunicipality, "Matawinie"⟩,
  ⟨1, .countyMunicipality, "Montcalm"⟩,
  ⟨1, .countyMunicipality, "Les Moulins"⟩,
  ⟨1, .countyMunicipality, "Papineau"⟩,
  ⟨1, .countyMunicipality, "Les Pays-d’en-Haut"⟩,
  ⟨1, .countyMunicipality, "Pontiac"⟩,
  ⟨1, .countyMunicipality, "La Rivière-du-Nord"⟩,
  ⟨1, .countyMunicipality, "Témiscamingue"⟩,
  ⟨1, .countyMunicipality, "Thérèse-De Blainville"⟩,
  ⟨1, .countyMunicipality, "La Vallée-de-la-Gatineau"⟩,
  ⟨1, .countyMunicipality, "La Vallée-de-l’Or"⟩,
  ⟨1, .city, "Gatineau"⟩,
  ⟨1, .city, "Laval"⟩,
  ⟨1, .city, "Mirabel"⟩,
  ⟨1, .city, "Rouyn-Noranda"⟩,
  ⟨2, .countyMunicipality, "Acton"⟩,
  ⟨2, .countyMunicipality, "Arthabaska"⟩,
  ⟨2, .countyMunicipality, "Beauharnois-Salaberry"⟩,
  ⟨2, .countyMunicipality, "Bécancour"⟩,
  ⟨2, .countyMunicipality, "Brome-Missisquoi"⟩,
  ⟨2, .countyMunicipality, "Coaticook"⟩,
  ⟨2, .countyMunicipality, "Drummond"⟩,
  ⟨2, .countyMunicipality, "L’Érable"⟩,
  ⟨2, .countyMunicipality, "Le Granit"⟩,
  ⟨2, .countyMunicipality, "Le Haut-Richelieu"⟩,
  ⟨2, .countyMunicipality, "Le Haut-Saint-François"⟩,
  ⟨2, .countyMunicipality, "Le Haut-Saint-Laurent"⟩,
  ⟨2, .countyMunicipality, "La Haute-Yamaska"⟩,
  ⟨2, .countyMunicipality, "Les Jardins-de-Napierville"⟩,
  ⟨2, .countyMunicipality, "Marguerite-D’Youville"⟩,
  ⟨2, .countyMunicipality, "Les Maskoutains"⟩,
  ⟨2, .countyMunicipality, "Memphrémagog"⟩,
  ⟨2, .countyMunicipality, "Nicolet-Yamaska"⟩,
  ⟨2, .countyMunicipality, "Pierre-De Saurel"⟩,
  ⟨2, .countyMunicipality, "Roussillon"⟩,
  ⟨2, .countyMunicipality, "Rouville"⟩,
  ⟨2, .countyMunicipality, "La Vallée-du-Richelieu"⟩,
  ⟨2, .countyMunicipality, "Le Val-Saint-François"⟩,
  ⟨2, .countyMunicipality, "Vaudreuil-Soulanges"⟩,
  ⟨2, .city, "Sherbrooke"⟩,
  ⟨2, .agglomeration, "Longueuil"⟩,
  ⟨3, .countyMunicipality, "Avignon"⟩,
  ⟨3, .countyMunicipality, "Les Appalaches"⟩,
  ⟨3, .countyMunicipality, "Les Basques"⟩,
  ⟨3, .countyMunicipality, "Beauce-Centre"⟩,
  ⟨3, .countyMunicipality, "Beauce-Sartigan"⟩,
  ⟨3, .countyMunicipality, "Bellechasse"⟩,
  ⟨3, .countyMunicipality, "Bonaventure"⟩,
  ⟨3, .countyMunicipality, "Caniapiscau"⟩,
  ⟨3, .countyMunicipality, "Charlevoix"⟩,
  ⟨3, .countyMunicipality, "Charlevoix-Est"⟩,
  ⟨3, .countyMunicipality, "Les Chenaux"⟩,
  ⟨3, .countyMunicipality, "Les Etchemins"⟩,
  ⟨3, .countyMunicipality, "La Côte-de-Beaupré"⟩,
  ⟨3, .countyMunicipality, "Le Domaine-du-Roy"⟩,
  ⟨3, .countyMunicipality, "Le Fjord-du-Saguenay"⟩,
  ⟨3, .countyMunicipality, "Le Golfe-du-Saint-Laurent"⟩,
  ⟨3, .countyMunicipality, "La Haute-Côte-Nord"⟩,
  ⟨3, .countyMunicipality, "L’Île-d’Orléans"⟩,
  ⟨3, .countyMunicipality, "L’Islet"⟩,
  ⟨3, .countyMunicipality, "La Jacques-Cartier"⟩,
  ⟨3, .countyMunicipality, "Kamouraska"⟩,
  ⟨3, .countyMunicipality, "La Côte-de-Gaspé"⟩,
  ⟨3, .countyMunicipality, "La Haute-Gaspésie"⟩,
  ⟨3, .countyMunicipality, "Lac-Saint-Jean-Est"⟩,
  ⟨3, .countyMunicipality, "Lotbinière"⟩,
  ⟨3, .countyMunicipality, "Manicouagan"⟩,
  ⟨3, .countyMunicipality, "Maria-Chapdelaine"⟩,
  ⟨3, .countyMunicipality, "Maskinongé"⟩,
  ⟨3, .countyMunicipality, "La Matanie"⟩,
  ⟨3, .countyMunicipality, "La Matapédia"⟩,
  ⟨3, .countyMunicipality, "Mékinac"⟩,
  ⟨3, .countyMunicipality, "Minganie"⟩,
  ⟨3, .countyMunicipality, "La Mitis"⟩,
  ⟨3, .countyMunicipality, "Montmagny"⟩,
  ⟨3, .countyMunicipality, "La Nouvelle-Beauce"⟩,
  ⟨3, .countyMunicipality, "Portneuf"⟩,
  ⟨3, .countyMunicipality, "Rimouski-Neigette"⟩,
  ⟨3, .countyMunicipality, "Rivière-du-Loup"⟩,
  ⟨3, .countyMunicipality, "Le Rocher-Percé"⟩,
  ⟨3, .countyMunicipality, "Sept-Rivières"⟩,
  ⟨3, .countyMunicipality, "Les Sources"⟩,
  ⟨3, .countyMunicipality, "Témiscouata"⟩,
  ⟨3, .city, "Lévis"⟩,
  ⟨3, .city, "Saguenay"⟩,
  ⟨3, .city, "Shawinigan"⟩,
  ⟨3, .city, "Trois-Rivières"⟩,
  ⟨3, .regionalGovernment, "Kativik Regional Government"⟩,
  ⟨3, .agglomeration, "La Tuque"⟩,
  ⟨3, .agglomeration, "Québec"⟩,
  ⟨3, .agglomeration, "Communauté maritime des Îles-de-la-Madeleine"⟩,
  ⟨3, .agglomeration, "Eeyou Istchee James Bay"⟩,
  ⟨4, .agglomeration, "Montréal"⟩
]

def isListedInCoordinatingRegion (region : Nat) (territoryClass : TerritoryClass)
    (name : String) : Prop :=
  ⟨region, territoryClass, name⟩ ∈ coordinatingTerritories

/-- The Repeal Schedule applies to the 1964 Revised Statutes chapter 20 as
in force at year-end 1977 when the revised T-16 comes into force. -/
def historicalRepealExceptions : List String := ["1a", "1b", "1c", "4a"]

def historicalSectionRepealed (sectionLabel : String) (partOfSpecified1964ChapterVersion
    revisedChapterT16InForce : Prop) : Prop :=
  partOfSpecified1964ChapterVersion ∧ revisedChapterT16InForce ∧
    sectionLabel ∉ historicalRepealExceptions

end QuebecLaw.CourtsOfJustice.StatutorySchedules
