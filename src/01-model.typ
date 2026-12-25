// Statistical model, descriptive statistics, empirical distribution
// function, Glivenko--Cantelli, histogram, bivariate data, Simpson's paradox
#import "../lib/style.typ": *
#import "../lib/notation.typ": *

= Alapmodell és leíró statisztikák <sec-model>

#topic[A statisztika alapmodellje, leíró statisztikák, empirikus eloszlásfüggvény, Glivenko--Cantelli, többváltozós adatrendszerek, Simpson-paradoxon.]

== Az alapmodell

A statisztika a megfigyelt adatokat egy ismeretlen valószínűségi eloszlásból származó mintának tekinti, és az adatokból az eloszlásra vagy annak paramétereire következtet. Az irány fordítottja a valószínűségszámításénak. Ott az eloszlás adott, és a megfigyelések viselkedését vizsgáljuk. Itt a megfigyelések adottak, és az eloszlást keressük.

#definition(name: [Statisztikai mező])[
  _Statisztikai mező_ egy $(cal(X), cal(A), cal(P))$ hármas, ahol
  - $cal(X)$ a _mintatér_, vagyis az összes lehetséges megfigyelés (mintarealizáció) halmaza, tipikusan $cal(X) subset.eq RR^n$;
  - $cal(A)$ egy $sigma$‑algebra $cal(X)$ részhalmazain, vagyis azoknak az eseményeknek a rendszere, amelyeknek valószínűséget tulajdonítunk;
  - $cal(P) = {PP_vt : vt in Theta}$ valószínűségi mértékek egy családja $(cal(X), cal(A))$‑n, amelyet a $Theta$ _paramétertér_ indexel.

  A valószínűségi mezőtől az különbözteti meg, hogy itt nem egyetlen $PP$ mérték adott, hanem mértékek egész családja. Az igazi $vt$, és így az igazi $PP_vt$ is, ismeretlen.
] <def-field>

A mezőre a következő szerkezeti feltételeket szokás kiróni.
- A mező _paraméteres_, ha $Theta subset.eq RR^d$ valamely véges $d$‑re, azaz az eloszlást véges sok szám írja le.
- A mező _dominált_, ha létezik olyan $sigma$‑véges $mu$ mérték, amelyre nézve minden $PP_vt$ abszolút folytonos ($PP_vt << mu$). Ekkor minden $PP_vt$‑nek van $f_vt = (dif PP_vt) / (dif mu)$ sűrűsége (Radon--Nikodym-derivált), így az egész család egyetlen közös mértékhez viszonyított sűrűségfüggvényekkel kezelhető.
- A mező _identifikálható_, ha $vt_1 != vt_2$ esetén $PP_(vt_1) != PP_(vt_2)$, azaz az eloszlás egyértelműen meghatározza a paramétert. Identifikálhatóság nélkül $vt$‑ra nem lehet következtetni, hiszen két különböző paraméterérték ugyanolyan eloszlású adatokat adna.

#definition(name: [Minta, statisztika, realizáció])[
  Az $X_1, dots, X_n$ _minta_ független, azonos eloszlású (FAE) valószínűségi változókból áll, $X_i tilde PP_vt$. Egy konkrét $(x_1, dots, x_n) in cal(X)$ érték a minta _realizációja_. A minta _statisztikája_ egy olyan $T(X_1, dots, X_n) = T(uX)$ mérhető függvény, $T: RR^n -> RR^ell$, amely nem függ az ismeretlen $vt$ paramétertől, vagyis pusztán az adatokból kiszámítható.
]

Az utolsó kikötés lényeges, mert a statisztikát az ismeretlen paraméter ismerete nélkül kell tudnunk kiszámolni. A mintaátlag például statisztika, de $Xbar - mu$ nem az, mert $mu$ ismeretlen.

== Nevezetes leíró statisztikák

A leíró statisztikák a minta egy-egy jellemzőjét egyetlen számba sűrítik. Legyen a minta $X_1, dots, X_n$.

- #keep[
    _Mintaátlag:_
    $ Xbar = 1/n sum_(i=1)^n X_i. $
  ]
  A nagy számok törvénye szerint $Xbar -> EE(X_1)$, tehát a mintaátlag az elméleti várható érték természetes közelítése.

- _Empirikus szórásnégyzet_ (tapasztalati variancia):
  $ snsq = 1/n sum_(i=1)^n (X_i - Xbar)^2 = 1/n sum_(i=1)^n X_i^2 - Xbar^2 = overline(X^2) - Xbar^2. $
  A második alak, a négyzetek átlaga mínusz az átlag négyzete, az alábbi Steiner-formula esete a $c = 0$ választással, és számolásra kényelmesebb.

- _Korrigált empirikus variancia:_
  $ scsq = 1/(n-1) sum_(i=1)^n (X_i - Xbar)^2 = n/(n-1) snsq. $
  Az $n-1$ osztó teszi torzítatlanná (@prop-unbiased).

- _Empirikus $k$‑adik momentum_ és _centrált_ változata:
  $ M_k = 1/n sum_(i=1)^n X_i^k, quad quad M_k^c = 1/n sum_(i=1)^n (X_i - Xbar)^k. $

#proposition(name: [Steiner-formula])[
  Tetszőleges $c in RR$ esetén
  $ 1/n sum_(i=1)^n (X_i - c)^2 = 1/n sum_(i=1)^n (X_i - Xbar)^2 + (Xbar - c)^2. $
  A bal oldal mint $c$ függvénye pontosan $c = Xbar$‑nál minimális.
] <prop-steiner>

#proof[
  Adjuk hozzá és vonjuk ki $Xbar$‑t, majd bontsuk ki a négyzetet:
  $ sum_i (X_i - c)^2 &= sum_i ((X_i - Xbar) + (Xbar - c))^2 \
    &= sum_i (X_i - Xbar)^2 + 2 (Xbar - c) sum_i (X_i - Xbar) + n (Xbar - c)^2. $
  A középső tag eltűnik, mert a mintaátlag definíciója szerint $sum_i (X_i - Xbar) = sum_i X_i - n Xbar = 0$. Az állítás $n$‑nel osztva adódik. A jobb oldal akkor minimális $c$‑ben, amikor a $(Xbar - c)^2 >= 0$ tag eltűnik, azaz $c = Xbar$ esetén.
]

*Származtatott mérőszámok.* A mintaátlag _standard hibája_ (standard error of the mean, SEM) $sc \/ sqrt(n)$, ahol $sc = sqrt(scsq)$ a korrigált empirikus szórás. Ez a mintaátlag ingadozását méri. Pozitív minta esetén a _relatív szórás_ (variációs együttható) $sc \/ Xbar$, amely dimenziótlan szóródási mérőszám. A _ferdeség_ (skewness) $M_3^c \/ (M_2^c)^(3\/2)$, amely az eloszlás aszimmetriáját méri, és szimmetrikus eloszlásnál $0$. A _lapultság_ vagy csúcsosság (kurtosis) $M_4^c \/ (M_2^c)^2 - 3$, amely a normálishoz viszonyított csúcsosságot méri. A $-3$ eltolás miatt a normális eloszlás értéke $0$.

== Empirikus eloszlásfüggvény

Az egyes mérőszámokon túl az egész eloszlást is közelíteni szeretnénk. A legtermészetesebb közelítés az adatokból épített lépcsős eloszlásfüggvény.

#definition(name: [Empirikus eloszlásfüggvény])[
  A minta _empirikus eloszlásfüggvénye_
  $ Fn (x) = 1/n sum_(i=1)^n ind[X_i <= x] = cases(
      0\, & x < os(1)\,,
      k/n\, quad & os(k) <= x < os(k+1)\, quad k = 1\, dots\, n-1\,,
      1\, & x >= os(n)\,,
      gap: #0.8em) $
  ahol $os(1) <= dots <= os(n)$ a rendezett minta. Az $Fn (x)$ érték tehát az $x$‑nél nem nagyobb mintaelemek aránya.
]

Az $Fn$ annak az $Y$ valószínűségi változónak az eloszlásfüggvénye, amely az $x_1, dots, x_n$ megfigyelt értékek mindegyikét $1\/n$ valószínűséggel veszi fel. Ezért $EE(Y) = Xbar$ és $Var(Y) = snsq$.

#proposition(name: [Az empirikus eloszlásfüggvény momentumai])[
  Rögzített $x in RR$ esetén $n Fn (x) tilde Bin(n, F(x))$, ezért
  $ EE(Fn (x)) = F(x), quad quad Var(Fn (x)) = (F(x)(1 - F(x)))/n. $
  Következésképp $Fn (x) -> F(x)$ majdnem biztosan (m.b.) és $L^2$‑ben is. (A konvergenciafajtákat a @sec-conv definiálja.)
] <prop-edf>

#proof[
  Rögzített $x$‑re az $ind[X_i <= x]$ indikátorok függetlenek, mert az $X_i$‑k azok, és mindegyik $F(x) = PP(X_i <= x)$ paraméterű Bernoulli-változó. Összegük, $n Fn (x) = sum_i ind[X_i <= x]$, ezért $Bin(n, F(x))$ eloszlású. Innen $EE(n Fn (x)) = n F(x)$ és $Var(n Fn (x)) = n F(x)(1 - F(x))$. Az elsőt $n$‑nel, a másodikat $n^2$‑tel osztva kapjuk a várható értéket és a szórásnégyzetet. Mivel a becslés torzítatlan és $Var(Fn (x)) -> 0$, a konvergencia $L^2$‑ben teljesül. A majdnem biztos konvergencia a nagy számok erős törvénye az $ind[X_i <= x]$ sorozatra.
]

Ez az állítás minden rögzített $x$‑re külön ad konvergenciát. A statisztika alaptétele ennél erősebb: az eltérés egyenletesen, az összes $x$ felett egyszerre tart $0$‑hoz.

#theorem(name: [Glivenko--Cantelli, a statisztika alaptétele])[
  $ D_n := sup_(x in RR) abs(Fn (x) - F(x)) asto 0 quad quad (n -> oo), $
  azaz $PP(lim_(n -> oo) D_n = 0) = 1$. A tapasztalati eloszlásfüggvény tehát $1$ valószínűséggel egyenletesen tart a valódi $F$ eloszlásfüggvényhez.
] <thm-gc>

#proof[
  _Jelölés._ Az $F(t) = PP(X <= t)$ eloszlásfüggvény jobbról folytonos. Bal oldali határértéke
  $ F(t^-) := lim_(s arrow.t t) F(s) = PP(X < t). $
  A kettő különbsége, $F(t) - F(t^-) = PP(X = t)$, az esetleges ugrás nagysága $t$‑ben. Ugyanígy $Fn (t^-) = 1/n sum_i ind[X_i < t]$ a $t$‑nél szigorúan kisebb mintaelemek aránya.

  _Az osztópontok választása._ Legyen $epsilon > 0$ rögzített. Mivel $F$ monoton nő $0$‑tól $1$‑ig, választhatunk véges sok
  $ -oo = t_0 < t_1 < dots < t_m = +oo $
  osztópontot úgy, hogy minden $j$‑re $F(t_j^-) - F(t_(j-1)) <= epsilon$ teljesüljön. Ez akkor is lehetséges, ha $F$‑nek ugrásai vannak. Az $epsilon$‑nál nagyobb ugrásokból csak véges sok van, ezek helyét osztópontnak választjuk, a köztük lévő szakaszokat pedig addig osztjuk, amíg $F$ növekménye egyiken sem haladja meg $epsilon$‑t.

  _Konvergencia az osztópontokban._ Minden $t_j$ pontban $Fn (t_j) -> F(t_j)$ m.b. (@prop-edf). Ugyanez az érvelés az $ind[X_i < t_j]$ indikátorokkal az $Fn (t_j^-) -> F(t_j^-)$ m.b. konvergenciát adja. Véges sok m.b. konvergens sorozat együtt is m.b. konvergál. Van tehát olyan $1$ valószínűségű esemény, amelynek minden $omega$ pontjához tartozik olyan $N(epsilon, omega)$ index, hogy $n >= N(epsilon, omega)$ esetén minden $j$‑re egyszerre
  $ abs(Fn (t_j) - F(t_j)) <= epsilon quad "és" quad abs(Fn (t_j^-) - F(t_j^-)) <= epsilon. $

  _Átvitel tetszőleges pontra._ Legyen $x in RR$ tetszőleges. Ekkor $x$ valamely $[t_(j-1), t_j)$ szakaszba esik. Az $F$ és az $Fn$ monotonitása miatt
  $ Fn (x) <= Fn (t_j^-) <= F(t_j^-) + epsilon <= (F(t_(j-1)) + epsilon) + epsilon <= F(x) + 2 epsilon, $
  ahol a harmadik lépés az osztópontok választásából, az utolsó az $F(t_(j-1)) <= F(x)$ egyenlőtlenségből következik. Hasonlóan alulról
  $ Fn (x) >= Fn (t_(j-1)) >= F(t_(j-1)) - epsilon >= (F(t_j^-) - epsilon) - epsilon >= F(x) - 2 epsilon. $
  A két becslés együtt $abs(Fn (x) - F(x)) <= 2 epsilon$. A jobb oldal nem függ $x$‑től, ezért az említett eseményen $D_n <= 2 epsilon$ minden $n >= N(epsilon, omega)$‑ra.

  _Befejezés._ Alkalmazzuk ezt az $epsilon = 1\/k$ értékekre, $k = 1, 2, dots$ A megszámlálható sok $1$ valószínűségű esemény metszete is $1$ valószínűségű, és ezen a metszeten $D_n -> 0$.
]

== Sűrűséghisztogram

Ha az eloszlás abszolút folytonos, akkor az $F$ eloszlásfüggvény mellett az $f = F'$ sűrűséget is közelíteni szeretnénk. Erre szolgál a hisztogram. Osszuk fel $RR$‑et egyenlő, $h_n$ hosszúságú $I_j$ intervallumokra, és legyen $nu_j = |{i : X_i in I_j}|$ az $I_j$‑be eső mintaelemek száma. Ekkor $sum_j nu_j = n$.

#definition(name: [Sűrűséghisztogram])[
  A minta _sűrűséghisztogramja_ az
  $ f_n^* (x) = nu_j / (n h_n) quad quad "ha" x in I_j $
  szakaszonként konstans függvény.
]

A teljes terület
$ integral_(-oo)^oo f_n^* = sum_j h_n dot nu_j / (n h_n) = 1/n sum_j nu_j = 1, $
tehát $f_n^*$ valóban sűrűségfüggvény. A $nu_j \/ n$ relatív gyakoriság annak a valószínűségét becsüli, hogy egy megfigyelés $I_j$‑be esik. A $h_n$‑nel való osztás ezt hosszegységre jutó valószínűséggé, azaz sűrűséggé alakítja.

#theorem(name: [A sűrűséghisztogram konzisztenciája])[
  Ha $lim_n h_n = 0$ és $lim_n n h_n = oo$, akkor $f$ minden $x$ folytonossági pontjában $f_n^* (x) -> f(x)$ négyzetes középben ($L^2$‑ben), és így sztochasztikusan is.
] <thm-hist>

#proof[
  Rögzítsünk egy $x$ folytonossági pontot. Jelölje $I_n = I_(j(n))$ azt a $h_n$ hosszú intervallumot, amelybe $x$ esik, és legyen $p_n := PP(X_1 in I_n) = integral_(I_n) f$. A $nu_(j(n)) = sum_(i=1)^n ind[X_i in I_n]$ független indikátorok összege, ezért $nu_(j(n)) tilde Bin(n, p_n)$, és így
  $ EE(f_n^* (x)) = (EE nu_(j(n)))/(n h_n) = p_n / h_n = 1/h_n integral_(I_n) f. $
  Mivel $x in I_n$, $h_n -> 0$ és $f$ folytonos $x$‑ben,
  $ abs(1/h_n integral_(I_n) f - f(x)) <= sup_(y in I_n) abs(f(y) - f(x)) -> 0, $
  tehát a torzítás eltűnik. A szórásnégyzetre
  $ Var(f_n^* (x)) = (Var nu_(j(n)))/(n h_n)^2 = (n p_n (1 - p_n))/(n h_n)^2 <= (n p_n)/(n h_n)^2 = 1/(n h_n) dot p_n / h_n. $
  Itt $p_n \/ h_n -> f(x)$ korlátos, és a feltevés szerint $n h_n -> oo$, ezért $Var(f_n^* (x)) -> 0$. A torzítás és a szórásnégyzet együttes eltűnése $L^2$‑konvergenciát ad, amelyből a sztochasztikus konvergencia következik.
]

A két feltétel ellentétes irányú igényt fejez ki. A $h_n -> 0$ feltétel a torzítást szorítja le: a hisztogram felbontása egyre finomabb, így a becslés valóban az $f(x)$ értéket látja, és nem egy szélesebb környezet átlagát. Az $n h_n -> oo$ feltétel a szórást szorítja le: minden intervallumba egyre több megfigyelés esik, különben a $nu_j \/ n$ relatív gyakoriság véletlen ingadozása nem csillapodna le. A majdnem biztos konvergenciához az erősebb $n h_n \/ ln n -> oo$ feltétel elegendő. Ekkor a Bernstein-egyenlőtlenségből és a Borel--Cantelli-lemmából következik.

== Többváltozós adatrendszerek

Gyakran két vagy több jellemzőt mérünk egyszerre. Legyen $(X_i, Y_i)^tp$, $i = 1, dots, n$ kétdimenziós minta, és legyenek $S_X, S_Y$ a komponensek empirikus szórásai. Az _empirikus kovariancia_
$ C = 1/n sum_(i=1)^n (X_i - Xbar)(Y_i - Ybar) = 1/n sum_(i=1)^n X_i Y_i - Xbar thin Ybar, $
az _empirikus korreláció_ pedig
$ R = C/(S_X S_Y) = (sum_i X_i Y_i - n Xbar thin Ybar)/sqrt((sum_i X_i^2 - n Xbar^2)(sum_i Y_i^2 - n Ybar^2)). $
A kovariancia a két változó együttmozgását méri, és akkor pozitív, ha a változók jellemzően azonos irányban térnek el az átlaguktól. A korreláció ennek a $[-1, 1]$ intervallumba normált, mértékegységtől független változata.

*Kontingenciatábla.* Két kategorikus változó együttes gyakoriságait egy $r times s$ méretű _kontingenciatábla_ tartalmazza. Az $(i, j)$ cella azt adja meg, hányszor fordul elő együtt az $i$‑edik és a $j$‑edik kategória. A sor- és oszlopösszegek a _marginális_ gyakoriságok.

== Simpson-paradoxon

A Simpson-paradoxon szerint az összevont (aggregált) adatból levont következtetés a részcsoportokban megfordulhat. A jelenség azért meglepő, mert az intuíció szerint ami minden részcsoportban igaz, az az egyesítés után is igaz marad. Ez azonban nem törvényszerű.

*Formális megfogalmazás.* Lehetséges, hogy egy $A$ esemény (például a gyógyulás) a $B$ csoportban gyakoribb, mint $B^c$‑ben, miközben egy harmadik, $C$ változó (például enyhe vagy súlyos eset) szerinti mindkét részcsoportban fordított a viszony:
$ PP(A | B, C) < PP(A | B^c, C) quad "és" quad PP(A | B, C^c) < PP(A | B^c, C^c), $
az összevont arányokra mégis
$ PP(A | B) > PP(A | B^c). $
Ez nem ellentmondás. Az összevont $PP(A | B)$ a részcsoportbeli arányok súlyozott átlaga, ahol a súlyok $PP(C | B)$ és $PP(C^c | B)$. A $B^c$ csoportban a súlyok $PP(C | B^c)$ és $PP(C^c | B^c)$, és ezek eltérhetnek az előzőktől.

*Számszerű példa.* Két vesekő-kezelés gyógyulási arányait az @tab-simpson mutatja. Az A kezelés mindkét kőméretnél jobb ($93% > 87%$ és $73% > 69%$), összevontan mégis rosszabbnak tűnik ($78% < 83%$). Ennek az az oka, hogy az A kezelést aránytalanul gyakran a nehezebb, nagy köves eseteknél alkalmazták. Ezeknél mindkét kezelés gyógyulási aránya alacsonyabb, így a sok nehéz eset lehúzza az A kezelés összevont arányát.

#figure(
  caption: [Két kezelés gyógyulási arányai a kőméret szerint bontva.],
  table(
    columns: 4, align: (left, center, center, center),
    [], [Kis kövek], [Nagy kövek], [Összevontan],
    table.hline(stroke: 0.4pt),
    [A kezelés], [$81\/87 approx 93%$], [$192\/263 approx 73%$], [$273\/350 = 78%$],
    [B kezelés], [$234\/270 approx 87%$], [$55\/80 approx 69%$], [$289\/350 approx 83%$],
  ),
) <tab-simpson>

*Konfundáló változó.* A paradoxon hátterében jellemzően egy rejtett, _konfundáló_ változó áll, a példában a kő mérete. Ez egyszerre befolyásolja a csoportba kerülést (melyik kezelést kapja a beteg) és a kimenetelt (meggyógyul-e). Ha a kezelést véletlenszerűen sorsolnánk ki (randomizálás), akkor a konfundálás megszűnne, és az összevont összehasonlítás megbízható lenne. Aggregált arányokból tehát csak akkor szabad ok-okozati következtetést levonni, ha meggyőződtünk róla, hogy nincs a csoportosítással korreláló, a kimenetelt is befolyásoló háttérváltozó.
