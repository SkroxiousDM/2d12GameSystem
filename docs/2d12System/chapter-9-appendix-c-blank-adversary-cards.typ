#import "common.typ": *
#import "blank-adversary-card.typ": blank-adversary-card-grid

#chapter("Blank Adversary Cards",
  [Four blank cards on one portrait page. Copy the page and fill in a card for each adversary. The fields follow Adversaries @adv-card; Threat always equals Grit.],
  numbered: false, label-text: "Appendix C")

#page[
  == Four Cards <app-blank-adversary-cards>
  #blank-adversary-card-grid(
    (ink: ink, ash: ash, brass: brass, dust: dust, moon: moon, field-bg: paper.lighten(40%),
      body-font: body-font, display-font: display-font),
    height: 105mm, column-gutter: 5mm)
]
