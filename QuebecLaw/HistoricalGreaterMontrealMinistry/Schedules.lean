namespace QuebecLaw.HistoricalGreaterMontrealMinistry.Schedules

inductive ArchiveLanguage where
  | french
  | english
  deriving DecidableEq, Repr

private def frenchArchiveEntities : List String :=
  [ "Ville d’Anjou",
    "Ville de Baie-d’Urfé",
    "Ville de Beaconsfield",
    "Ville de Beauharnois",
    "Paroisse de Bellefeuille",
    "Ville de Beloeil",
    "Ville de Blainville",
    "Ville de Boisbriand",
    "Ville de Bois-des-Filion",
    "Ville de Boucherville",
    "Ville de Brossard",
    "Ville de Candiac",
    "Ville de Carignan",
    "Ville de Chambly",
    "Ville de Charlemagne",
    "Ville de Châteauguay",
    "Cité de Côte-Saint-Luc",
    "Ville de Delson",
    "Ville de Deux-Montagnes",
    "Ville de Dollard-des-Ormeaux",
    "Cité de Dorval",
    "Canton de Gore",
    "Ville de Greenfield Park",
    "Ville de Hampstead",
    "Ville de Hudson",
    "Réserve indienne de Kahnawake",
    "Ville de Kirkland",
    "Ville de Lachenaie",
    "Ville de Lachine",
    "Village de Lafontaine",
    "Ville de La Plaine",
    "Ville de La Prairie",
    "Ville de LaSalle",
    "Ville de L’Assomption",
    "Ville de Laval",
    "Village de Lavaltrie",
    "Ville de Le Gardeur",
    "Ville de LeMoyne",
    "Ville de Léry",
    "Municipalité des Cèdres",
    "Ville de L’Île-Bizard",
    "Ville de L’Île-Cadieux",
    "Ville de L’Île-Dorval",
    "Ville de L’Île-Perrot",
    "Ville de Longueuil",
    "Ville de Lorraine",
    "Ville de Maple Grove",
    "Ville de Mascouche",
    "Municipalité de McMasterville",
    "Village de Melocheville",
    "Ville de Mercier",
    "Ville de Mirabel",
    "Ville de Montréal",
    "Ville de Montréal-Est",
    "Ville de Montréal-Nord",
    "Ville de Montréal-Ouest",
    "Ville de Mont-Royal",
    "Ville de Mont-Saint-Hilaire",
    "Municipalité de Notre-Dame-de-Bon-Secours",
    "Paroisse de Notre-Dame-de-l’Île-Perrot",
    "Municipalité d’Oka",
    "Paroisse d’Oka",
    "Ville d’Otterburn Park",
    "Ville d’Outremont",
    "Ville de Pierrefonds",
    "Ville de Pincourt",
    "Village de Pointe-Calumet",
    "Ville de Pointe-Claire",
    "Village de Pointe-des-Cascades",
    "Ville de Repentigny",
    "Ville de Richelieu",
    "Ville de Rosemère",
    "Ville de Roxboro",
    "Municipalité de Saint-Amable",
    "Ville de Saint-Antoine",
    "Paroisse de Saint-Antoine-de-Lavaltrie",
    "Ville de Saint-Basile-le-Grand",
    "Ville de Saint-Bruno-de-Montarville",
    "Paroisse de Saint-Colomban",
    "Ville de Saint-Constant",
    "Ville de Sainte-Anne-de-Bellevue",
    "Ville de Sainte-Anne-des-Plaines",
    "Ville de Sainte-Catherine",
    "Ville de Sainte-Geneviève",
    "Ville de Sainte-Julie",
    "Ville de Sainte-Marthe-sur-le-Lac",
    "Ville de Sainte-Thérèse",
    "Ville de Saint-Eustache",
    "Paroisse de Saint-Gérard-Majella",
    "Ville de Saint-Hubert",
    "Paroisse de Saint-Isidore",
    "Ville de Saint-Jérome",
    "Paroisse de Saint-Joseph-du-Lac",
    "Ville de Saint-Lambert",
    "Ville de Saint-Laurent",
    "Paroisse de Saint-Lazare",
    "Ville de Saint-Léonard",
    "Municipalité de Saint-Mathias-sur-Richelieu",
    "Municipalité de Saint-Mathieu",
    "Municipalité de Saint-Mathieu-de-Beloeil",
    "Paroisse de Saint-Philippe",
    "Ville de Saint-Pierre",
    "Municipalité de Saint-Placide",
    "Paroisse de Saint-Sulpice",
    "Village de Senneville",
    "Municipalité de Terrasse-Vaudreuil",
    "Ville de Terrebonne",
    "Ville de Varennes",
    "Ville de Vaudreuil-Dorion",
    "Village de Vaudreuil-sur-le-Lac",
    "Ville de Verdun",
    "Ville de Westmount" ]

/-- The two editions differ only in the designation of the Kahnawake entry. -/
def archivedTerritorialEntities (language : ArchiveLanguage) : List String :=
  match language with
  | .french => frenchArchiveEntities
  | .english =>
      frenchArchiveEntities.map fun entity =>
        if entity = "Réserve indienne de Kahnawake" then "Indian Reserve of Kahnawake" else entity

/-- The schedule covers the entire historic territory of each listed entity. -/
def historicalGreaterMontrealIncludesLocation (language : ArchiveLanguage) (entity : String)
    (verifiedInHistoricTerritoryOfEntity verifiedHistoricalScheduleApplies : Prop) : Prop :=
  verifiedHistoricalScheduleApplies ∧ entity ∈ archivedTerritorialEntities language ∧
    verifiedInHistoricTerritoryOfEntity

/-- Repeal schedule for S.Q. 1996, c. 13 as in force on March 1, 1997. -/
def repealScheduleRepealsSection (predecessorSection : Nat)
    (sectionInSpecifiedPredecessorEdition revisedChapterInForce
      verifiedHistoricalScheduleApplies : Prop) : Prop :=
  verifiedHistoricalScheduleApplies ∧ sectionInSpecifiedPredecessorEdition ∧ revisedChapterInForce ∧
    predecessorSection ≠ 24 ∧ predecessorSection ≠ 31

end QuebecLaw.HistoricalGreaterMontrealMinistry.Schedules
