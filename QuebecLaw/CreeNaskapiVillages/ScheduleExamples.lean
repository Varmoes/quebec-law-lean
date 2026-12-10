import QuebecLaw.CreeNaskapiVillages.Schedule

namespace QuebecLaw.CreeNaskapiVillages.Schedule

example : versionDate .chapterAsInForceJune1979 = 19790601 := rfl

example : versionDate .section1Paragraph4_1 = 19811231 := rfl

example : versionDate .section14LastTwoParagraphs = 19811231 := rfl

example : repealTriggered .chapterAsInForceJune1979 True False := trivial

example : ¬ repealTriggered .section9_1 True False := id

example : repealTriggered .section1Paragraph15_1 True True := trivial

end QuebecLaw.CreeNaskapiVillages.Schedule
