namespace QuebecLaw.CourtsOfJustice.ConcurrentDistrictJurisdiction

structure ScheduleEntry where
  row : Nat
  districts : List String
  frenchTerritoryDescription : String
  englishTerritoryDescription : String
  deriving DecidableEq, Repr

/-- T-16, Schedule I. Both editions' geographic descriptions are preserved.
A separately verified finding establishes where the matter lies. -/
def concurrentDistrictEntries : List ScheduleEntry := [
  ⟨1, ["Abitibi", "Pontiac", "Rouyn-Noranda", "Témiscamingue"],
    "Sur les cantons de Marrias, Granet, Fréville, Champredon, Casson, Lajoie, Membré, Entremont, Sagean, Foligny, Aulnay, Hamon, Chalifoux, Sureau, Didace, Chassin, Silly, Dudouyt, Yeo, Villedonné, Rousson, Dieskau, Gonthier et Lorimier.",
    "Over the townships of Marrias, Granet, Fréville, Champredon, Casson, Lajoie, Membré, Entremont Sagean, Foligny, Aulnay, Hamon, Chalifoux, Sureau, Didace, Chassin, Silly, Dudouyt, Yeo, Villedonné, Rousson, Dieskau, Gonthier and Lorimier."⟩,
  ⟨2, ["Abitibi", "Rouyn-Noranda"],
    "Sur le territoire de la Ville de Rouyn-Noranda.",
    "Over the territory of Ville de Rouyn-Noranda"⟩,
  ⟨3, ["Arthabaska", "Frontenac"],
    "Sur le territoire des municipalités de Lyster, Sainte-Julie, Sainte-Sophie, de la ville de Plessisville, des paroisses de Plessisville et de Notre-Dame-de-Lourdes et du village de Laurierville.",
    "Over the territory of the municipalities of Lyster, Sainte-Julie, Sainte-Sophie, the town of Plessisville, the parishes of Plessisville and Notre-Dame-de-Lourdes and the village of Laurierville."⟩,
  ⟨4, ["Arthabaska", "Saint-François"],
    "Sur les municipalités des villes d’Asbestos et de Danville, des paroisses de Notre-Dame-de-Lourdes-de-Ham, Saint-Adrien et Saint-Fortunat et des cantons de Ham-Nord et de Shipton.",
    "Over the town municipalities of Asbestos and Danville, the parish municipalities of Notre-Dame-de-Lourdes-de-Ham, Saint-Adrien and Saint-Fortunat and the township municipalities of Ham-Nord and Shipton."⟩,
  ⟨5, ["Arthabaska", "Trois-Rivières"],
    "Sur le territoire des parties des cantons d’Aston, de Blandford et de Bulstrode.",
    "Over the territory of parts of the townships of Aston, Blanford and Bulstrode."⟩,
  ⟨6, ["Bedford", "Saint-Hyacinthe"],
    "Sur le territoire des municipalités de la ville de Saint-Césaire, du village d’Ange-Gardien, des paroisses de Saint-Ange-Gardien, de Saint-Césaire, de Saint-Paul d’Abbotsford et des cantons de Sainte-Cécile de Milton et de Saint-Valérien de Milton.",
    "Over the territory of the town municipality of Saint-Césaire, the village municipality of Ange-Gardien, the parish municipalities of Saint-Ange-Gardien, Saint-Césaire, Saint-Paul d’Abbotsford and the township municipalities of Sainte-Cécile de Milton and Saint-Valérien de Milton."⟩,
  ⟨7, ["Beauce", "Mégantic", "Frontenac"],
    "Sur le territoire du village de La Guadeloupe et de la municipalité de Saint-Évariste-de-Forsyth.",
    "Over the territory of the village of La Guadeloupe and the municipality of Saint-Évariste-de-Forsyth."⟩,
  ⟨8, ["Frontenac", "Mégantic"],
    "Sur le territoire de la municipalité de paroisse de Courcelles et de la municipalité de Lambton.",
    "Over the territory of the parish municipality of Courcelles and the municipality of Lambton."⟩,
  ⟨9, ["Gatineau", "Labelle"],
    "Sur le territoire de la Ville de Gracefield, sur le territoire des municipalités de Blue Sea, de Bouchette, de Bowman, de Denholm, de Duhamel, de Kazabazua, de Lac-Sainte-Marie et de Notre-Dame-du-Laus et sur le territoire des municipalités des cantons d’Amherst et de Low.",
    "Over the territory of Ville de Gracefield and of the municipalities of Blue Sea, Bouchette, Bowman, Denholm, Duhamel, Kazabazua, Lac-Sainte-Marie and Notre-Dame-du-Laus and over the territory of the township municipalities of Amherst and Low."⟩,
  ⟨10, ["Gatineau", "Pontiac"],
    "District judiciaire de Pontiac.",
    "Judicial district of Pontiac."⟩,
  ⟨11, ["Gatineau", "Terrebonne"],
    "Sur le territoire de la municipalité du canton d’Amherst et sur le territoire de la Municipalité de Lac-des-Plages.",
    "Over the territory of the township municipality of Amherst and over the territory of Municipalité de Lac-des-Plages."⟩,
  ⟨12, ["Iberville", "Beauharnois"],
    "Sur le territoire des municipalités des cantons d’Havelock et d’Hemmingford et du village d’Hemmingford.",
    "Over the territory of the township municipalities of Havelock and Hemmingford and the village of Hemmingford."⟩,
  ⟨13, ["Iberville", "Bedford"],
    "Sur le territoire des municipalités de Noyan, Saint-Georges-de-Clarenceville, Venise-en-Québec et du village de Clarenceville.",
    "Over the territory of the municipality of Noyan, Saint-Georges-de-Clarenceville, Venise-en-Québec and the village of Clarenceville."⟩,
  ⟨14, ["Joliette", "Saint-Maurice"],
    "Sur les cantons de Boullé et Troyes et au nord de ces cantons sur tout le territoire non divisé en canton.",
    "Over the townships of Boullé and Troyes and, north of those townships, over the whole territory not subdivided into townships."⟩,
  ⟨15, ["Kamouraska", "Rimouski"],
    "Sur les cantons de Biencourt et de Bédard.",
    "Over the townships of Biencourt and Bédard."⟩,
  ⟨16, ["Labelle", "Pontiac"],
    "Sur les cantons de Fréville, Champrodon, Membré, Entremont, Sagean, Foligny, Chalifoux, Sureau, Didace, Chassin, Devine, Yeo, Villedonné, Rousson, Dieskau, Loubias, Aux, Ryan, Beaumouchel, Gaillard, Emard, Cardinal, Harris, Lorrain, Sabaretti, Turquetil, Charbonnel, Champagne, Bourbonnais, Orléanais, Limousin, Picardie, Maine, Isle-de-France, Angoumois, Artois, Béliveau, Aunis, Church, Bretagne, Dorion, Clapham et Alleyn.",
    "Over the townships of Fréville, Champrodon, Membré, Entremont, Sagean, Foligny, Chalifoux, Sureau, Didace, Chassin, Devine, Yeo, Villedonné, Rousson, Dieskau, Loubias, Aux, Ryan, Beaumouchel, Gaillard, Emard, Cardinal, Harris, Lorrain, Sabaretti, Turquetil, Charbonnel, Champagne, Bourbonnais, Orléanais, Limousin, Picardie, Maine, Isle-de-France, Angoumois, Artois, Béliveau, Aunis, Church, Bretagne, Dorion, Clapham and Alleyn."⟩,
  ⟨17, ["Longueuil", "Beauharnois"],
    "Sur le territoire de la municipalité de la paroisse de Saint-Isidore.",
    "Over the territory of the parish municipality of Saint-Isidore."⟩,
  ⟨18, ["Longueuil", "Iberville"],
    "Sur le territoire du district de Longueuil.",
    "Over the territory of the district of Longueuil."⟩,
  ⟨19, ["Mégantic", "Beauce"],
    "Sur le territoire des villages de Saint-Gédéon et de Saint-Ludger, des municipalités des paroisses de Saint-Gédéon et de Saint-Hilaire-de-Dorset, des municipalités des cantons de Gayhurst (partie Sud-Est), Risborough et partie de Marlow et des municipalités de Lac Drolet, Saint-Robert-Bellarmin et Saint-Sébastien.",
    "Over the territory of the villages of Saint-Gédéon and Saint-Ludger, the parish municipalities of Saint-Gédéon and Saint-Hilaire-de-Dorset, the township municipalities of Gayhurst (south-east part), Risborough and part of Marlow and the municipalities of Lac Drolet, Saint-Robert-Bellarmin and Saint-Sébastien."⟩,
  ⟨20, ["Mégantic", "Saint-François"],
    "Sur le territoire de la ville de Scotstown, le village de La Patrie, les municipalités des cantons de Ditton, de Hampden et de Lingwick et de la municipalité de Chartierville.",
    "Over the territory of the town of Scotstown, the village of La Patrie, the township municipalities of Ditton, Hampden and Lingwick and the municipality of Chartierville."⟩,
  ⟨21, ["Québec", "Beauce"],
    "Sur les municipalités des villages de Saint-Anselme, Saint-Bernard et Saint-Isidore, des paroisses de Saint-Anselme, Saint-Bernard, Sainte-Claire, Saint-Édouard-de-Frampton, Sainte-Hénédine, Saint-Isidore, Saint-Léon-de-Standon, Saint-Malachie, Sainte-Marguerite, Saint-Maxime et Saint-Nazaire-de-Dorchester; de Louis-Joliette et de Taschereau-Fortier.",
    "Over the village municipalities of Saint-Anselme, Saint-Bernard and Saint-Isidore, the parish municipalities of Saint-Anselme, Saint-Bernard, Sainte-Claire, Saint-Édouard-de-Frampton, Sainte-Hénédine, Saint-Isidore, Saint-Léon-de-Standon, Saint-Malachie, Sainte-Marguerite, Saint-Maxime and Saint-Nazaire-de-Dorchester; Louis-Joliette and Taschereau-Fortier."⟩,
  ⟨22, ["Québec", "Montmagny"],
    "Sur les municipalités des villages d’Armagh, Saint-Charles, Saint-Raphaël et Saint-Vallier, des paroisses de la Durantaye, Notre-Dame-Auxiliatrice-de-Buckland, Saint-Cajetan-d’Armagh, Saint-Charles-Boromé, Saint-Damien-de-Buckland, Saint-Étienne-de-Beaumont, Saints-Gervais et Protais, Saint-Lazare, Saint-Michel, Saint-Nérée, Saint-Philémon, Saint-Raphaël et Saint-Vallier; de Honfleur et de Saint-Magloire-de-Bellechasse ainsi que sur un territoire non organisé composé des lots 548 à 572 du cadastre de la paroisse de Saint-Michel.",
    "Over the village municipalities of Armagh, Saint-Charles, Saint-Raphaël and Saint-Vallier, the parish municipalities of La Durantaye, Notre-Dame-Auxiliatrice-de-Buckland, Saint-Cajetan-d’Armagh, Saint-Charles-Boromé, Saint-Damien-de-Buckland, Saint-Étienne-de-Beaumont, Saints-Gervais et Protais, Saint-Lazare, Saint-Michel, Saint-Nérée, Saint-Philémon, Saint-Raphaël and Saint-Vallier; Honfleur and Saint-Magloire-de-Bellechasse and over an unorganized territory comprising lots 548 to 572 of the cadastre of the parish of Saint-Michel."⟩,
  ⟨23, ["Québec", "Beauce", "Montmagny"],
    "Sur les municipalités des paroisses de Saint-Camille-de-Lellis et de Sainte-Sabine.",
    "Over the parish municipalities of Saint-Camille-de-Lellis and Sainte-Sabine."⟩,
  ⟨24, ["Richelieu", "Joliette"],
    "Sur les municipalités des villes de Berthierville et de Saint-Gabriel, du village de Lavaltrie, des paroisses de La Visitation-de-la-Sainte-Vierge-de- l’Isle-du-Pads, Saint-Antoine-de-Lavaltrie, Saint-Barthélémi, Saint-Cuthbert, Saint-Damien, Saint-Gabriel-de-Brandon, Sainte-Geneviève-de-Berthier, Saint-Ignace-de-Loyola, Saint-Joseph-de-Lanoraie, Saint-Michel-des-Saints, Saint-Norbert, Saint-Viateur et Saint-Zénon; de Lanoraie-d’Autray et de Saint-Charles-de-Mandeville; sur les cantons de De Maisonneuve, Charland et Dupont et sur un territoire non organisé compris entre le prolongement vers le nord-ouest des lignes sud-ouest et nord-est du canton de Dupont et la ligne sud des cantons de Chouart, Radisson et Gosselin.",
    "Over the town municipalities of Berthierville and Saint-Gabriel, the village municipality of Lavaltrie, the parish municipalities of La Visitation-de-la-Sainte-Vierge-de- l’Isle-du-Pads, Saint-Antoine-de-Lavaltrie, Saint-Barthélémi, Saint-Cuthbert, Saint-Damien, Saint-Gabriel-de-Brandon, Sainte-Geneviève-de-Berthier, Saint-Ignace-de-Loyola, Saint-Joseph-de-Lanoraie, Saint-Michel-des-Saints, Saint-Norbert, Saint-Viateur and Saint-Zénon; Lanoraie-d’Autray and Saint-Charles-de-Mandeville; over the townships of De Maisonneuve, Charland and Dupont and over an unorganized territory comprised between the northwesterly extension of the southwest and northeast lines of the township of Dupont and the south line of the townships of Chouart, Radisson and Gosselin."⟩,
  ⟨25, ["Rimouski", "Gaspé"],
    "Sur les villes de Cap-Chat et de Sainte-Anne-des-Monts.",
    "Over the towns of Cap-Chat and Sainte-Anne-des-Monts."⟩,
  ⟨26, ["Roberval", "Abitibi"],
    "Sur le territoire d’Abitibi et sur celui de Mistassini.  Le tout, sous réserve du droit d’un bénéficiaire de la Convention de la Baie James et du Nord québécois d’exiger, s’il est partie à un procès, que la demande ou la poursuite intentée contre lui soit entendue dans le district d’Abitibi et non dans celui de Roberval.",
    "Over the territory of Abitibi and over that of Mistassini.  The whole subject to the right of any beneficiary of the Agreement concerning James Bay and Northern Québec to request, if he is party to a suit, that any action brought by or against him be heard in the district of Abitibi and not in that of Roberval."⟩,
  ⟨27, ["Saint-François", "Frontenac", "Mégantic"],
    "Sur le territoire de la municipalité du canton de Stratford.",
    "Over the territory of the township municipality of Stratford."⟩,
  ⟨28, ["Saint-Maurice", "Abitibi", "Roberval"],
    "Sur la partie du district judiciaire d’Abitibi située au sud de la limite sud des cantons de Belmont, Lespinay, Bressani, Chambalon, Beaucours et Feuquières, à l’est de la ligne méridienne 75°31'32'' et au nord de la limite nord des cantons projetés de Provancher, Achintre, Sulte et de la limite nord du canton Huguenin.  Le tout, sous réserve du droit d’un bénéficiaire de la Convention de la Baie James et du Nord québécois d’exiger, s’il est partie à un procès, que la demande ou la poursuite intentée contre lui soit entendue dans le district d’Abitibi et non dans celui de Saint-Maurice ou de Roberval.",
    "Over that part of the judicial district of Abitibi situated to the south of the southern boundary of the townships of Belmont, Lespinay, Bressani, Chambalon, Beaucours and Feuquières, to the east of meridian 75°31'32'' and to the north of the northern boundary of the proposed townships of Provancher, Achintre, Sulte and the northern boundary of the township of Huguenin.  The whole subject to the right of any beneficiary of the Agreement concerning James Bay and Northern Québec to request, if he is party to a suit, that any action brought by or against him be heard in the district of Abitibi and not in that of Saint-Maurice or that of Roberval."⟩,
  ⟨29, ["Saint-Maurice", "Québec"],
    "Sur le territoire compris dans les cantons de Biart, Bickerdike, Borgia, Chasseur, Chaumonot, Gendron, Laure, Lavoie, Lescarbot, Michaux, Papin, Perrault, Trudel et Rhodes.",
    "Over the territory comprised within the townships of Biart, Bickerdike, Borgia, Chasseur, Chaumonot, Gendron, Laure, Lavoie, Lescarbot, Michaux, Papin, Perrault, Trudel and Rhodes."⟩,
  ⟨30, ["Terrebonne", "Joliette"],
    "Sur le territoire de la Ville de Terrebonne.",
    "Over the territory of Ville de Terrebonne."⟩,
  ⟨31, ["Terrebonne", "Labelle"],
    "Sur le territoire de la Ville de Mont-Tremblant.",
    "Over the territory of Ville de Mont-Tremblant."⟩,
  ⟨32, ["Terrebonne", "Laval"],
    "Sur le territoire des municipalités de Pointe-Calumet et de Saint-Joseph -du-Lac et des villes de Sainte- Marthe-sur-le-Lac, Saint-Eustache, Deux-Montagnes, Boisbriand, Rosemère, Lorraine, Bois-des-Filion, Sainte-Anne-des-Plaines, Sainte-Thérèse et Terrebonne.",
    "Over the territory of the municipalities of Pointe-Calumet and Saint-Joseph-du-Lac and the cities or towns of Sainte-Marthe-sur-le-Lac, Saint-Eustache, Deux-Montagnes, Boisbriand, Rosemère, Lorraine, Bois-des-Filion, Sainte-Anne-des- Plaines, Sainte-Thérèse and Terrebonne."⟩
]

def districtsForRow (row : Nat) : List String :=
  match concurrentDistrictEntries.find? (fun entry => entry.row == row) with
  | some entry => entry.districts
  | none => []

def concurrentJurisdictionApplies (row : Nat) (district : String)
    (governingVersionVerified locationWithinDescribedTerritory : Prop) : Prop :=
  governingVersionVerified ∧ locationWithinDescribedTerritory ∧ district ∈ districtsForRow row

end QuebecLaw.CourtsOfJustice.ConcurrentDistrictJurisdiction
