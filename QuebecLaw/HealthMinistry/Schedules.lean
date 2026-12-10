namespace QuebecLaw.HealthMinistry

def scheduleRepealsPreviousChapter
    (revisedChapterInForce applicableHistoricalChapter : Prop) : Prop :=
  revisedChapterInForce ∧ applicableHistoricalChapter

end QuebecLaw.HealthMinistry
