# Prywatność / Privacy

**PL.** Pasek Zadań by Paker nie ma statystyk ani konta. Ustawienia zapisuje na komputerze w folderze `%APPDATA%\Paker\Taskbar`. Notatka z panelu dnia leży w tym samym folderze w pliku `notatka.txt` i nigdzie nie jest wysyłana. Z internetem łączy się w trzech przypadkach:

- **Pogoda**, tylko gdy wpiszesz miasto: nazwa miasta i jego współrzędne trafiają do serwisu Open-Meteo (open-meteo.com). Bez wpisanego miasta program o nic nie pyta.
- **Okno ustawień**: dolny pasek pobiera z pakersoft.com listę programów Paker i jedną ikonę.
- **Nowa wersja**: raz na dobę program sprawdza na pakersoft.com numer najnowszej wersji.

Każdy z tych serwerów widzi wtedy adres IP, jak przy zwykłym wejściu na stronę. Tytuł muzyki, nazwy okien, ikony programów i stan sprzętu program tylko odczytuje i pokazuje; niczego z tego nie zapisuje ani nie wysyła. Tło paneli to rozmyty obraz ekranu: powstaje w pamięci przy otwarciu panelu i znika po jego zamknięciu. Aby pokazać podgląd okien, program sprawdza naciśnięcia klawiszy tylko pod kątem skrótu Alt+Tab i klawiszy sterujących podglądem; niczego nie zapisuje ani nie wysyła, a obraz okien rysuje sam Windows. Tę funkcję można wyłączyć w ustawieniach. „Prześlij uwagi” otwiera w przeglądarce formularz na pakersoft.com i przekazuje tylko nazwę i wersję programu, platformę oraz język.

**EN.** Taskbar by Paker has no analytics and no account. Settings stay on your computer in `%APPDATA%\Paker\Taskbar`. The note from the day panel is kept in the same folder in `notatka.txt` and is never sent anywhere. It goes online in three cases:

- **Weather**, only after you type a city: the city name and its coordinates go to the Open-Meteo service (open-meteo.com). With no city entered, nothing is requested.
- **Settings window**: the bar at the bottom downloads the list of Paker programs and one icon from pakersoft.com.
- **New version**: once a day the program checks the latest version number on pakersoft.com.

Each of these servers then sees your IP address, as with any visit. Music titles, window names, program icons and hardware status are only read and shown; none of it is stored or sent. The panel background is a blurred picture of the screen, made in memory when a panel opens and discarded when it closes. For window previews the program checks key presses only for the Alt+Tab shortcut and the keys that control the preview; nothing is stored or sent, and Windows itself draws the window images. You can turn this off in the settings. “Send feedback” opens a form on pakersoft.com in your browser and passes only the program name and version, platform and language.
