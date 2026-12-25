// Two-sample u- and t-test, F-test
#import "../lib/style.typ": *
#import "../lib/notation.typ": *

= Kétmintás próbák <sec-two-sample>

#topic[Két kezelés összehasonlítása. Kétmintás u- és t-próba. F-próba.]

Két független normális mintát hasonlítunk össze, továbbra is az (M), (H), (S), (R), (D) séma szerint.

== Kétmintás u-próba (ismert szórások)

/ (M): $X_1, dots, X_(n_1) tilde cal(N)(mu_1, sigma_1^2)$ és $Y_1, dots, Y_(n_2) tilde cal(N)(mu_2, sigma_2^2)$ egymástól független FAE minták, ahol $sigma_1$ és $sigma_2$ ismert.

/ (H): $H_0: mu_1 = mu_2$, $H_1: mu_1 != mu_2$.

/ (S): $ u(uX, uY) = (Xbar - Ybar)/sqrt(sigma_1^2/n_1 + sigma_2^2/n_2) simH cal(N)(0, 1). $

/ (R): Az $Xbar tilde cal(N)(mu_1, sigma_1^2\/n_1)$ és az $Ybar tilde cal(N)(mu_2, sigma_2^2\/n_2)$ változó független, így a különbségük is normális:
  $ Xbar - Ybar tilde cal(N)(mu_1 - mu_2, thick sigma_1^2/n_1 + sigma_2^2/n_2). $
  A $H_0$ alatt a várható érték $0$, és a szórással osztva $cal(N)(0, 1)$ adódik.

/ (D): Elfogadjuk $H_0$‑t, ha $abs(u) < u_(1-epsilon\/2)$. Az egyoldali változat ugyanolyan, mint egy mintánál.

== Kétmintás t-próba (közös, ismeretlen szórás)

/ (M): $X_1, dots, X_(n_1) tilde cal(N)(mu_1, sigma^2)$ és $Y_1, dots, Y_(n_2) tilde cal(N)(mu_2, sigma^2)$ egymástól független FAE minták, közös, ismeretlen $sigma$ szórással.

/ (H): $H_0: mu_1 = mu_2$, $H_1: mu_1 != mu_2$.

/ (S): $ t(uX, uY) = (Xbar - Ybar)/sqrt((n_1 - 1) sXsq + (n_2 - 1) sYsq) sqrt((n_1 n_2 (n_1 + n_2 - 2))/(n_1 + n_2)) simH t(n_1 + n_2 - 2). $

/ (R): A $H_0$ alatt $Xbar - Ybar tilde cal(N)(0, sigma^2 (1/n_1 + 1/n_2))$, így
  $ Z = (Xbar - Ybar)/(sigma sqrt(1\/n_1 + 1\/n_2)) tilde cal(N)(0, 1). $
  Lukács (2) szerint $((n_1 - 1) sXsq)/sigma^2 tilde chi^2(n_1 - 1)$ és $((n_2 - 1) sYsq)/sigma^2 tilde chi^2(n_2 - 1)$. Ezek függetlenek, így az összegük $chi^2(n_1 + n_2 - 2)$ eloszlású, és Lukács (3) miatt $Z$‑től is független. A közös $sigma^2$ becslése az egyesített (_poolozott_) variancia, $((n_1 - 1) sXsq + (n_2 - 1) sYsq)/(n_1 + n_2 - 2)$. A $t$‑eloszlás definíciója szerint $Z$‑t a független $chi^2$‑változó és a szabadsági fok hányadosának gyökével osztjuk. Ez a fenti statisztikát adja, amelyből $sigma$ kiesik.

/ (D): Elfogadjuk $H_0$‑t, ha $abs(t) < t_(1-epsilon\/2) (n_1 + n_2 - 2)$.

== F-próba (két szórás összehasonlítása)

/ (M): $X_1, dots, X_(n_1) tilde cal(N)(mu_1, sigma_1^2)$ és $Y_1, dots, Y_(n_2) tilde cal(N)(mu_2, sigma_2^2)$ egymástól független FAE minták, minden paraméter ismeretlen.

/ (H): $H_0: sigma_1 = sigma_2$, $H_1: sigma_1 != sigma_2$.

/ (S): $ F(uX, uY) = sXsq/sYsq simH F(n_1 - 1, n_2 - 1). $

/ (R): Lukács (2) szerint $((n_1 - 1) sXsq)/sigma_1^2 tilde chi^2(n_1 - 1)$ és $((n_2 - 1) sYsq)/sigma_2^2 tilde chi^2(n_2 - 1)$, és ezek függetlenek. Az $F$‑eloszlás definíciója szerint
  $ (sXsq\/sigma_1^2)/(sYsq\/sigma_2^2) tilde F(n_1 - 1, n_2 - 1). $
  A $H_0$ alatt a szórások kiesnek, és az $sXsq\/sYsq$ hányados marad. Ha a két variancia ugyanaz, akkor a hányados $1$ körül van, így az $1$‑től való nagy eltérés mindkét irányban $H_0$ ellen szól.

/ (D): Elutasítjuk $H_0$‑t, ha $F < F_(epsilon\/2) (n_1 - 1, n_2 - 1)$ vagy $F > F_(1-epsilon\/2) (n_1 - 1, n_2 - 1)$. A két farok valószínűsége együtt $epsilon$.
