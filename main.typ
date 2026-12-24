#import "styles/szablon.typ": *

#show: dokumentacja.with(
  tytul: "System informatyczny uczelni „KTAJP”",
  podtytul: "Analiza wymagań i model przypadków użycia",
  uczelnia: "Polsko-Japońska Akademia Technik Komputerowych",
  wydzial: "Wydział Informatyki",
  zespol: (
    (indeks: "s31696", imie: "Agnieszka Wójcik"),
    (indeks: "s30177", imie: "Denys Boiko"),
    (indeks: "s30628", imie: "Mateusz Zieliński"),
    (indeks: "s31127", imie: "Mykhailo Liaskin"),
    (indeks: "s30966", imie: "Wojciech Kropaczewski"),
  ),
  data: datetime(year: 2026, month: 12, day: 10),
)

#spis-tresci()

= Opis dziedziny problemu

== Wypowiedź klienta

#cytat-klienta[
  Uczelnia „KTAJP” określiła swoje wymagania odnoszące się do systemu
  informatycznego, który pomógłby w produkcji vibecoderów. W systemie powinny
  być przechowywane dane osobowe i kontaktowe potencjalnych vibecoderów oraz
  ich ulubiony LLM. Każdy kandydat powinien mieć swój dziennik przechowujący
  oceny, osiągnięcia i (przede wszystkim) opłaty oraz (rzadziej) stypendia.
  System potrzebuje posiadać też ogólny plan zajęć oraz indywidualny,
  dopasowany do każdego studenta i pracownika akademickiego. Pracownik
  akademicki powinien mieć dane osobowe, wypłatę (opcjonalnie). Ma możliwość
  wprowadzenia zmiany w swoim indywidualnym planie. Zmiana powinna mieć swój
  status (oczekująca, przyjęta, odrzucona), zleceniodawcę zmiany oraz termin
  i zajęcia, których dotyczy. Może też wystawić ocenę, zmienić ją i usunąć.
  Zmiany aprobuje użytkownik-dziekanat, o uprawnieniach rozszerzających
  uprawnienia pracownika akademickiego. System powinien działać.
]

= Wymagania funkcjonalne

#tabela-wymagan("Wymagania funkcjonalne", (
  [Użytkownik loguje się loginem i hasłem. Przy błędnych danych system odmawia
    dostępu, nie wskazując, które pole jest niepoprawne.],
  [Użytkownik wylogowuje się, a system unieważnia sesję.],
  [System udostępnia funkcję wyłącznie roli, która ma do niej uprawnienie.],
  [#aktor[Dziekanat] wprowadza dane osobowe, dane kontaktowe i ulubiony LLM
    kandydata.],
  [#aktor[Dziekanat] poprawia dane osobowe i kontaktowe kandydata, studenta
    lub pracownika.],
  [#aktor[Dziekanat] odnajduje osobę po nazwisku lub numerze albumu.],
  [#aktor[Dziekanat] zmienia status kandydata na studenta; system zakłada mu
    dziennik i plan indywidualny.],
  [#aktor[Student] przegląda wyłącznie własny dziennik: oceny, osiągnięcia,
    opłaty i stypendia.],
  [#aktor[Pracownik akademicki] wystawia ocenę za zajęcia, które prowadzi.],
  [#aktor[Pracownik akademicki] zmienia wystawioną przez siebie ocenę.],
  [#aktor[Pracownik akademicki] usuwa wystawioną przez siebie ocenę; operacja
    trafia do dziennika zdarzeń.],
  [#aktor[Pracownik akademicki] dopisuje osiągnięcie do dziennika studenta.],
  [#aktor[Dziekanat] rejestruje opłatę; system przelicza saldo studenta.],
  [#aktor[Dziekanat] przyznaje studentowi stypendium na wskazany okres.],
  [Zalogowany użytkownik przegląda ogólny plan zajęć uczelni.],
  [#aktor[Student] i #aktor[Pracownik akademicki] przeglądają własny plan
    indywidualny.],
  [#aktor[Pracownik akademicki] zgłasza zmianę we własnym planie, podając
    termin i zajęcia. Zmiana otrzymuje status #stan[oczekująca].],
  [#aktor[Dziekanat] nadaje zmianie status #stan[przyjęta] albo
    #stan[odrzucona]. System zapisuje zleceniodawcę zmiany.],
  [#aktor[Dziekanat] prowadzi dane osobowe pracownika akademickiego oraz -
    opcjonalnie - jego wypłatę.],
))


= Wymagania niefunkcjonalne


#tabela-wymagan("Wymagania niefunkcjonalne", (
  [System jest dostępny przez 99,5% czasu w roku akademickim, z oknem
    serwisowym w niedziele od 2:00 do 5:00.],
  [95% żądań zostaje obsłużonych w czasie poniżej 1,5 s przy łączu 10 Mb/s
    i na sprzęcie średniej klasy.],
  [System obsługuje 500 jednoczesnych użytkowników bez przekroczenia czasu
    odpowiedzi z pozycji 2.],
  [Dane osobowe są szyfrowane algorytmem AES-256 w spoczynku, a transmisja
    odbywa się przez TLS 1.3.],
  [Konta o uprawnieniach aktora #aktor[Dziekanat] wymagają drugiego składnika
    uwierzytelniania przy każdym logowaniu.],
  [Kopia zapasowa powstaje co 24 h. Po awarii system odtwarza dane sprzed nie
    więcej niż 24 h w czasie nieprzekraczającym 4 h.],
  [Operacje wystawienia, zmiany i usunięcia oceny trafiają do dziennika
    zdarzeń przechowywanego 12 miesięcy, z identyfikatorem użytkownika
    i znacznikiem czasu.],
  [System realizuje prawo dostępu do danych osobowych i prawo do ich usunięcia
    w ciągu 30 dni od zgłoszenia.],
))

= Diagram przypadków użycia

#diagram(
  image("images/use_case_model.pdf", width: 90%),
  caption: [Przypadki użycia systemu],
)
#pagebreak()

= Scenariusze przypadków użycia

== Zaplanuj egzamin

#diagram(
  image("images/use_case_scenario_enterprise.pdf", width: 90%),
  caption: [Scenariusz przypadku użycia „Zaplanuj egzamin” wygenerowany w Enterprise Architect],
)
#pagebreak()

== Zarejestruj kandydata
\
1. Aktor: Dziekanat

2. Cel i kontekst: Wprowadzenie do systemu osoby zainteresowanej kształceniem w uczelni „KTAJP”.

3. Założenia:
  - Aktor może w dowolnym momencie przerwać wykonywanie przypadku użycia. W takiej sytuacji system wraca do takiego stanu, jakby aktor nigdy nie zaczął wywoływać tego przypadku.
  - System nie weryfikuje prawdziwości danych kandydata, a jedynie ich kompletność i format.

4. Wymagania wstępne:
  - Aktor ma uprawnienia dziekanatu.\
  - Osoba o tym samym numerze dokumentu tożsamości nie jest jeszcze zarejestrowana.

5. Podstawowy przepływ zdarzeń:
  1. Aktor rozpoczyna przypadek użycia.
  2. System prosi aktora o dane osobowe i kontaktowe kandydata oraz o jego ulubiony LLM.
  3. Aktor podaje dane.
  4. System rejestruje kandydata i nadaje mu identyfikator.
  5. System informuje aktora o zarejestrowaniu kandydata.

6. Alternatywne przepływy zdarzeń:
  - 3a. Dane są niekompletne lub mają nieprawidłowy format, system informuje o błędach w danych i ponownie odpytuje o dane kandydata. \
  - 3b. Kandydat o podanym numerze dokumentu jest już zarejestrowany. System informuje o tym aktora i proponuje przejście do danych istniejącej osoby.

7. Wymagania końcowe:
  - Kandydat został pomyślnie zarejestrowany w systemie

#pagebreak()

== Przeglądaj dziennik
\

1. Aktor: Student

2. Cel i kontekst: Student chce sprawdzić własne oceny, osiągnięcia, opłaty i stypendia.

3. Założenia:
  - Aktor może w dowolnym momencie przerwać wykonywanie przypadku użycia. W takiej sytuacji system wraca do takiego stanu, jakby aktor nigdy nie zaczął wywoływać tego przypadku.
  - System nie udostępnia aktorowi żadnych danych spoza jego własnego dziennika.

4. Wymagania wstępne:
  - Aktor jest zalogowany jako student. \
  - Istnieje dziennik przypisany do aktora.

5. Podstawowy przepływ zdarzeń:
  1. Aktor rozpoczyna przypadek użycia.
  2. System ustala dziennik przypisany do aktora.
  3. System pobiera z dziennika oceny, osiągnięcia, opłaty i stypendia.
  4. System przedstawia aktorowi dziennik wraz z saldem opłat.
  5. Aktor przegląda wybraną sekcję dziennika.

6. Alternatywne przepływy zdarzeń:
  - 2a. Wskazany dziennik nie należy do aktora, system odmawia  dostępu bez ujawniania, czy taki dziennik istnieje, i kończy przypadek użycia. \
  - 4a. Saldo opłat jest ujemne, system informuje aktora o kwocie zaległości i przedstawia dziennik.

7. Wymagania końcowe:
  - Dziennik został pomyślnie przedstawiony aktorowi.

#pagebreak()
== Wystaw ocenę
\

1. Aktor: Pracownik akademicki

2. Cel i kontekst: Zapisanie w dzienniku studenta oceny za zajęcia prowadzone przez aktora.

3. Założenia:
  - Aktor może w dowolnym momencie przerwać wykonywanie przypadku użycia. W takiej sytuacji system wraca do takiego stanu, jakby aktor nigdy nie zaczął wywoływać tego przypadku.
  - System pozwala wystawić ocenę wyłącznie za zajęcia prowadzone przez aktora.

4. Wymagania wstępne:
  - Istnieją zajęcia prowadzone przez aktora.
  - Istnieje przynajmniej jeden student zapisany na te zajęcia.

5. Podstawowy przepływ zdarzeń:
  1. Aktor rozpoczyna przypadek użycia.
  2. System prosi aktora o wskazanie prowadzonych przez niego zajęć.
  3. Aktor wskazuje zajęcia.
  4. System przedstawia aktorowi listę zapisanych studentów wraz z dotychczasowymi ocenami.
  5. System prosi aktora o wskazanie studenta i wartość oceny.
  6. Aktor podaje dane.
  7. System zapisuje ocenę w dzienniku studenta wraz z datą i identyfikatorem aktora.
  8. System informuje aktora o wystawieniu oceny.

6. Alternatywne przepływy zdarzeń:
  - 6a. Student ma już ocenę z tych zajęć, system informuje o tym aktora i proponuje zmianę istniejącej oceny.
  - 6b. Student został skreślony z listy zajęć, system informuje o błędzie i ponownie odpytuje o studenta i ocenę.

7. Wymagania końcowe:
  - Ocena została pomyślnie zapisana w dzienniku studenta
#pagebreak()
== Zgłoś zmianę w planie
\
1. Aktor: Pracownik akademicki

2. Cel i kontekst: Pracownik składa wniosek o zmianę terminu zajęć, które prowadzi, podając nowy termin i uzasadnienie.

3. Założenia:
  - Aktor może w dowolnym momencie przerwać wykonywanie przypadku użycia. W takiej sytuacji system wraca do takiego stanu, jakby aktor nigdy nie zaczął wywoływać tego przypadku.
  - Zgłoszenie zmiany nie modyfikuje planu indywidualnego. Plan zmienia się dopiero po przyjęciu zmiany przez dziekanat.

4. Wymagania wstępne:
  - Istnieją zajęcia prowadzone przez aktora.
  - Istnieje przynajmniej jeden student zapisany na te zajęcia.

5. Podstawowy przepływ zdarzeń:
  1. Aktor rozpoczyna przypadek użycia.
  2. System przedstawia aktorowi jego plan indywidualny.
  3. System prosi aktora o wskazanie zajęć oraz o nowy termin, zleceniodawcę i uzasadnienie zmiany.
  4. Aktor podaje dane.
  5. System tworzy zmianę o statusie oczekująca, informuje aktora o przyjęciu zgłoszenia i skierowaniu go do rozpatrzenia przez dziekanat.

6. Alternatywne przepływy zdarzeń:
  - 4a. Nowy termin koliduje z innymi zajęciami aktora, system informuje o kolizji i odpytuje aktora, czy mimo to zgłosić zmianę.
  - 4b. Aktor potwierdza zgłoszenie, system dołącza informację o kolizji do zmiany.

7. Wymagania końcowe:
  - Zmiana została pomyślnie zgłoszona i oczekuje na rozpatrzenie przez dziekanat.

//#pagebreak()


= Makiety interfejsu użytkownika

== Ekrany wspólne

#makieta(
  image("images/ui-01-logowanie.pdf", width: 100%),
  caption: [Logowanie do systemu],
)

#makieta(
  image("images/ui-02-pulpit.pdf", width: 100%),
  caption: [Pulpit po zalogowaniu],
)

#makieta(
  image("images/ui-03-plan-indywidualny.pdf", width: 100%),
  caption: [Indywidualny plan zajęć],
)

#makieta(
  image("images/ui-04-zmiana-w-planie.pdf", width: 100%),
  caption: [Zgłoszenie zmiany w planie - scenariusz 5.5],
)

#makieta(
  image("images/ui-05-dane-osobowe.pdf", width: 100%),
  caption: [Edycja danych osobowych],
)

== Ekrany studenta

#makieta(
  image("images/ui-06-dziennik.pdf", width: 100%),
  caption: [Dziennik studenta - scenariusz 5.3],
)

#makieta(
  image("images/ui-07-czesne.pdf", width: 100%),
  caption: [Czesne i historia opłat],
)

#makieta(
  image("images/ui-08-stypendium.pdf", width: 100%),
  caption: [Wniosek o stypendium],
)

== Ekrany pracownika akademickiego i przewodniczącego katedry

#makieta(
  image("images/ui-09-lista-studentow.pdf", width: 100%),
  caption: [Lista studentów zajęć - scenariusz 5.4],
)

#makieta(
  image("images/ui-10-obecnosc.pdf", width: 100%),
  caption: [Sprawdzanie obecności],
)

#makieta(
  image("images/ui-11-materialy.pdf", width: 100%),
  caption: [Materiały do zajęć],
)

#makieta(
  image("images/ui-12-urlop.pdf", width: 100%),
  caption: [Wniosek urlopowy],
)

#makieta(
  image("images/ui-13-przedmioty.pdf", width: 100%),
  caption: [Przedmioty katedry],
)

#makieta(
  image("images/ui-14-zmiana-prowadzacego.pdf", width: 100%),
  caption: [Zmiana prowadzącego przedmiotu],
)

#makieta(
  image("images/ui-15-egzamin.pdf", width: 100%),
  caption: [Planowanie egzaminu - scenariusz 5.1],
)

== Ekrany dziekanatu

#makieta(
  image("images/ui-16-wnioski.pdf", width: 100%),
  caption: [Wnioski do rozpatrzenia],
)

#makieta(
  image("images/ui-17-karta-wniosku.pdf", width: 100%),
  caption: [Karta wniosku z decyzją dziekanatu],
)

#makieta(
  image("images/ui-18-kandydaci.pdf", width: 100%),
  caption: [Wyszukiwanie kandydatów i studentów],
)

#makieta(
  image("images/ui-19-rejestracja-kandydata.pdf", width: 100%),
  caption: [Rejestracja kandydata - scenariusz 5.2],
)

== Stany odpowiadające przepływom alternatywnym

#makieta(
  image("images/ui-19a-rejestracja-bledne-dane.pdf", width: 100%),
  caption: [Rejestracja kandydata, przepływ 3a: dane niekompletne lub w złym formacie],
)

#makieta(
  image("images/ui-19b-rejestracja-juz-istnieje.pdf", width: 100%),
  caption: [Rejestracja kandydata, przepływ 3b: kandydat już zarejestrowany],
)

#makieta(
  image("images/ui-06a-dziennik-brak-uprawnien.pdf", width: 100%),
  caption: [Dziennik studenta, przepływ 2a: dziennik nie należy do aktora],
)

#makieta(
  image("images/ui-06b-dziennik-zaleglosc.pdf", width: 100%),
  caption: [Dziennik studenta, przepływ 4a: ujemne saldo opłat],
)

#makieta(
  image("images/ui-09a-ocena-juz-istnieje.pdf", width: 100%),
  caption: [Wystawianie oceny, przepływ 6a: student ma już ocenę z tych zajęć],
)

#makieta(
  image("images/ui-09b-student-skreslony.pdf", width: 100%),
  caption: [Wystawianie oceny, przepływ 6b: student skreślony z listy zajęć],
)

#makieta(
  image("images/ui-04a-kolizja-terminow.pdf", width: 100%),
  caption: [Zgłoszenie zmiany w planie, przepływ 4a: kolizja terminów],
)

#makieta(
  image("images/ui-15a-egzamin-bledne-dane.pdf", width: 100%),
  caption: [Planowanie egzaminu, przepływ 3a: dane nieprawidłowe lub kolidujące],
)

#include "rozdzialy/organizacja.typ"

#include "rozdzialy/komunikacja.typ"

= Plan zarządzania projektem

== Cel i organizacja pracy

Celem projektu jest opracowanie kompletnej i spójnej dokumentacji analitycznej
systemu informatycznego uczelni „KTAJP”, obejmującej wymagania funkcjonalne i
niefunkcjonalne, diagram przypadków użycia, scenariusze oraz makiety interfejsu
użytkownika. Prace są realizowane iteracyjnie, a wyniki każdego etapu podlegają
weryfikacji przed rozpoczęciem kolejnego etapu.

Zadania są prowadzone w repozytorium GitHub za pomocą Issues i tablicy projektu.
Każde zadanie ma przypisaną osobę odpowiedzialną, termin wykonania, kryteria
akceptacji i osobę weryfikującą. Zespół wyznacza koordynatora odpowiedzialnego
za harmonogram, organizację spotkań i monitorowanie postępów. Pozostali
członkowie zespołu odpowiadają za przydzielone obszary dokumentacji oraz
wzajemną weryfikację wyników.

== Harmonogram i kamienie milowe

Przyjęto orientacyjny czterotygodniowy harmonogram. Terminy mogą zostać
dostosowane do daty oddania projektu oraz dostępności członków zespołu.

#table(
  columns: (0.65fr, 1fr, 2.1fr, 2.5fr),
  inset: 6pt,
  align: horizon,
  table.header(
    [*ID*], [*Termin*], [*Kamień milowy*], [*Kryterium akceptacji*],
  ),
  [M1], [Tydzień 1],
  [Zakończenie analizy wymagań],
  [Zatwierdzono zakres projektu, listę aktorów oraz wymagania funkcjonalne
    i niefunkcjonalne.],
  [M2], [Tydzień 2],
  [Opracowanie modelu przypadków użycia],
  [Diagram i scenariusze są spójne z wymaganiami; opisano przepływy
    podstawowe i alternatywne.],
  [M3], [Tydzień 3],
  [Przygotowanie makiet interfejsu],
  [Makiety odpowiadają scenariuszom, rolom użytkowników oraz stanom
    alternatywnym.],
  [M4], [Tydzień 4],
  [Weryfikacja końcowa i oddanie projektu],
  [Usunięto błędy krytyczne, przeprowadzono przegląd dokumentacji, a plik
    PDF generuje się poprawnie i został zaakceptowany przez zespół.],
)

Osiągnięcie kamienia milowego następuje dopiero po spełnieniu określonego
kryterium akceptacji i potwierdzeniu go przez zespół podczas przeglądu.
Niespełnione kryteria skutkują utworzeniem zadań naprawczych i ustaleniem
nowego terminu weryfikacji.

== Spotkania zespołu

- *Kick-off meeting (na początku projektu, 30–45 minut):* ustalenie zakresu,
  podział zadań, określenie priorytetów i terminów oraz uzgodnienie zasad
  współpracy w repozytorium.
- *Status meeting (raz w tygodniu, 15–20 minut):* każdy członek zespołu
  przedstawia wykonane zadania, planowane działania oraz napotkane
  problemy. Zespół aktualizuje tablicę projektu i ustala dalsze kroki.
- *Milestone review (na koniec każdego etapu, 30 minut):* prezentacja
  wypracowanych rezultatów, sprawdzenie kryteriów akceptacji i decyzja
  o zatwierdzeniu etapu albo konieczności wprowadzenia poprawek.
- *Spotkanie końcowe (po zakończeniu prac, 30 minut):* zatwierdzenie
  finalnej dokumentacji oraz krótkie podsumowanie tego, co się udało
  i co można poprawić w kolejnych projektach (retrospektywa).
- *Spotkania dodatkowe:* organizowane w przypadku problemów blokujących
  dalszą realizację zadania lub konieczności uzgodnienia istotnej zmiany.

Po każdym spotkaniu koordynator zapisuje krótką notatkę zawierającą datę,
ustalenia, decyzje, zadania do wykonania, osoby odpowiedzialne oraz terminy.
Notatki są dostępne dla całego zespołu.

== Monitorowanie i weryfikacja postępów

Postępy są monitorowane na tablicy projektu GitHub. Każde zadanie ma jeden
z następujących statusów: Do zrobienia (To do), W trakcie (In progress),
Do weryfikacji (In review) lub Zakończone (Done). Problemy uniemożliwiające
realizację zadania oznaczane są dodatkowo jako Blocked.

Podczas cotygodniowego spotkania zespół weryfikuje:
- liczbę zakończonych zadań względem liczby zadań zaplanowanych na dany etap,
- zgodność rzeczywistych postępów z harmonogramem i kamieniami milowymi,
- zadania po terminie, otwarte problemy i zależności między zadaniami,
- wyniki przeglądu merytorycznego i liczbę błędów wymagających poprawy.

W przypadku opóźnienia koordynator wraz z zespołem ustala przyczynę,
działania naprawcze oraz aktualizuje harmonogram. Jeżeli jest to konieczne,
zadania są dzielone na mniejsze części lub przekazywane innym członkom
zespołu.

== Kontrola jakości i zasady akceptacji zadań

Zmiany w dokumentacji są wprowadzane na osobnych gałęziach repozytorium Git.
Przed połączeniem zmian z główną gałęzią co najmniej jeden inny członek
zespołu sprawdza Pull Request. Zadanie uznaje się za zakończone, gdy:

- spełnia ustalone kryteria akceptacji,
- zostało zweryfikowane przez innego członka zespołu (peer review),
- jest spójne z pozostałymi elementami dokumentacji,
- poprawki wynikające z przeglądu zostały uwzględnione,
- zmiany zostały połączone z główną gałęzią i zadanie ma status Done.

Podczas końcowej weryfikacji sprawdzana jest zgodność wymagań z przypadkami
użycia, scenariuszami i makietami interfejsu, w tym obsługa przepływów
alternatywnych oraz uprawnień użytkowników. Zespół sprawdza również
kompletność plików graficznych, poprawność odwołań, spisów i numeracji
rozdziałów oraz możliwość wygenerowania dokumentacji PDF z kodu Typst.

== Zarządzanie ryzykiem i zmianami

Najważniejsze ryzyka dotyczą opóźnień w wykonaniu zadań, nieobecności
członków zespołu, niespójności pomiędzy wymaganiami, diagramami i makietami
oraz problemów technicznych z repozytorium lub generowaniem dokumentacji.

W celu ograniczenia ryzyka zespół stosuje regularne przeglądy postępów,
wzajemną weryfikację pracy, częste zapisywanie zmian w Git oraz bieżące
aktualizowanie listy zadań. Każda istotna zmiana zakresu projektu jest
zgłaszana jako Issue, oceniana pod kątem wpływu na harmonogram i pozostałe
elementy dokumentacji, a następnie zatwierdzana przez zespół.

= Plany testów

== Cel i zakres testów

Celem testów jest weryfikacja zgodności systemu informatycznego uczelni "KTAJP" z wymaganiami funkcjonalnymi i niefunkcjonalnymi oraz scenariuszami przypadków użycia. Testy obejmują uwierzytelnianie. uprawnienia, obsugę kandydatów i studentów, dzienniki, oceny, opłaty, stypendia, plany zajęć, dane pracowników i planowanie egzaminów.

#block[*Informacja:* Identyfikatory FR-01–FR-19 oraz NFR-01–NFR-08 odpowiadają numerom pozycji w tabelach wymagań. Planowanie egzaminu jest testowane na podstawie scenariusza przypadku użycia, ponieważ nie ma odrębnego wymagania FR w tabeli.]

== Środowisko i strategia

Testy należy przeprowadzić na odizolowanym środowisku testowym z syntetycznymi danymi. Należy przygotować konta studenta, pracownika akademickiego, przewodniczącego katedry i dziekanatu, co najmniej dwóch studentów, kandydata, przedmiot, grupę, zajęcia i dzienniki. Testy wydajnościowe wymagają kontrolowanego łącza 10 Mb/s i udokumentowanej konfiguracji sprzętu średniej klasy. Testy odtwarzania należy wykonywać na kopii środowiska, nie na danych produkcyjnych.

Przewiduje się testy funkcjonalne, integracyjne, bezpieczeństwa, wydajnościowe, odtwarzania oraz regresji. Przypadki pozytywne sprawdzają poprawne operacje, a negatywne – walidację, uprawnienia i zachowanie systemu w sytuacjach wyjątkowych.

== Kryteria rozpoczęcia i zakończenia

- Rozpoczęcie: dostępna wersja systemu, skonfigurowane środowisko, konta i dane testowe oraz uzgodnione wymagania.
- Zakończenie: wykonanie wszystkich zaplanowanych przypadków, spełnienie wymagań, brak otwartych błędów krytycznych i wysokiego priorytetu oraz udokumentowanie wyników i regresji.
- Wynik przypadku: zaliczony, niezaliczony lub zablokowany. Do czasu wykonania wszystkie przypadki pozostają niewykonane.

== Przypadki testowe funkcjonalne

#let przypadek(id, nazwa, wymaganie, akt, warunki, kroki, rezultat) = block(above: 1em, below: 1em)[
  #strong[#id] *#nazwa*
  #table(
    columns: (3.4cm, 1fr),
    table.header([Pole], [Opis]),
    [Powiązanie], wymaganie,
    [Aktor], akt,
    [Warunki wstępne], warunki,
    [Kroki testu], kroki,
    [Oczekiwany rezultat], rezultat,
    [Status], [niewykonany],
  )
]

#przypadek(
  "TC-01",
  [Logowanie poprawne],
  [FR-01],
  [Użytkownik],
  [Aktywne konto.],
  [Wprowadź poprawny login i hasło; zaloguj się (dla dziekanatu ukończ MFA).],
  [System udostępnia pulpit właściwy dla roli.],
)

#przypadek(
  "TC-02",
  [Logowanie błędne],
  [FR-01],
  [Użytkownik],
  [Aktywne konto.],
  [Podaj błędne hasło; powtórz z nieistniejącym loginem.],
  [Odmowa dostępu bez wskazania błędnego pola.],
)

#przypadek(
  "TC-03",
  [Wylogowanie],
  [FR-02],
  [Użytkownik],
  [Aktywna sesja.],
  [Wyloguj się; spróbuj ponownie użyć poprzedniej sesji.],
  [Sesja unieważniona; dostęp wymaga logowania.],
)
#przypadek(
  "TC-04",
  [Kontrola uprawnień],
  [FR-03],
  [Student],
  [Konto studenta.],
  [Spróbuj otworzyć funkcję wystawiania ocen również przez bezpośrednie żądanie.],
  [Odmowa dostępu; brak zmiany danych.],
)

#przypadek(
  "TC-05",
  [Rejestracja kandydata],
  [FR-04],
  [Dziekanat],
  [Unikalny numer dokumentu.],
  [Wprowadź komplet poprawnych danych osobowych, kontaktowych i ulubiony LLM; zatwierdź.],
  [Kandydat otrzymuje identyfikator; system potwierdza rejestrację.],
)

#przypadek(
  "TC-06",
  [Niepoprawne dane kandydata],
  [FR-04],
  [Dziekanat],
  [Formularz rejestracji.],
  [Pomiń wymagane pole; następnie podaj dane w błędnym formacie; zatwierdź.],
  [Komunikaty walidacji; ponowne wyświetlenie formularza; brak rejestracji.],
)

#przypadek(
  "TC-07",
  [Duplikat kandydata],
  [FR-04],
  [Dziekanat],
  [Istniejący kandydat.],
  [Wprowadź numer dokumentu istniejącej osoby; zatwierdź.],
  [Brak duplikatu; propozycja przejścia do istniejących danych.],
)

#przypadek(
  "TC-08",
  [Anulowanie rejestracji],
  [FR-04],
  [Dziekanat],
  [Rozpoczęty formularz.],
  [Wprowadź dane; anuluj przed zatwierdzeniem.],
  [Brak nowego rekordu i zmian danych.],
)

#przypadek(
  "TC-09",
  [Edycja danych],
  [FR-05],
  [Dziekanat],
  [Istnieją kandydat, student i pracownik.],
  [Dla każdej osoby zmień dane osobowe i kontaktowe; zapisz; otwórz ponownie.],
  [Zapisane dane są zgodne ze zmianami.],
)

#przypadek(
  "TC-10",
  [Wyszukiwanie osoby],
  [FR-06],
  [Dziekanat],
  [Osoba o znanym nazwisku i student z numerem albumu.],
  [Wyszukaj po nazwisku, następnie po numerze albumu.],
  [System zwraca odpowiadające rekordy.],
)

#przypadek(
  "TC-11",
  [Przyjęcie kandydata],
  [FR-07],
  [Dziekanat],
  [Zarejestrowany kandydat.],
  [Zmień status na studenta; sprawdź jego dane.],
  [Status studenta oraz przypisany dziennik i plan indywidualny.],
)

#przypadek(
  "TC-12",
  [Własny dziennik],
  [FR-08],
  [Student],
  [Dziennik zawiera dane we wszystkich sekcjach.],
  [Otwórz dziennik; przejrzyj oceny, osiągnięcia, opłaty i stypendia.],
  [Wyświetlone są własne dane i saldo.],
)

#przypadek(
  "TC-13",
  [Cudzy dziennik],
  [FR-08, FR-03],
  [Student],
  [Istnieje drugi student.],
  [Spróbuj odczytać dziennik drugiego studenta przez zmianę identyfikatora żądania.],
  [Odmowa bez ujawnienia istnienia dziennika ani jego danych.],
)

#przypadek(
  "TC-14",
  [Zaległość w opłatach],
  [FR-08],
  [Student],
  [Ujemne saldo.],
  [Otwórz dziennik.],
  [Dziennik jest widoczny wraz z informacją o kwocie zaległości.],
)

#przypadek(
  "TC-15",
  [Wystawienie oceny],
  [FR-09],
  [Pracownik akademicki],
  [Własne zajęcia; zapisany student bez oceny.],
  [Wybierz zajęcia, studenta i poprawną ocenę; zatwierdź.],
  [Ocena zapisana z datą i identyfikatorem aktora; potwierdzenie.],
)

#przypadek(
  "TC-16",
  [Ocena już istnieje],
  [FR-09],
  [Pracownik akademicki],
  [Student ma ocenę z zajęć.],
  [Spróbuj wystawić kolejną ocenę.],
  [System proponuje zmianę istniejącej oceny; nie tworzy duplikatu.],
)

#przypadek(
  "TC-17",
  [Student skreślony],
  [FR-09],
  [Pracownik akademicki],
  [Student skreślony po otwarciu listy.],
  [Spróbuj zapisać ocenę dla skreślonego studenta.],
  [Komunikat błędu i ponowny wybór studenta oraz oceny; brak zapisu.],
)

#przypadek(
  "TC-18",
  [Ocena za cudze zajęcia],
  [FR-09, FR-03],
  [Pracownik akademicki],
  [Zajęcia innego prowadzącego.],
  [Spróbuj wystawić ocenę za te zajęcia.],
  [Odmowa; brak zapisu oceny.],
)

#przypadek(
  "TC-19",
  [Zmiana oceny],
  [FR-10],
  [Pracownik akademicki],
  [Własna wystawiona ocena.],
  [Zmień wartość oceny; odczytaj dziennik.],
  [Nowa wartość zapisana.],
)

#przypadek(
  "TC-20",
  [Usunięcie oceny],
  [FR-11],
  [Pracownik akademicki],
  [Własna wystawiona ocena.],
  [Usuń ocenę; sprawdź dziennik i rejestr zdarzeń.],
  [Ocena usunięta; operacja zarejestrowana.],
)

#przypadek(
  "TC-21",
  [Modyfikacja cudzej oceny],
  [FR-10, FR-11],
  [Pracownik akademicki],
  [Ocena wystawiona przez innego pracownika.],
  [Spróbuj zmienić, a następnie usunąć ocenę.],
  [Obie operacje odrzucone; ocena bez zmian.],
)

#przypadek(
  "TC-22",
  [Dodanie osiągnięcia],
  [FR-12],
  [Pracownik akademicki],
  [Istniejący student z dziennikiem.],
  [Dodaj osiągnięcie; otwórz dziennik.],
  [Osiągnięcie zapisane w dzienniku studenta.],
)

#przypadek(
  "TC-23",
  [Rejestracja opłaty],
  [FR-13],
  [Dziekanat],
  [Saldo studenta wynosi −500 zł.],
  [Zarejestruj opłatę 200 zł; sprawdź saldo.],
  [Opłata zapisana; saldo wynosi −300 zł.],
)

#przypadek(
  "TC-25",
  [Plan ogólny],
  [FR-15],
  [Użytkownik],
  [Zalogowane konto; istnieją zajęcia.],
  [Otwórz ogólny plan uczelni.],
  [Plan przedstawia zajęcia zgodnie z zapisanymi danymi.],
)

#przypadek(
  "TC-26",
  [Plan indywidualny],
  [FR-16],
  [Student i pracownik akademicki],
  [Obie role mają przypisane zajęcia.],
  [Zaloguj się kolejno na oba konta; otwórz plan indywidualny.],
  [Każda osoba widzi własny plan.],
)

#przypadek(
  "TC-27",
  [Zgłoszenie zmiany],
  [FR-17],
  [Pracownik akademicki],
  [Własne zajęcia z zapisanym studentem.],
  [Wybierz zajęcia; podaj nowy termin, zleceniodawcę i uzasadnienie; zatwierdź.],
  [Status oczekująca; plan pozostaje bez zmian.],
)

#przypadek(
  "TC-28",
  [Kolizja terminów],
  [FR-17],
  [Pracownik akademicki],
  [Nowy termin koliduje z własnymi zajęciami.],
  [Zgłoś zmianę; potwierdź mimo ostrzeżenia.],
  [Ostrzeżenie; zgłoszenie oczekujące zawiera informację o kolizji.],
)

#przypadek(
  "TC-29",
  [Anulowanie zmiany],
  [FR-17],
  [Pracownik akademicki],
  [Rozpoczęte zgłoszenie.],
  [Wprowadź dane; anuluj przed zatwierdzeniem.],
  [Brak zgłoszenia i zmian w planie.],
)

#przypadek(
  "TC-30",
  [Akceptacja zmiany],
  [FR-18],
  [Dziekanat],
  [Oczekujące zgłoszenie bez kolizji.],
  [Przyjmij zmianę; sprawdź status, zleceniodawcę i plan.],
  [Status przyjęta; zleceniodawca zapisany; plan zaktualizowany.],
)

#przypadek(
  "TC-31",
  [Odrzucenie zmiany],
  [FR-18],
  [Dziekanat],
  [Oczekujące zgłoszenie.],
  [Odrzuć zmianę; sprawdź status i plan.],
  [Status odrzucona; zleceniodawca zapisany; plan bez zmian.],
)

#przypadek(
  "TC-32",
  [Dane pracownika i wypłata],
  [FR-19],
  [Dziekanat],
  [Dane testowego pracownika.],
  [Zapisz dane bez wypłaty; następnie uzupełnij wypłatę i zapisz.],
  [Oba zapisy poprawne; wypłata jest opcjonalna.],
)

#przypadek(
  "TC-33",
  [Planowanie egzaminu],
  [Scenariusz: Zaplanuj egzamin],
  [Przewodniczący katedry],
  [Istnieją przedmiot i grupa.],
  [Podaj przedmiot, grupę, datę, godzinę, czas trwania, lokalizację i egzaminatorów; odpowiedz na pytanie o poprawkę.],
  [Egzamin zarejestrowany; system potwierdza zaplanowanie.],
)
#przypadek(
  "TC-34",
  [Błędne dane egzaminu],
  [Scenariusz: Zaplanuj egzamin],
  [Przewodniczący katedry],
  [Istnieją przedmiot, grupa i kolidujący egzamin.],
  [Podaj niepoprawne dane; powtórz z kolidującym terminem.],
  [System informuje o błędach i ponownie odpytuje o dane; brak błędnego zapisu.],
)

#przypadek(
  "TC-35",
  [Anulowanie egzaminu],
  [Scenariusz: Zaplanuj egzamin],
  [Przewodniczący katedry],
  [Rozpoczęte planowanie.],
  [Wprowadź dane; przerwij przed zakończeniem.],
  [Brak nowego egzaminu.],
)







== Przypadki testowe niefunkcjonalne

#przypadek(
  "TC-36",
  [Dostępność],
  [NFR-01],
  [Administrator],
  [Monitoring przez rok akademicki.],
  [Rejestruj dostępność i okna serwisowe w niedziele 2:00–5:00; oblicz dostępność.],
  [Co najmniej 99,5%; sposób uwzględnienia okien serwisowych uzgodniony przed pomiarem.],
)

#przypadek(
  "TC-37",
  [Czas odpowiedzi],
  [NFR-02],
  [Tester],
  [Łącze 10 Mb/s; sprzęt średniej klasy.],
  [Wykonaj reprezentatywny zestaw żądań; zmierz czas każdego.],
  [Co najmniej 95% żądań trwa poniżej 1,5 s.],
)

#przypadek(
  "TC-38",
  [Obciążenie],
  [NFR-03, NFR-02],
  [Tester],
  [Skonfigurowany generator obciążenia.],
  [Uruchom 500 jednoczesnych użytkowników wykonujących reprezentatywne operacje; zmierz czasy.],
  [Przy 500 użytkownikach co najmniej 95% żądań trwa poniżej 1,5 s.],
)

#przypadek(
  "TC-39",
  [Szyfrowanie],
  [NFR-04],
  [Administrator],
  [Dostęp do konfiguracji i środowiska testowego.],
  [Sprawdź konfigurację szyfrowania danych osobowych w spoczynku oraz negocjowany protokół transmisji.],
  [AES-256 w spoczynku; TLS 1.3 w transmisji.],
)

#przypadek(
  "TC-40",
  [Drugi składnik],
  [NFR-05],
  [Dziekanat],
  [Konto z MFA.],
  [Zaloguj się poprawnym hasłem bez drugiego składnika; następnie z poprawnym składnikiem; wyloguj i powtórz.],
  [Dostęp dopiero po poprawnym MFA przy każdym logowaniu.],
)

#przypadek(
  "TC-41",
  [Kopie zapasowe i odtwarzanie],
  [NFR-06],
  [Administrator],
  [Kopie i dane ze znacznikami czasu.],
  [Sprawdź harmonogram i historię kopii; zasymuluj awarię na kopii środowiska; odtwórz dane i zmierz czas.],
  [Kopie co 24 h; utrata danych maksymalnie 24 h; odtworzenie maksymalnie 4 h.],
)

#przypadek(
  "TC-42",
  [Dziennik zdarzeń],
  [NFR-07],
  [Administrator],
  [Konto pracownika i dostęp do audytu.],
  [Wystaw, zmień i usuń ocenę; sprawdź wpisy i politykę retencji; zweryfikuj zachowanie na danych o odpowiednim wieku.],
  [Każda operacja ma identyfikator użytkownika i czas; wpisy przechowywane 12 miesięcy.],
)

#przypadek(
  "TC-43",
  [Prawa do danych],
  [NFR-08],
  [Administrator],
  [Syntetyczna osoba i rejestrowane zgłoszenia.],
  [Złóż żądanie dostępu do danych oraz osobne żądanie usunięcia; sprawdź realizację i daty.],
  [Oba prawa zrealizowane w ciągu 30 dni od zgłoszenia.],
)

== Raportowanie i ryzyka

Każdy wynik należy uzupełnić o datę, wersję systemu, osobę wykonującą test, rezultat rzeczywisty i dowód wykonania. W przypadku niezgodności należy zarejestrować błąd, określić jego priorytet, a po poprawce powtórzyć test i odpowiednie testy regresji.

#block[*Ryzyko:* Brak gotowego środowiska lub danych może zablokować wykonanie testów. Testy dostępności i retencji wymagają długotrwałej obserwacji; weryfikacja konfiguracji nie zastępuje pełnego pomiaru.]

#block[*Uwaga:* Przed wykonaniem należy uzgodnić profil obciążenia, konfigurację sprzętu średniej klasy i sposób rozliczania okien serwisowych. Wartości te nie zostały szczegółowo określone w wymaganiach.]

#spis-diagramow()
#spis-tabel()
#spis-makiet()
