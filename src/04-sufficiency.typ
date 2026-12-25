// Likelihood, sufficiency, minimal sufficiency, completeness,
// exponential family
#import "../lib/style.typ": *
#import "../lib/notation.typ": *

= Elégségesség és teljesség <sec-sufficiency>

#topic[Elégséges statisztika és likelihood függvény. Minimális elégséges statisztika. Teljesség. Exponenciális eloszláscsalád.]

Legyen $(cal(X), cal(A), cal(P))$ dominált, identifikálható, paraméteres mező, $cal(P) = {PP_vt : vt in Theta}$, és legyen $X_1, dots, X_n tilde PP_vt$ FAE minta.

== Likelihood függvény

#definition(name: [Likelihood függvény])[
  Rögzített $ux = (x_1, dots, x_n)$ realizáció mellett a _likelihood függvény_ a paraméter függvénye:
  $ Lik_vt (ux) = cases(
      product_(i=1)^n PP_vt (X_i = x_i)\, quad & "diszkrét esetben,",
      product_(i=1)^n f_vt (x_i)\, & "abszolút folytonos esetben.",
      gap: #0.9em) $
]

*Intuíció.* A képlet ugyanaz, mint az együttes súly- vagy sűrűségfüggvényé, de a szerepe fordított. Az együttes sűrűségben $vt$ rögzített és $ux$ a változó, tehát azt írja le, hogy adott eloszlás mellett mennyire valószínű az adat. A likelihoodban a megfigyelt $ux$ rögzített és $vt$ a változó, tehát azt írja le, hogy az egyes $vt$ paraméterek mellett mennyire valószínű a ténylegesen látott adat. Diszkrét esetben $Lik_vt (ux)$ pontosan az $ux$ realizáció valószínűsége $vt$ mellett. Abszolút folytonos esetben közelítőleg arányos annak valószínűségével, hogy a realizáció $ux$ egy kis környezetébe esik. A likelihood tehát aszerint rangsorolja a $vt$ értékeket, hogy mennyire jól magyarázzák a megfigyelt adatot. Ez a maximum likelihood becslés és a Neyman--Pearson-próba közös alapja.

== Elégségesség

#definition(name: [Elégséges statisztika])[
  A $T = T(uX)$ statisztika _elégséges_ a $vt$ paraméterre, ha $uX$ feltételes eloszlása a ${T(uX) = t}$ feltétel mellett nem függ $vt$‑tól, minden olyan $t$‑re, amelyre a feltétel értelmes.
] <def-suff>

*Intuíció.* Az elégséges $T$ minden, a $vt$‑ra vonatkozó információt magába sűrít. Ha ismerjük $T$ értékét, akkor az adat fennmaradó részletei már semmit nem árulnak el $vt$‑ról, mert a feltételes eloszlásuk paraméterfüggetlen. A teljes minta helyett tehát információveszteség nélkül elég $T$‑t megőrizni.

Diszkrét esetben $T$ pontosan akkor elégséges, ha $T(ux) = t$ esetén a
$ PP_vt (uX = ux | T(uX) = t) = (Lik_vt (ux))/(PP_vt (T(uX) = t)) $
hányados nem függ $vt$‑tól. Ha $T(ux) != t$, akkor a feltételes valószínűség $0$.

#theorem(name: [Neyman--Fisher-faktorizáció])[
  A $T(uX)$ statisztika pontosan akkor elégséges $vt$‑ra, ha a likelihood szorzattá bomlik:
  $ Lik_vt (ux) = g_vt (T(ux)) dot h(ux) quad quad forall vt in Theta, thick forall ux in cal(X), $
  ahol $g_vt >= 0$ az adattól csak a $T(ux)$ értéken keresztül függ, $h >= 0$ pedig egyáltalán nem függ $vt$‑tól.
] <thm-factor>

A gyakorlatban ezt a tételt használjuk, mert nem kell feltételes eloszlást számolni, elég a likelihoodot a fenti alakra hozni. A $vt$‑tól függő tényező az adattól csak $T$‑n keresztül függhet.

#example(name: [Poisson])[
  Ha $X_i tilde cal(P)(lambda)$, akkor
  $ Lik_lambda (ux) = product_(i=1)^n (lambda^(x_i) e^(-lambda))/(x_i !) = underbrace(e^(-n lambda) thin lambda^(sum_i x_i), g_lambda (sum_i x_i)) dot underbrace(product_i 1/(x_i !), h(ux)), $
  így $T = sum_i X_i$, és vele egyenértékűen $Xbar$, elégséges. Ez közvetlenül is ellenőrizhető. Mivel $sum_i X_i tilde cal(P)(n lambda)$, a $T(ux) = t$ esetben
  $ PP_lambda (uX = ux mid(|) sum_i X_i = t) = (product_i lambda^(x_i) e^(-lambda) \/ x_i !)/((n lambda)^t e^(-n lambda) \/ t!) = t!/(n^t product_i x_i !), $
  és ez valóban nem függ $lambda$‑tól.
]

#example(name: [Egyenletes eloszlás])[
  Ha $X_i tilde cal(U)[a, b]$, akkor
  $ Lik_(a,b) (ux) = (b-a)^(-n) thin ind[a <= xos(1)] thin ind[xos(n) <= b]. $
  A likelihood az adattól csak a két szélső rendezett elemen át függ, így az $(os(1), os(n))$ pár elégséges $(a, b)$‑re.
]

#example(name: [Normális])[
  Ha $X_i tilde cal(N)(mu, sigma^2)$, akkor a Steiner-formula szerint $sum_i (x_i - mu)^2 = n snsq + n (xbar - mu)^2$, így
  $ Lik_(mu, sigma^2) (ux) = (2 pi sigma^2)^(-n\/2) exp(-1/(2 sigma^2) (n snsq + n (xbar - mu)^2)). $
  Ez az adattól csak $xbar$‑on és $snsq$‑en át függ. Tehát $(Xbar, snsq)$, és vele egyenértékűen $(sum_i X_i, sum_i X_i^2)$, elégséges $(mu, sigma^2)$‑re.
]

== Minimális elégségesség

Több elégséges statisztika is van, hiszen maga a teljes minta is az. Közülük a legtömörebbet keressük.

#definition(name: [Alárendeltség, minimális elégségesség])[
  $T_1$ _alárendeltje_ $T_2$‑nek, jelben $T_1 prec.eq T_2$, ha van olyan mérhető $v$ függvény, amelyre $T_1 = v(T_2)$. Ekkor $T_1$ kiszámítható $T_2$‑ből, tehát legalább annyira tömör. A $T$ elégséges statisztika _minimális elégséges_, ha minden elégséges statisztikának alárendeltje. Ez a lehető legnagyobb adatredukció információveszteség nélkül.
]

#proposition(name: [Lehmann--Scheffé-kritérium])[
  $T$ pontosan akkor minimális elégséges, ha minden $ux, uy$ realizációpárra
  $ (Lik_vt (ux))/(Lik_vt (uy)) "nem függ" vt"-tól" quad <==> quad T(ux) = T(uy). $
] <prop-ls>

#proof[
  Tegyük fel, hogy $T$‑re teljesül a feltétel.

  _Elégségesség._ A @thm-factor szerint elég a likelihoodot $g_vt (T(ux)) h(ux)$ alakra hozni. Válasszunk $T$ minden szinthalmazában egy $ux_0$ reprezentánst. Ha $ux$ ugyanabban a szinthalmazban van, akkor $T(ux) = T(ux_0)$, így a feltétel szerint a $h(ux) := Lik_vt (ux) \/ Lik_vt (ux_0)$ hányados nem függ $vt$‑tól. A $g_vt (T(ux)) := Lik_vt (ux_0)$ jelöléssel ekkor $Lik_vt (ux) = g_vt (T(ux)) h(ux)$.

  _Minimalitás._ Legyen $T'$ tetszőleges elégséges statisztika, amelynek faktorizációja $Lik_vt (ux) = g'_vt (T'(ux)) h'(ux)$. Ha $T'(ux) = T'(uy)$, akkor
  $ (Lik_vt (ux))/(Lik_vt (uy)) = (g'_vt (T'(ux)) thin h'(ux))/(g'_vt (T'(uy)) thin h'(uy)) = (h'(ux))/(h'(uy)) $
  nem függ $vt$‑tól, így a feltétel szerint $T(ux) = T(uy)$. Tehát $T$ konstans $T'$ minden szinthalmazán, vagyis $T = v(T')$ alkalmas $v$‑vel. Mivel ez minden elégséges $T'$‑re igaz, $T$ minimális elégséges.

  _Megfordítás._ Legyen $T$ minimális elégséges, és legyen $T_0$ az a statisztika, amely két realizációhoz pontosan akkor rendeli ugyanazt az értéket, ha a likelihood-hányadosuk nem függ $vt$‑tól. Az eddigiek szerint $T_0$ is minimális elégséges, ezért $T$ és $T_0$ kölcsönösen egymás függvényei. Szinthalmazaik tehát azonosak, így a feltétel $T$‑re is teljesül.
]

*Intuíció.* A kritérium szerint $T$ pontosan akkor mos össze két realizációt, ha azok a paraméterre nézve megkülönböztethetetlenek, azaz a likelihood-hányadosuk nem függ $vt$‑tól. Így $T$ nem dob el lényeges információt, és fölöslegeset sem tart meg.

== Teljesség

#definition(name: [Teljesség])[
  A $T$ statisztika (pontosabban az eloszlásainak családja) _teljes_, ha minden mérhető $g$ függvényre
  $ EE_vt (g(T)) = 0 quad forall vt in Theta quad ==> quad PP_vt (g(T) = 0) = 1 quad forall vt in Theta. $
] <def-complete>

*Intuíció.* A teljesség azt jelenti, hogy $T$ eloszláscsaládja elég gazdag. A $T$‑nek a konstans $0$ az egyetlen olyan függvénye, amelynek a várható értéke minden $vt$‑ra $0$. Ebből egyértelműség következik. Ha $T$ két függvénye ugyanarra a mennyiségre torzítatlan becslés, akkor a különbségük várható értéke azonosan $0$, tehát maga a különbség is $0$. Teljesség mellett tehát legfeljebb egy olyan torzítatlan becslés van, amely $T$ függvénye. Ezen múlik a Rao--Blackwell--Kolmogorov-tétel egyértelműségi állítása (@thm-rbk).

#theorem(name: [Teljesség és minimalitás])[
  Ha $T$ teljes és elégséges, akkor minimális elégséges is.
] <thm-complete-minimal>

#proof[
  Legyen $T_0$ minimális elégséges statisztika, amelynek létezése dominált mezőn garantált. Mivel $T$ elégséges, $T_0$ alárendeltje $T$‑nek, azaz $T_0 = v(T)$ alkalmas mérhető $v$‑vel. Tekintsük a
  $ g(T) := T - EE_vt (T | T_0) $
  függvényt. Mivel $T_0$ elégséges, a feltételes várható érték nem függ $vt$‑tól, tehát $g(T)$ valóban statisztika, és $T_0 = v(T)$ miatt $T$ függvénye. A várható értéke minden $vt$‑ra
  $ EE_vt (g(T)) = EE_vt (T) - EE_vt (EE_vt (T | T_0)) = 0. $
  A $T$ teljessége miatt $g(T) = 0$ m.b., azaz $T = EE_vt (T | T_0) = v'(T_0)$ alkalmas $v'$‑vel. Tehát $T$ is alárendeltje $T_0$‑nak. A $T$ és a $T_0$ így kölcsönösen egymás függvényei, ezért $T$ is minimális elégséges.
]

== Exponenciális eloszláscsalád

#definition(name: [Exponenciális család])[
  A ${PP_vt}$ család _$k$‑paraméteres exponenciális család_, ha a sűrűség (vagy súlyfüggvény) felírható
  $ f_vt (x) = h(x) thin c(vt) thin exp(sum_(j=1)^k w_j (vt) thin t_j (x)) $
  alakban, ahol $h$ és $t_j$ csak az adattól, $c$ és $w_j$ csak a paramétertől függ.
] <def-exp>

Az $n$ elemű minta likelihoodja ekkor
$ Lik_vt (ux) = (product_i h(x_i)) thin c(vt)^n thin exp(sum_(j=1)^k w_j (vt) sum_(i=1)^n t_j (x_i)), $
amiből a @thm-factor szerint a
$ T(uX) = (sum_(i=1)^n t_1 (X_i), dots, sum_(i=1)^n t_k (X_i)) $
statisztika elégséges. Ha a ${(w_1 (vt), dots, w_k (vt)) : vt in Theta}$ képhalmaz tartalmaz egy $k$‑dimenziós nyílt téglát (_teljes rangú_ eset), akkor $T$ teljes is.

A Poisson-, az exponenciális és a normális eloszlások családja exponenciális. Az $cal(U)[a, b]$ család nem az, mert a sűrűség tartója az $ind[a <= x <= b]$ tényezőn keresztül függ a paramétertől, és ez a tényező nem írható a fenti alakba.
