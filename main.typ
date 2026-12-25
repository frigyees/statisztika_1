#import "lib/style.typ": style, front
#import "lib/cover.typ": cover

#set document(title: "Statisztika 1", author: "Max")
#show: style
#front(title: [Statisztika 1], subtitle: [Vizsgajegyzet],
  cover: cover[Statisztika 1])

#include "src/01-model.typ"
#include "src/02-order-statistics.typ"
#include "src/03-distributions-convergence.typ"
#include "src/04-sufficiency.typ"
#include "src/05-estimator-properties.typ"
#include "src/06-rao-blackwell.typ"
#include "src/07-estimation-methods.typ"
#include "src/08-hypothesis-testing.typ"
#include "src/09-one-sample-tests.typ"
#include "src/10-confidence-intervals.typ"
#include "src/11-two-sample-tests.typ"
#include "src/12-proportions.typ"
#include "src/13-kolmogorov-smirnov.typ"
#include "src/14-chi-square.typ"
#include "src/15-regression-anova.typ"
