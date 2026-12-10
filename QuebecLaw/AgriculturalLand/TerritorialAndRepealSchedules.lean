namespace QuebecLaw.AgriculturalLand.TerritorialAndRepealSchedules

inductive MunicipalityType where
  | cityC | cityVC | cityVT | village | parish | township | unitedTownships | noListedType

/-- Schedule A uses the municipal name as it stood on November 9, 1978. -/
def designatedRegionMatch (listedHistoricalNameMatches : Prop)
    (municipalityType : MunicipalityType) (containsRequiredTerm noListedTerm : Prop) : Prop :=
  listedHistoricalNameMatches ∧
    match municipalityType with
    | .noListedType => noListedTerm
    | _ => containsRequiredTerm

inductive RegionalGroup where
  | a | b | c | d | e | f
  deriving DecidableEq

/-- Schedule B municipality and equivalent territory names, in archive order. -/
def groupMembers : RegionalGroup → List String
  | .a =>
      ["Agglomération de Longueuil",
       "Agglomération de Québec",
       "Agglomération de Montréal",
       "MRC de La Côte-de-Beaupré",
       "MRC de Beauharnois-Salaberry",
       "MRC de La Jacques-Cartier",
       "MRC de Deux-Montagnes",
       "MRC de L’Île-d’Orléans",
       "MRC de L’Assomption",
       "Ville de Lévis",
       "MRC de La Vallée-du-Richelieu",
       "MRC de Marguerite-D’Youville",
       "MRC de Roussillon",
       "MRC de Rouville",
       "MRC de Thérèse-De Blainville",
       "MRC de Vaudreuil-Soulanges",
       "MRC des Moulins",
       "Ville de Laval",
       "Ville de Mirabel"]
  | .b =>
      ["Ville de Gatineau",
       "Ville de Sherbrooke",
       "Ville de Saguenay",
       "Ville de Trois-Rivières"]
  | .c =>
      ["MRC d’Argenteuil",
       "MRC de Bellechasse",
       "MRC des Collines-de-l’Outaouais",
       "MRC de D’Autray",
       "MRC de La Nouvelle-Beauce",
       "MRC de Joliette",
       "MRC de Lotbinière",
       "MRC de La Rivière-du-Nord",
       "MRC de Portneuf",
       "MRC de Matawinie",
       "MRC de Montcalm",
       "MRC de Pierre-De Saurel",
       "MRC des Jardins-de-Napierville",
       "MRC des Laurentides",
       "MRC des Maskoutains",
       "MRC des Pays-d’en-Haut",
       "MRC du Haut-Richelieu",
       "MRC du Haut-Saint-Laurent"]
  | .d =>
      ["MRC d’Arthabaska",
       "MRC de Memphrémagog",
       "MRC de Beauce-Sartigan",
       "MRC de Rimouski-Neigette",
       "MRC de Brome-Missisquoi",
       "MRC de Rivière-du-Loup",
       "MRC de Drummond",
       "MRC de Sept-Rivières",
       "MRC de La Haute-Yamaska",
       "MRC des Appalaches",
       "MRC de La Vallée-de-l’Or",
       "Ville de Rouyn-Noranda",
       "MRC de Lac-Saint-Jean-Est",
       "Ville de Shawinigan",
       "MRC de Manicouagan"]
  | .e =>
      ["Communauté maritime des Îles-de-la-Madeleine",
       "MRC de Maskinongé",
       "MRC d’Avignon",
       "MRC de Mékinac",
       "MRC d’Acton",
       "MRC de Nicolet-Yamaska",
       "MRC d’Antoine-Labelle",
       "MRC de Papineau",
       "MRC de Beauce-Centre",
       "MRC des Chenaux",
       "MRC de Bécancour",
       "MRC des Etchemins",
       "MRC de Charlevoix",
       "MRC des Sources",
       "MRC de Coaticook",
       "MRC du Fjord-du-Saguenay",
       "MRC de L’Érable",
       "MRC du Granit",
       "MRC de La Côte-de-Gaspé",
       "MRC du Val-Saint-François",
       "MRC de La Vallée-de-la-Gatineau",
       "MRC du Haut-Saint-François"]
  | .f =>
      ["Agglomération de La Tuque",
       "MRC de La Mitis",
       "MRC d’Abitibi",
       "MRC de Maria-Chapdelaine",
       "MRC d’Abitibi-Ouest",
       "MRC de Minganie",
       "MRC de Bonaventure",
       "MRC de Montmagny",
       "MRC de Caniapiscau",
       "MRC de Pontiac",
       "MRC de Charlevoix-Est",
       "MRC de Témiscamingue",
       "MRC de Kamouraska",
       "MRC de Témiscouata",
       "MRC de L’Islet",
       "MRC des Basques",
       "MRC de La Haute-Côte-Nord",
       "MRC du Domaine-du-Roy",
       "MRC de La Haute-Gaspésie",
       "MRC du Golf-du-Saint-Laurent",
       "MRC de La Matanie",
       "MRC du Rocher-Percé",
       "MRC de La Matapédia"]

def listedInGroup (name : String) (group : RegionalGroup) : Bool :=
  (groupMembers group).contains name

def originalRepealApplies (sectionNumber : Nat)
    (inForceOnJune1_1979 revisedChapterCommenced : Prop) : Prop :=
  sectionNumber ≠ 113 ∧ inForceOnJune1_1979 ∧ revisedChapterCommenced

end QuebecLaw.AgriculturalLand.TerritorialAndRepealSchedules
