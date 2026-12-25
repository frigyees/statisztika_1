// Large-sample test for two proportions
#import "../lib/style.typ": *
#import "../lib/notation.typ": *

= Arányok próbája <sec-proportions>

#topic[Hipotézisvizsgálat populációs arányokra nagy minták alapján.]

Két csoportban ugyanannak a tulajdonságnak az előfordulási arányát hasonlítjuk össze.

/ (M): $X_1, dots, X_(n_1) tilde Bern(p_1)$ és $Y_1, dots, Y_(n_2) tilde Bern(p_2)$ egymástól független FAE minták, $n_1$ és $n_2$ nagy. Legyen $X = sum_i X_i tilde Bin(n_1, p_1)$ és $Y = sum_j Y_j tilde Bin(n_2, p_2)$, a relatív gyakoriságok pedig $r_1 = X\/n_1$ és $r_2 = Y\/n_2$.

/ (H): $H_0: p_1 = p_2$, $H_1: p_1 != p_2$.

/ (S): $ u = (r_1 - r_2)/sqrt((r_1 (1 - r_1))/n_1 + (r_2 (1 - r_2))/n_2) approxH cal(N)(0, 1). $

/ (R): Az $r_i$ független Bernoulli-változók átlaga, ezért a Moivre--Laplace-tétel (a centrális határeloszlás-tétel binomiális esete) szerint nagy $n_i$‑re közelítőleg normális. Így $r_1 - r_2$ is közelítőleg normális, és
  $ EE(r_1 - r_2) = p_1 - p_2, quad quad Var(r_1 - r_2) = (p_1 (1 - p_1))/n_1 + (p_2 (1 - p_2))/n_2. $
  A $H_0$ alatt $EE(r_1 - r_2) = 0$. A szórást a megfigyelt $r_i$ értékekkel becsüljük, és ezzel standardizálva közelítőleg $cal(N)(0, 1)$ eloszlást kapunk. Innen a kétoldali u-próba sémáját követjük.

/ (D): Elfogadjuk $H_0$‑t, ha $abs(u) < u_(1-epsilon\/2)$.
