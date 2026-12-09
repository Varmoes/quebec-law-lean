namespace QuebecLaw.Police.CensusAreas

/-- Schedule E preserves the historical municipal labels. -/
def censusMetropolitanAreas : List (String × List String) :=
  [("Chicoutimi", ["Chicoutimi", "Jonquière", "La Baie", "Lac-Kénogami",
      "Larouche", "Laterrière", "Saint-Fulgence", "Saint-Honoré",
      "Shipshaw", "Tremblay"]),
   ("Hull", ["Aylmer", "Buckingham", "Cantley", "Chelsea",
      "Gatineau", "Hull", "La Pêche", "Masson-Angers",
      "Pontiac", "Val-des-Monts"]),
   ("Sherbrooke", ["Ascot", "Ascot Corner", "Bromptonville", "Compton",
      "Deauville", "Fleurimont", "Hatley", "Lennoxville",
      "North Hatley", "Rock Forest", "Saint-Denis-de-Brompton", "Saint-Élie-d’Orford",
      "Sherbrooke", "Stocke", "Waterville"]),
   ("Trois-Rivières", ["Bécancour", "Cap-de-la-Madeleine", "Champlain", "Pointe-du-Lac",
      "Sainte-Marthe-du-Cap", "Saint-Louis-de-France", "Saint-Maurice", "Trois-Rivières",
      "Trois-Rivières-Ouest"])]

/-- Schedule F uses the English suffixes for township and parish entries. -/
def censusAgglomerations : List (String × List String) :=
  [("Alma", ["Alma", "Delisle"]),
   ("Baie-Comeau", ["Baie-Comeau", "Chute-aux-Outardes", "Franquelin", "Pointe-Lebel",
      "Ragueneau"]),
   ("Cowansville", ["Cowansville"]),
   ("Dolbeau", ["Dolbeau-Mistassini"]),
   ("Drummondville", ["Drummondville", "Saint-Charles-de-Drummond", "Saint-Cyrille-de-Wendover", "Saint-Lucien",
      "Saint-Majorique-de-Grantham", "Saint-Nicéphore"]),
   ("Granby", ["Bromont", "Granby", "Granby (Township)"]),
   ("Joliette", ["Joliette", "Notre-Dame-des-Prairies", "Saint-Charles-Borromée"]),
   ("Lachute", ["Lachute"]),
   ("La Tuque", ["La Bostonnais", "La Croche", "La Tuque"]),
   ("Magog", ["Magog", "Magog (Township)", "Omerville"]),
   ("Matane", ["Matane", "Petit-Matane", "Sainte-Félicité", "Saint-Luc-de-Matane",
      "Saint-Jérôme-de-Matane"]),
   ("Rimouski", ["Le Bic", "Pointe-au-Père", "Rimouski", "Rimouski-Est",
      "Saint-Anaclet-de-Lessard", "Sainte-Blandine", "Sainte-Odile-sur-Rimouski", "Saint-Narcisse-de-Rimouski"]),
   ("Rivière-du-Loup", ["Notre-Dame-du-Portage", "Rivière-du-Loup", "Saint-Antonin"]),
   ("Rouyn-Noranda", ["Arntfield", "Bellecombe", "Cloutier", "D’Alembert",
      "Évain", "McWatters", "Rouyn-Noranda"]),
   ("Saint-Georges", ["Aubert-Gallion", "Saint-Georges", "Saint-Georges-Est", "Saint-Jean-de-la-Lande"]),
   ("Saint-Hyacinthe", ["Sainte-Rosalie", "Sainte-Rosalie (Parish)", "Saint-Hyacinthe", "Saint-Hyacinthe-le-Confesseur",
      "Saint-Thomas-d’Aquin"]),
   ("Saint-Jean-sur-Richelieu", ["Iberville", "L’Acadie", "Saint-Athanase", "Saint-Jean-sur-Richelieu",
      "Saint-Luc"]),
   ("Saint-Jérôme", ["Bellefeuille", "Lafontaine", "Saint-Antoine", "Saint-Jérôme"]),
   ("Salaberry-de-Valleyfield", ["Grande-Île", "Saint-Timothée", "Salaberry-de-Valleyfield"]),
   ("Sept-Rivières", ["Lac-Walker", "Maliotenam", "Moisie", "Sept-Îles",
      "Uashat"]),
   ("Shawinigan", ["Grand-Mère", "Lac-à-la-Tortue", "Saint-Boniface-de-Shawinigan", "Saint-Georges",
      "Saint-Gérard-des-Laurentides", "Saint-Jean-des-Piles", "Saint-Mathieu-du-Parc", "Shawinigan",
      "Shawinigan-Sud"]),
   ("Sorel", ["Sainte-Anne-de-Sorel", "Sainte-Victoire-de-Sorel", "Saint-Joseph-de-Sorel", "Sorel-Tracy"]),
   ("Thetford Mines", ["Black Lake", "Pontbriand", "Robertsonville", "Thetford Mines",
      "Thetford-Partie-Sud"]),
   ("Val-d’Or", ["Dubuisson", "Sullivan", "Val-d’Or", "Val-Senneville",
      "Vassan"]),
   ("Victoriaville", ["Saint-Christophe-d’Arthabaska", "Victoriaville"])]

def normalizedMunicipalityLabel : String → String
  | "Granby (CT)" => "Granby (Township)"
  | "Magog (CT)" => "Magog (Township)"
  | "Sainte-Rosalie (P)" => "Sainte-Rosalie (Parish)"
  | label => label

def municipalityListed (table : List (String × List String)) (area municipality : String) : Bool :=
  table.any fun (name, members) =>
    name == area && members.contains (normalizedMunicipalityLabel municipality)

end QuebecLaw.Police.CensusAreas
