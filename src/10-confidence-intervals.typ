// Confidence intervals, duality with tests
#import "../lib/style.typ": *
#import "../lib/notation.typ": *

= Konfidenciaintervallumok <sec-confidence>

#topic[Konfidenciaintervallum a normális eloszlás várható értékére és szórására. Kapcsolat a hipotézisvizsgálattal.]

A pontbecslés egyetlen számot ad. A konfidenciaintervallum egy tartományt ad, amely előírt valószínűséggel tartalmazza az ismeretlen paramétert.

#definition(name: [Konfidenciaintervallum])[
  A $(T_1 (uX), T_2 (uX))$ statisztikapár _legalább $1-epsilon$ szintű konfidenciaintervallum_ $Psi(vt)$‑ra, ha
  $ PP_vt (T_1 (uX) < Psi(vt) < T_2 (uX)) >= 1 - epsilon quad quad forall vt in Theta. $
]

Itt nem a paraméter véletlen, hanem az intervallum végpontjai, mert azok az adattól függenek. Az $1 - epsilon$ szint azt jelenti, hogy az eljárást sokszor megismételve az intervallum az eseteknek legalább $1-epsilon$ hányadában lefedi az igazi értéket.

== Várható érték, ismert szórás

/ (M): $X_1, dots, X_n tilde cal(N)(mu, sigma_0^2)$ FAE minta, ahol $sigma_0$ ismert.

/ (R): Az intervallumot $Xbar plus.minus r_epsilon$ alakban keressük. Lukács (1) miatt $(Xbar - mu)/(sigma_0\/sqrt(n)) tilde cal(N)(0, 1)$, ezért
  $ PP_mu (abs(Xbar - mu) < r_epsilon) = PP_mu (abs((Xbar - mu)/(sigma_0\/sqrt(n))) < r_epsilon/(sigma_0\/sqrt(n))) = 2 Phi((r_epsilon sqrt(n))/sigma_0) - 1. $
  Ennek $1 - epsilon$‑nal kell egyenlőnek lennie, amiből $(r_epsilon sqrt(n))/sigma_0 = u_(1-epsilon\/2)$, tehát $r_epsilon = (u_(1-epsilon\/2) thin sigma_0)/sqrt(n)$.

#keep[
  Az intervallum
  $ (Xbar - (u_(1-epsilon\/2) thin sigma_0)/sqrt(n), quad Xbar + (u_(1-epsilon\/2) thin sigma_0)/sqrt(n)). $
]

== Várható érték, ismeretlen szórás

/ (M): $X_1, dots, X_n tilde cal(N)(mu, sigma^2)$ FAE minta, ahol $sigma$ ismeretlen.

/ (R): A levezetés azonos, de a _pivot_, azaz a paramétertől nem függő eloszlású mennyiség most $(Xbar - mu)/(sc\/sqrt(n)) tilde t(n-1)$ (@sec-t-test). Ezért $u_(1-epsilon\/2)$ helyére $t_(1-epsilon\/2) (n-1)$, $sigma_0$ helyére $sc$ kerül.

#keep[
  Az intervallum
  $ (Xbar - (t_(1-epsilon\/2) (n-1) thin sc)/sqrt(n), quad Xbar + (t_(1-epsilon\/2) (n-1) thin sc)/sqrt(n)). $
]
Nagy mintára ($n gt.tilde 30$) $t_(1-epsilon\/2) (n-1) approx u_(1-epsilon\/2)$, így a két képlet kvantilisei között alig van különbség.

== Konfidenciaintervallum a szórásnégyzetre

/ (M): $X_1, dots, X_n tilde cal(N)(mu, sigma^2)$ FAE minta, mindkét paraméter ismeretlen.

/ (R): Lukács (2) szerint $((n-1) scsq)/sigma^2 tilde chi^2(n-1)$ pivot. Mivel a $chi^2$‑eloszlás aszimmetrikus, két különböző kvantilis közé szorítjuk:
  $ PP(chi^2_(epsilon\/2) (n-1) < ((n-1) scsq)/sigma^2 < chi^2_(1-epsilon\/2) (n-1)) = 1 - epsilon. $
  Az egyenlőtlenségeket $sigma^2$‑re rendezzük. A reciprokképzés megfordítja a relációkat, ezért a nagyobb kvantilis az alsó végpontba kerül.

#keep[
  Az intervallum
  $ (((n-1) scsq)/(chi^2_(1-epsilon\/2) (n-1)), quad ((n-1) scsq)/(chi^2_(epsilon\/2) (n-1))). $
]
Ez a $chi^2$‑eloszlás ferdesége miatt nem szimmetrikus $scsq$ körül.

== Kapcsolat a hipotézisvizsgálattal

Az $1-epsilon$ szintű kétoldali konfidenciaintervallum és az $epsilon$ terjedelmű kétoldali próba _duális_ egymással. A $mu_0$ érték pontosan akkor esik a konfidenciaintervallumba, ha a $H_0: mu = mu_0$ hipotézist $epsilon$ szinten elfogadnánk. Mindkettő ugyanabból az egyenlőtlenségből származik:
$ abs((Xbar - mu_0)/(sc\/sqrt(n))) < t_(1-epsilon\/2) (n-1). $
A próbánál $mu_0$ adott és $Xbar$ ingadozik, az intervallumnál $Xbar$ adott és $mu_0$ fut végig a lehetséges értékeken. A konfidenciaintervallum tehát az összes el nem utasított $mu_0$ halmaza.
