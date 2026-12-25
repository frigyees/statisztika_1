// Hypothesis testing, power function, Neyman--Pearson lemma
#import "../lib/style.typ": *
#import "../lib/notation.typ": *

= Hipotézisvizsgálat <sec-testing>

#topic[Statisztikai hipotézisvizsgálat. Erőfüggvény. Neyman--Pearson-lemma.]

== Alapfogalmak

A hipotézisvizsgálat célja eldönteni, hogy az adat összeegyeztethető-e egy előzetes feltevéssel. Legyen $uX = (X_1, dots, X_n)$ FAE minta. Paraméteres próbánál a _nullhipotézis_ és az _alternatíva_ a paramétertér egy partícióját adja:
$ H_0: vt in Theta_0, quad quad H_1: vt in Theta_1, quad quad Theta_0 inter Theta_1 = emptyset, quad Theta_0 union Theta_1 = Theta. $
Ha $|Theta_0| = 1$, akkor a nullhipotézis _egyszerű_, különben _összetett_. A döntést egy $T(uX)$ _próbastatisztikára_ alapozzuk, amelynek a $H_0$ alatti eloszlását ismerjük. A mintateret az $cal(X)_e$ _elfogadási_ és az $cal(X)_k$ _kritikus_ tartományra osztjuk fel ($cal(X)_e inter cal(X)_k = emptyset$, $cal(X)_e union cal(X)_k = cal(X)$). Ha $ux in cal(X)_k$, akkor $H_0$‑t elutasítjuk. A kritikus tartomány tipikusan $cal(X)_k = {ux : T(ux) >= c_epsilon}$ alakú.

#definition(name: [Hibák, terjedelem, erőfüggvény])[
  - _Elsőfajú hibát_ követünk el, ha $H_0$ igaz, mégis elutasítjuk. Valószínűsége $PP_vt (uX in cal(X)_k)$, ahol $vt in Theta_0$.
  - _Másodfajú hibát_ követünk el, ha $H_0$ hamis, mégis elfogadjuk. Valószínűsége $PP_vt (uX in cal(X)_e)$, ahol $vt in Theta_1$.
  - Az _erőfüggvény_ $beta(vt) = PP_vt (uX in cal(X)_k)$. Az alternatíván $beta(vt)$ a próba _ereje_, vagyis a helyes elutasítás valószínűsége.
  - A _terjedelem_ (szignifikanciaszint) $epsilon = sup_(vt in Theta_0) PP_vt (uX in cal(X)_k)$, vagyis az elsőfajú hiba valószínűsége a legrosszabb esetben.
]

A két hiba ellentétes irányban mozog. A kritikus tartomány bővítése csökkenti a másodfajú, de növeli az elsőfajú hiba valószínűségét. A bevett eljárás ezért aszimmetrikus: az elsőfajú hibát egy előírt $epsilon$ szint alatt tartjuk, és e mellett maximalizáljuk az erőt.

#definition(name: [Egyenletesen legerősebb (UMP) próba])[
  Az $cal(X)_k$ kritikus tartományú próba _legfeljebb $epsilon$ terjedelmű egyenletesen legerősebb_ próba, ha terjedelme legfeljebb $epsilon$, és ereje minden alternatíván legalább akkora, mint bármely más, legfeljebb $epsilon$ terjedelmű, $cal(X)'_k$ kritikus tartományú próbáé:
  $ PP_vt (uX in cal(X)_k) >= PP_vt (uX in cal(X)'_k) quad quad forall vt in Theta_1. $
]

== Neyman--Pearson-alaplemma

Két egyszerű hipotézis esetén az optimális próba explicit alakú.

#theorem(name: [Neyman--Pearson])[
  Legyen $Theta = {vt_0, vt_1}$, $H_0: vt = vt_0$ és $H_1: vt = vt_1$. Minden $0 < epsilon < 1$‑hez létezik $epsilon$ terjedelmű egyenletesen legerősebb próba, amelynek próbafüggvénye a _likelihood-hányados_ szerint dönt:
  $ psi(ux) = cases(
      1\, quad & Lik_(vt_1) (ux) > c thin Lik_(vt_0) (ux)\,,
      p\, & Lik_(vt_1) (ux) = c thin Lik_(vt_0) (ux)\,,
      0\, & Lik_(vt_1) (ux) < c thin Lik_(vt_0) (ux)\,,
      gap: #0.8em) $
  ahol $psi(ux)$ az elutasítás valószínűsége az $ux$ realizáció esetén. A $c >= 0$ és $p in [0, 1]$ konstansokat úgy választjuk, hogy a terjedelem pontosan $epsilon$ legyen, azaz $EE_(vt_0) psi(uX) = epsilon$.
] <thm-np>

#proof(head: [A legerősebbség igazolása])[
  Legyen $psi$ a fenti próba, $psi'$ pedig tetszőleges másik, legfeljebb $epsilon$ terjedelmű próba, azaz $EE_(vt_0) psi' <= epsilon$. Tekintsük az
  $ I = integral (psi(ux) - psi'(ux)) (Lik_(vt_1) (ux) - c thin Lik_(vt_0) (ux)) dif ux $
  integrált. Az integrandus mindenütt nemnegatív. Ahol $Lik_(vt_1) > c thin Lik_(vt_0)$, ott $psi = 1$, tehát $psi - psi' >= 0$, és a második tényező pozitív. Ahol $Lik_(vt_1) < c thin Lik_(vt_0)$, ott $psi = 0$, tehát $psi - psi' <= 0$, és a második tényező negatív. Ahol egyenlőség van, ott a második tényező $0$. Így $I >= 0$. Másrészt a szorzatot kibontva
  $ I = (EE_(vt_1) psi - EE_(vt_1) psi') - c (EE_(vt_0) psi - EE_(vt_0) psi'). $
  Mivel $EE_(vt_0) psi = epsilon >= EE_(vt_0) psi'$, az $I >= 0$ egyenlőtlenségből
  $ EE_(vt_1) psi - EE_(vt_1) psi' >= c (epsilon - EE_(vt_0) psi') >= 0 $
  következik. A $psi$ ereje, $EE_(vt_1) psi$, tehát legalább akkora, mint bármely $psi'$ próbáé.
]

*Intuíció.* A $Lik_(vt_1) \/ Lik_(vt_0)$ likelihood-hányados azt méri, hogy az adat melyik hipotézis mellett valószínűbb. Ott ésszerű elutasítani $H_0$‑t, ahol ez a hányados nagy, mert ott az adat sokkal jobban illik $vt_1$‑hez. A lemma szerint ez a szabály bizonyíthatóan optimális, mert rögzített elsőfajú hiba mellett ez adja a maximális erőt.

#remark[
  Monoton likelihood-hányadosú családoknál a Neyman--Pearson-próba kritikus tartománya nem függ a konkrét $vt_1$ értéktől, csak annak irányától. Ilyen például az egyparaméteres exponenciális család, ha $w(vt)$ monoton. A próba ekkor egyoldali összetett alternatívára is egyenletesen legerősebb (UMP) marad.
]
