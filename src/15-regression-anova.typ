// Theoretical and linear regression, one-way ANOVA
#import "../lib/style.typ": *
#import "../lib/notation.typ": *

= Regresszió és varianciaanalízis <sec-regression>

#topic[Elméleti és lineáris regresszió. Egyszempontos varianciaanalízis.]

== Elméleti regresszió

A regresszió alapkérdése, hogy egy $X$ változó értékének ismeretében mi a legjobb előrejelzés egy vele kapcsolatban álló $Y$ változóra. A legjobb előrejelzésen itt a négyzetes hibát minimalizálót értjük.

#definition(name: [Regressziós függvény])[
  Az $Y$ változó $X$‑re vonatkozó _regressziós függvénye_ az $r(x) = EE(Y | X = x)$ feltételes várható érték.
]

#proposition(name: [A regressziós függvény optimalitása])[
  Ha $EE(Y^2) < oo$, akkor a regressziós függvény minimalizálja a négyzetes előrejelzési hibát, azaz minden mérhető $g$‑re
  $ EE((Y - g(X))^2) >= EE((Y - r(X))^2). $
  Egyenlőség pontosan akkor áll, ha $g(X) = r(X)$ m.b.
]

#proof[
  Ha $EE(g(X)^2) = oo$, akkor a bal oldal végtelen, és az állítás igaz. Különben adjuk hozzá és vonjuk ki $r(X)$‑et:
  $ EE((Y - g(X))^2) = EE((Y - r(X))^2) + 2 thin EE[(Y - r(X))(r(X) - g(X))] + EE((r(X) - g(X))^2). $
  A kereszttagra a teljes várható érték tételét alkalmazzuk, az $X$ szerinti feltétellel. Az $r(X) - g(X)$ az $X$ függvénye, ezért a feltételes várható érték elé kiemelhető:
  $ EE[(Y - r(X))(r(X) - g(X))] = EE[(r(X) - g(X)) thin underbrace(EE(Y - r(X) | X), = thin EE(Y | X) - r(X) thin = thin 0)] = 0. $
  Tehát
  $ EE((Y - g(X))^2) = EE((Y - r(X))^2) + EE((r(X) - g(X))^2), $
  ahol a jobb oldal második tagja nemnegatív, és pontosan akkor $0$, ha $g(X) = r(X)$ m.b.
]

*Intuíció.* A feltételes várható érték az $X$‑nek az a függvénye, amely négyzetes értelemben a legjobban követi $Y$‑t. Ugyanezzel a minimumtulajdonsággal rendelkezik az átlag egy számhalmazra (Steiner-formula), itt azonban a tulajdonság $X$ minden értékére külön-külön teljesül.

== Lineáris regresszió lineáris algebrai leírása

#keep[
  A gyakorlatban $r(x)$‑et lineárisnak tételezzük fel, és mátrixalakban írjuk:
  $ uY = bX bbeta + beps, quad quad uY in RR^n, quad bX in RR^(n times p) "teljes oszloprangú", quad bbeta in RR^p. $
]
Itt $uY$ a megfigyelt válaszok vektora, $bX$ a rögzített, ismert _tervmátrix_, amelynek soraiban a magyarázó változók értékei állnak, $bbeta$ az ismeretlen együtthatók vektora, $beps$ pedig a hibatag.

#definition(name: [Legkisebb négyzetek (OLS) becslése])[
  A $bbeta$ _legkisebb négyzetes becslése_
  $ bhat = argmin_(bbeta in RR^p) norm(uY - bX bbeta)^2. $
]

#theorem(name: [Normálegyenlet])[
  Ha $bX$ teljes oszloprangú, akkor a minimumhely egyértelmű, és
  $ bX^tp bX thin bhat = bX^tp uY, quad "azaz" quad bhat = (bX^tp bX)^(-1) bX^tp uY. $
]

#proof[
  A célfüggvény $Q(bbeta) = norm(uY - bX bbeta)^2 = (uY - bX bbeta)^tp (uY - bX bbeta)$, amelynek gradiense $nabla Q = -2 bX^tp (uY - bX bbeta)$. A gradiens zérushelye a normálegyenletet adja. Mivel $bX$ teljes oszloprangú, $bX^tp bX$ pozitív definit, tehát invertálható. A megoldás ezért egyértelmű, és $Q$ konvexitása miatt valóban minimumhely.
]

*Geometriai jelentés.* Az illesztett értékek $hat(uY) = bX bhat = bH uY$, ahol $bH = bX (bX^tp bX)^(-1) bX^tp$ az $"Im"(bX)$ altérre vetítő szimmetrikus, idempotens _kalapmátrix_ ($bH^2 = bH = bH^tp$). Az OLS-becslés tehát merőlegesen vetíti $uY$‑t a magyarázó változók által kifeszített altérre, és az $uY - hat(uY)$ _reziduum_ merőleges erre az altérre. Az $uY$ ilyen felbontása két merőleges komponensre a Pitagorasz-tétel statisztikai megfelelője.

=== Valószínűségi modellfeltevések

A becslés tulajdonságai attól függnek, mit teszünk fel a hibáról.
- _Gauss--Markov-feltevések:_ $EE(beps) = bzero$, azaz a modell helyes, és $Cov(beps) = sigma^2 bI$, azaz a hibák azonos szórásúak (_homoszkedaszticitás_) és korrelálatlanok. Ekkor $bhat$ torzítatlan, és $Cov(bhat) = sigma^2 (bX^tp bX)^(-1)$.
- _Normális modell:_ $beps tilde cal(N)(bzero, sigma^2 bI)$. Ez a Gauss--Markov-feltevéseknél erősebb. Ekkor $bhat tilde cal(N)(bbeta, sigma^2 (bX^tp bX)^(-1))$, és az együtthatókra egzakt $t$- és $F$‑próbák adódnak.

#theorem(name: [Gauss--Markov])[
  A Gauss--Markov-feltevések mellett tetszőleges $ba^tp bbeta$ lineáris kombináció lineáris torzítatlan becslései közül az $ba^tp bhat$ OLS-becslés a legkisebb szórású. Röviden: az OLS-becslés BLUE (best linear unbiased estimator).
]

#remark[
  A Gauss--Markov-tételhez nem kell normalitás, mert csak az első két momentumot használja. A normalitás a próbák egzakt eloszlásához szükséges. A tétel a lineáris torzítatlan becslések között állít optimalitást, és nem az összes becslés között.
]

== Egyszempontos varianciaanalízis (ANOVA)

Az ANOVA $k$ csoport (kezelés) várható értékét egyidejűleg hasonlítja össze, tehát a kétmintás t-próba kiterjesztése $k$ csoportra. Ha minden párra külön t-próbát végeznénk, akkor az elsőfajú hibák felhalmozódnának. Az ANOVA ezt egyetlen próbával kerüli el.

/ (M): A $k$ csoport közül a $j$‑edikben $n_j$ megfigyelés van, $Y_(i j) = mu_j + epsilon_(i j)$, ahol az $epsilon_(i j) tilde cal(N)(0, sigma^2)$ hibák függetlenek ($i = 1, dots, n_j$). Az összlétszám $N = sum_j n_j$.

/ (H): $H_0: mu_1 = dots = mu_k$ (nincs csoporthatás), $H_1:$ van két eltérő $mu_j$.

/ (S): Jelölje $overline(Y)_(j dot) = 1/n_j sum_i Y_(i j)$ a csoportátlagot és $overline(Y)_(dot dot) = 1/N sum_(j,i) Y_(i j)$ a teljes átlagot. A próbastatisztika
  $ F = (S S_B\/(k - 1))/(S S_W\/(N - k)) simH F(k - 1, N - k), $
  ahol $S S_B$ a csoportközi, $S S_W$ a csoporton belüli négyzetösszeg.

/ (R): A teljes négyzetösszeg csoportközi és csoporton belüli részre bomlik:
  $ underbrace(sum_(j,i) (Y_(i j) - overline(Y)_(dot dot))^2, S S_T) = underbrace(sum_j n_j (overline(Y)_(j dot) - overline(Y)_(dot dot))^2, S S_B "(csoportközi)") + underbrace(sum_(j,i) (Y_(i j) - overline(Y)_(j dot))^2, S S_W "(csoporton belüli)"). $
  A felbontás igazolásához írjuk fel az $Y_(i j) - overline(Y)_(dot dot) = (Y_(i j) - overline(Y)_(j dot)) + (overline(Y)_(j dot) - overline(Y)_(dot dot))$ egyenlőséget, emeljük négyzetre, és összegezzünk. A kereszttag csoportonként
  $ 2 (overline(Y)_(j dot) - overline(Y)_(dot dot)) sum_i (Y_(i j) - overline(Y)_(j dot)) = 0, $
  mert a csoportátlagtól vett eltérések összege $0$. Marad a két négyzetösszeg.

  A normális modellben $H_0$ alatt $(S S_W)/sigma^2 tilde chi^2(N - k)$ és $(S S_B)/sigma^2 tilde chi^2(k - 1)$ függetlenek, amit a Lukács-tételhez hasonló felbontás ad. Az $F$‑statisztika e két változó szabadsági fokkal normált hányadosa, ezért $F(k - 1, N - k)$ eloszlású. Ha $H_0$ igaz, akkor a csoportátlagok szóródása ugyanakkora varianciát tükröz, mint a csoporton belüli zaj, így $F approx 1$. Ha a csoportok várható értékei különböznek, akkor $S S_B$ megnő, és $F$ nagy lesz.

/ (D): Elutasítjuk $H_0$‑t, ha $F >= F_(1-epsilon) (k - 1, N - k)$. A próba jobb oldali, mert csak a nagy $F$ utal csoporthatásra.

== Az ANOVA és a lineáris regresszió kapcsolata

Az egyszempontos ANOVA a lineáris regresszió speciális esete indikátorváltozókkal (_dummy változókkal_). Írjuk a modellt
$ Y_(i j) = sum_(l=1)^k mu_l thin ind["a megfigyelés az" l"-edik csoportban van"] + epsilon_(i j) $
alakban. A $bX$ tervmátrix oszlopai tehát a csoporttagság indikátorai, az együtthatóvektor pedig $bbeta = (mu_1, dots, mu_k)^tp$. Ekkor a következők igazak.
- Az OLS-becslés a csoportátlag, $hat(mu)_j = overline(Y)_(j dot)$, mert a normálegyenlet csoportonként szétesik.
- A reziduális négyzetösszeg $norm(uY - bX bhat)^2 = S S_W$, a modell által magyarázott rész $S S_B$.
- A $H_0: mu_1 = dots = mu_k$ hipotézis a regressziós modell lineáris megszorítása, amelynek $F$‑próbája azonos az ANOVA $F$‑próbájával.

Ha a modellt tengelymetszettel és $k - 1$ indikátorral paraméterezzük, akkor az ANOVA $F$‑próbája a regresszió globális $F$‑próbája, amely a magyarázott és a maradék variancia normált hányadosán alapul. A regresszió és a varianciaanalízis tehát ugyanannak a lineáris modellnek két nézőpontja. A regresszióban jellemzően folytonosak, az ANOVA-ban kategorikusak a magyarázó változók.
