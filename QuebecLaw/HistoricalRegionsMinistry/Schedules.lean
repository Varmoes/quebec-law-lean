namespace QuebecLaw.HistoricalRegionsMinistry.Schedules

structure ServiceAreaDescription where
  french : String
  english : String
  deriving DecidableEq, Repr

/-- Schedule A. Archived text of each development centre's area. -/
def archivedAreaDescription : String → Option ServiceAreaDescription
  | "Corporation de développement économique communautaire Côte-des-Neiges/Notre-Dame-de-Grâce" =>
      some ⟨"La partie du territoire de la Ville de Montréal correspondant à l’arrondissement Côte-des-Neiges/Notre-Dame-de-Grâce.",
        "The part of the territory of Ville de Montréal corresponding to the Côte-des-Neiges/Notre-Dame-de-Grâce borough."⟩
  | "Corporation de développement économique communautaire Ahuntsic-Cartierville" =>
      some ⟨"La partie du territoire de la Ville de Montréal correspondant à l’arrondissement Ahuntsic/Cartierville.",
        "The part of the territory of Ville de Montréal corresponding to the Ahuntsic/Cartierville borough."⟩
  | "CDEC Rosemont-Petite Patrie, Corporation de développement économique communautaire" =>
      some ⟨"La partie du territoire de la Ville de Montréal correspondant à l’arrondissement Rosemont/Petite-Patrie.",
        "The part of the territory of Ville de Montréal corresponding to the Rosemont/Petite-Patrie borough."⟩
  | "Corporation de développement économique communautaire (CDEC) Centre-Nord" =>
      some ⟨"La partie du territoire de la Ville de Montréal correspondant à l’arrondissement Villeray/Saint-Michel/Parc-Extension.",
        "The part of the territory of Ville de Montréal corresponding to the Villeray/Saint-Michel/Parc-Extension borough."⟩
  | "Corporation de développement économique communautaire Centre-Sud" =>
      some ⟨"La partie du territoire de la Ville de Montréal correspondant à l’arrondissement Plateau Mont-Royal, à l’exception du quadrilatère formé du boulevard Saint-Laurent, de la rue Sherbrooke Ouest, de la rue University et de l’avenue des Pins Ouest et la partie du territoire de la Ville de Montréal correspondant à la partie de l’arrondissement Ville-Marie située à l’est de la rue Saint-Denis et au nord de la rue Notre-Dame Est et des voies ferrées longeant la rue Port-de-Montréal.",
        "The part of the territory of Ville de Montréal corresponding to the Plateau Mont-Royal borough, except the quadrant formed by Saint-Laurent boulevard, Sherbrooke street west, University street and des Pins avenue west and the part of the territory of Ville de Montréal corresponding to the part of the Ville-Marie borough situated east of Saint-Denis street and north of Notre-Dame street east and the railway tracks along Port-de-Montréal street."⟩
  | "Société de développement économique de Rivière-des-Prairies et Pointe-aux-Trembles" =>
      some ⟨"La partie du territoire de la Ville de Montréal correspondant à l’arrondissement Rivière-des-Prairies/Pointe-aux-Trembles/Montréal-Est.",
        "The part of the territory of Ville de Montréal corresponding to the Rivière-des-Prairies/Pointe-aux-Trembles/Montréal-Est borough."⟩
  | "Regroupement pour la relance économique et sociale du Sud-Ouest de Montréal" =>
      some ⟨"La partie du territoire de la Ville de Montréal correspondant à l’arrondissement Sud-Ouest.",
        "The part of the territory of Ville de Montréal corresponding to the Sud-Ouest borough."⟩
  | "Corporation de développement de l’Est (CDEST) inc." =>
      some ⟨"La partie du territoire de la Ville de Montréal correspondant à l’arrondissement Mercier/Hochelaga-Maisonneuve.",
        "The part of the territory of Ville de Montréal corresponding to the Mercier/Hochelaga-Maisonneuve borough."⟩
  | "Société de développement économique (SDE) Ville-Marie" =>
      some ⟨"La partie du territoire de la Ville de Montréal correspondant à l’arrondissement Ville-Marie, à l’exception de la partie située à l’est de la rue Saint-Denis et au nord de la rue Notre-Dame Est et des voies ferrées longeant la rue Port-de-Montréal et la partie du territoire de la Ville de Montréal correspondant à la partie de l’arrondissement Plateau Mont-Royal comprise dans le quadrilatère formé du boulevard Saint-Laurent, de la rue Sherbrooke Ouest, de la rue University et de l’avenue des Pins Ouest.",
        "The part of the territory of Ville de Montréal corresponding to the Ville-Marie borough, except the part situated east of Saint-Denis street and north of Notre-Dame street east and the railway tracks along Port-de-Montréal street and the part of the territory of Ville de Montréal corresponding to the part of the Plateau Mont-Royal borough comprised in the quadrant formed by Saint-Laurent boulevard, Sherbrooke street west, University street and des Pins avenue west."⟩
  | "Corporation de relance économique et communautaire de Saint-Léonard" =>
      some ⟨"La partie du territoire de la Ville de Montréal correspondant à l’arrondissement Saint-Léonard.",
        "The part of the territory of Ville de Montréal corresponding to the Saint-Léonard borough."⟩
  | _ => none

/-- Geographical membership is verified against the archived description. -/
def historicalCentreServesLocation (centre : String) (description : ServiceAreaDescription)
    (verifiedWithinDescribedArea verifiedHistoricalScheduleApplies : Prop) : Prop :=
  verifiedHistoricalScheduleApplies ∧ archivedAreaDescription centre = some description ∧
    verifiedWithinDescribedArea

/-- Repeal schedule for S.Q. 1997, c. 91 as in force on April 1, 1998. -/
def repealScheduleRepealsSection (predecessorSection : Nat)
    (sectionInSpecifiedPredecessorEdition revisedChapterInForce
      verifiedHistoricalScheduleApplies : Prop) : Prop :=
  verifiedHistoricalScheduleApplies ∧ sectionInSpecifiedPredecessorEdition ∧ revisedChapterInForce ∧
    predecessorSection ≠ 57 ∧ predecessorSection ≠ 69

end QuebecLaw.HistoricalRegionsMinistry.Schedules
