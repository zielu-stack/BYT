= Standardy komunikacyjne

Rozdział określa, w jaki sposób członkowie zespołu porozumiewają się między
sobą oraz z klientem, uczelnią „KTAJP”. Ustalone zasady obowiązują przez cały
czas trwania projektu.

== Kanały komunikacji

Zespół komunikuje się w Microsoft Teams lub na żywo. GitHub służy do pracy nad
zadaniami, kodem i dokumentacją. Czas reakcji dotyczy dni roboczych.

#figure(
  table(
    columns: (auto, 1fr, auto),
    align: (left, left, left),
    table.header([Kanał], [Zastosowanie], [Czas reakcji]),
    [Microsoft Teams - czat], [Bieżące pytania, ustalenia w zespole, pisemne potwierdzenia od klienta], [do 24 h],
    [Microsoft Teams - rozmowa], [Spotkania zdalne, sprawy krytyczne, np. awaria systemu], [do 2 h w sprawach krytycznych],
    [Spotkanie na żywo], [Omówienie trudniejszych tematów, prezentacje dla klienta], [według terminarza],
    [GitHub Issues], [Zadania, zgłoszenia błędów i postęp prac], [do 24 h],
    [GitHub Pull Requests], [Przegląd zmian w kodzie i dokumentacji], [do 48 h],
  ),
  caption: [Kanały komunikacji w projekcie],
)

== Spotkania

Spotkania odbywają się w Microsoft Teams lub na żywo. Osoba, która nie może wziąć
udziału, uprzedza o tym zespół najpóźniej dzień wcześniej i zapoznaje się
z notatką.

#figure(
  table(
    columns: (auto, auto, 1fr, 1fr),
    align: (left, left, left, left),
    table.header([Spotkanie], [Częstotliwość], [Uczestnicy], [Cel]),
    [Status zespołu], [raz w tygodniu, 30 min], [cały zespół], [Postęp prac, problemy, podział zadań],
    [Spotkanie z klientem], [co 2 tygodnie, 60 min], [kierownik projektu, analityk, kierownik dziekanatu], [Prezentacja wyników, zebranie uwag],
    [Spotkanie robocze], [w razie potrzeby], [zainteresowane osoby], [Rozwiązanie konkretnego problemu],
  ),
  caption: [Spotkania w projekcie],
)

== Komunikacja z klientem

Klientem projektu jest uczelnia „KTAJP”, reprezentowana przez kierownika
dziekanatu. Za kontakt z klientem odpowiada kierownik projektu. Pozostali członkowie
zespołu przekazują pytania do klienta za jego pośrednictwem, aby klient nie
otrzymywał sprzecznych informacji.

Rozmowy z klientem odbywają się w Microsoft Teams lub na żywo. Zmiana wymagań
ustalona ustnie musi zostać potwierdzona przez klienta pisemnie na czacie
w Microsoft Teams. Dopiero wtedy trafia do dokumentacji i do realizacji.

== Dokumentowanie ustaleń

Z każdego spotkania powstaje krótka notatka zawierająca datę, listę obecnych,
podjęte decyzje oraz zadania wraz z osobami odpowiedzialnymi i terminami.
Notatkę sporządza wyznaczony uczestnik i w ciągu 24 godzin publikuje ją na
kanale zespołu w Microsoft Teams. Dokumentacja projektowa jest przechowywana
w repozytorium GitHub.

== Zasady pracy z repozytorium

- Każda zmiana powstaje na osobnej gałęzi, a nie bezpośrednio na gałęzi `main`.
- Opis zmiany (commit) jest napisany po polsku i krótko mówi, co zostało
  zrobione, np. „Dodano scenariusze przypadków użycia”.
- Zmiana trafia do gałęzi `main` przez Pull Request zaakceptowany przez co
  najmniej jedną inną osobę z zespołu.
- Do repozytorium nie dodaje się wygenerowanych plików PDF dokumentacji.

== Eskalacja problemów

Problem, który blokuje pracę, należy zgłosić od razu, bez czekania na
najbliższe spotkanie. Obowiązuje następująca kolejność:

+ Osoba, która napotkała problem, opisuje go na kanale zespołu.
+ Jeżeli zespół nie znajdzie rozwiązania w ciągu 24 godzin, sprawę przejmuje
  kierownik projektu.
+ Jeżeli problem wpływa na termin lub zakres projektu, kierownik projektu
  informuje klienta i proponuje rozwiązanie.

== Poufność informacji

System przetwarza dane osobowe kandydatów, studentów i pracowników. Danych tych
oraz haseł nie wolno przesyłać czatem ani umieszczać w repozytorium. W testach
i na prezentacjach używa się wyłącznie danych fikcyjnych.
