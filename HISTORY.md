# LazyPix — единая история исходного проекта

> Архивный журнал. Собран 20 ноября 2026 года из **10 файлов README**, ранее находившихся в корне репозитория. Все оригинальные записи сохранены **дословно** с указанием исходного имени файла. Старое имя программы **LazyG** внутри исторических записей оставлено намеренно — именно так оно называлось во время соответствующих изменений.

## Как пользоваться этим файлом

Это история изменений старой Windows-программы, ныне **LazyPix**. Она описывает заявленные изменения, но **не подтверждает** успешную сборку или работоспособность конкретной функции. Исторические команды с `LazyG.csproj` и `LazyG.exe` не являются инструкцией к современной сборке; перед выполнением нужно проверить актуальное имя проекта и `.csproj`.

**Текущее состояние на момент консолидации:** в GitHub обнаружены исходники WPF, файлы C#, ресурсы и каталоги; изменения в них в рамках этой операции **не выполнялись**. Компиляция и запуск Windows-программы этой операцией **не проверялись**. Не путать LazyPix с отдельным репозиторием LazyG и его RGB-ядром.

## Содержание

| Версия / этап | Исходный документ | Основная тема |
| --- | --- | --- |
| 2.2 | README.md | Тёмная тема, редакторы, глобальные горячие клавиши |
| 2.3 | README_2_3.md | Девять иконок классов и интерфейс |
| 2.6 | README_LOCALIZATION.md | Локализация RU/EN |
| 2.7 | README_2_7.md | Флаги и двуязычный каталог |
| 2.8 | README_2_8.md | 438 английских названий |
| 2.9–2.10 | README_PALADIN_ICONS.md | Иконки паладина и EN-псевдонимы |
| 2.11 | README_2_11.md | 27 иконок специализаций |
| 2.12 | README_2_12_FIX.md | Исправление WPF Resource |
| 2.14 | README_2_14.md | 438 записей и 347 иконок |
| 2.15 | README_2_15.md | Двуязычный каталог и поиск |

## Оригинальные записи (без редактирования)

---

### Источник: `README.md`

# LazyG 2.2 — исправления по результатам проверки

Исходники WPF на .NET 10. В среде подготовки нет Windows/.NET SDK, поэтому компиляция и запуск не проверены. **Не заменяйте проверенный EXE до успешной сборки и проверки.**

## Изменения
- Поля ComboBox и подсказки приведены к тёмной теме.
- Все собственные окна подтверждения, уведомления и редакторы используют тёмную тему; окно переименования увеличено, чтобы кнопка помещалась.
- Подсказки кнопок сделаны контрастными.
- Панель классов выровнена влево.
- Режимы повтора обозначены крупными ⟳ и ①.
- Редактор способности: поиск по **неполному стартовому словарю** заклинаний по классу, возможность свободного ввода; Ctrl/Shift отдельными галочками; дополнительная задержка новой способности 200 мс.
- Добавлена регистрация **глобальных** горячих клавиш Windows (RegisterHotKey), включая F6 при активном окне игры, с настройкой комбинаций через кнопку «Горячие клавиши». Если комбинация занята другим приложением, будет предупреждение. В некоторых полноэкранных режимах/при запуске игры от администратора возможны ограничения.
- Основная логика распознавания и драйверная интеграция оставлены без изменений.

## Пока не реализовано
- Полный проверенный каталог всех заклинаний Forever и соответствующие игровые иконки: текущие подсказки охватывают лишь распространённые способности. Нельзя считать список полным.
- Новые графические ассеты для классов и способностей (требуется отдельная проверка лицензий и сопоставления имен).
- Проверка сборки на Windows.

## Сборка
В распакованной папке выполнить:
`dotnet build LazyG.csproj -c Release`

После успешной сборки:
`dotnet publish LazyG.csproj -c Release -r win-x64 --self-contained true -p:PublishSingleFile=true -p:DebugType=None -p:DebugSymbols=false`

Перед тестированием сделайте резервную копию `%LOCALAPPDATA%\WoWForeverAssistant\profiles.json`.


---

### Источник: `README_2_3.md`

# LazyG 2.3 — исправления интерфейса и иконки классов

Основа: исходный архив LazyG 2.2 из чата. Встроены **ровно девять JPG, предоставленных пользователем**. Иконки встроены в WPF Resources и доступны без сети.

## Изменения
- Устранены старые неоднозначности компилятора `Brushes` / `PixelFormat`.
- Новый шаблон `ComboBox` и `ComboBoxItem` (тёмный фон в закрытом поле, в выпадающем списке, при наведении и выборе).
- Панель классов: одинаковые круглые иконки 46×46, фиксированная левая колонка, длинные названия с подсказкой.
- Расширены колонки и место под действия способностей; фиксированные кнопки 38×38.
- Панель запуска/паузы/стопа/теста/горячих клавиш переносится на следующую строку вместо обрезки.
- Окна создания/переименования/подтверждения увеличены; уведомления в основном окне заменены на стилизованные диалоги.
- Логика распознавания пикселей, G Hub и горячих клавиш не менялась.

## Проверка на Windows
1. `dotnet build LazyG.csproj -c Release`
2. `dotnet publish LazyG.csproj -c Release -r win-x64 --self-contained true -p:PublishSingleFile=true -p:DebugType=None -p:DebugSymbols=false`
3. Проверить все 9 классов, выпадающий список специализаций (первая/вторая/третья позиции и наведение), кнопки при минимальном размере окна, попап переименования и Test Win.

**Ограничение:** в текущей Linux-среде отсутствует Windows/.NET SDK, поэтому компиляция и запуск WPF не проверены. XML-файлы проверены на корректность структуры. Не заменяйте рабочий EXE до успешной проверки.


---

### Источник: `README_LOCALIZATION.md`

# LazyG 2.6 — multilingual UI (RU / EN)

Based on LazyG 2.4, without importing the RU spell database. The rotation recognition, pixel matching, profiles, and G Hub driver code are retained.

## What's included
- RU and EN buttons directly beside the LazyG title, with a ~36 px gap.
- Localized main window, class names, action tooltips, status, settings, prompts, and ability editor.
- New log messages are localized. Existing historical log lines are intentionally not rewritten.
- Language persists at `%APPDATA%\LazyG\language.txt`.
- Resource files `Localization/ru-RU.json` and `Localization/en-US.json` are embedded into the single-file EXE.
- Future locales can be added as a new embedded JSON resource using the same Russian source-text keys. `L.AvailableLanguages` discovers embedded language packs, `L.Set("fr-FR")` activates them. New buttons / language menu must be added for new locales.
- Spell names saved by the user and user-defined rotation names are not automatically translated. A bilingual Spell ID catalog is a separate future task.

## Build
`dotnet build LazyG.csproj -c Release`

## Publish
`dotnet publish LazyG.csproj -c Release -r win-x64 --self-contained true -p:PublishSingleFile=true -p:DebugType=None -p:DebugSymbols=false`

The project was inspected and its XAML/JSON parsed, but **not compiled on Windows** in this environment. Please send the first build errors, if any, for correction.


---

### Источник: `README_2_7.md`

# LazyG 2.7 — флаги и каталог способностей RU/EN

- В кнопках RU/EN вместо emoji и буквенных кодов флагов используются встроенные PNG (российский и британский).
- Встроенный `Data/spells_ru_en.json`: русский список из предоставленного TXT и частично сопоставленные английские названия.
- Автоподсказки в редакторе способностей используют язык интерфейса при открытии редактора.
- Английский TXT является индексом источников, а не полным каталогом: поэтому английские подсказки пока неполные. Неизвестные переводы намеренно не выдумываются.
- Выбранное название сохраняется как пользовательский текст, при смене языка уже сохранённая способность автоматически не переименовывается.
- Драйвер, сканирование пикселей и горячие клавиши не изменены.

## Сборка
`dotnet build LazyG.csproj -c Release`

## Публикация
`dotnet publish LazyG.csproj -c Release -r win-x64 --self-contained true -p:PublishSingleFile=true -p:DebugType=None -p:DebugSymbols=false`


---

### Источник: `README_2_8.md`

# LazyG 2.8 — English catalog from supplied list

- Imported **438** distinct English names across all 9 classes from the user-provided WoW_Forever_Abilities(1).txt.
- Added **341** previously missing English entries; retained earlier RU catalog and curated pairs.
- Existing flag PNG buttons and RU/EN interface from 2.7 retained.
- English ability autocomplete uses English names; Russian autocomplete uses Russian names.
- English entries without reliably paired Russian equivalents are independent entries; no speculative translation or Spell ID assigned.
- Source does not distinguish passive talents, active talents or trainer abilities, and does not contain Spell IDs. Do not claim that it is a verified complete client extraction.
- Saved abilities are free text and do not automatically translate after switching UI language.
- No changes to G Hub driver or pixel detection.

## English source counts

- Воин: 43
- Паладин: 47
- Охотник: 48
- Разбойник: 34
- Жрец: 55
- Шаман: 49
- Маг: 58
- Чернокнижник: 48
- Друид: 56

## Build
`dotnet build LazyG.csproj -c Release`


---

### Источник: `README_PALADIN_ICONS.md`

# LazyG 2.9 — иконки паладина

Основа: LazyG 2.8 RU/EN Complete Source.

Добавлены 46 PNG из предоставленного PALADIN.7z (BMP 64×64).
47 русских названий способностей связаны с изображениями из списка пользователя; две способности используют один и тот же файл.

Иконки отображаются:
- в основном списке способностей паладина вместо ✦;
- в выпадающих подсказках при вводе названия способности.

При ручном вводе названия, отсутствующего в таблице, остаётся символ ✦. Иконки других классов пока не изменены.
Имена способности должны совпадать с русским каталогом; в английском режиме сопоставление по EN-названию пока не предусмотрено.

Сборка на Windows с .NET 10 SDK:
dotnet publish -c Release -r win-x64 --self-contained true /p:PublishSingleFile=true

Итоговый EXE: bin\Release\net10.0-windows\win-x64\publish\LazyG.exe

В текущей среде нет Windows/.NET SDK; сборка и запуск не проверены.

## 2.10: EN icons fix

- English names are resolved through the embedded RU/EN spell catalog to the canonical Russian spell name.
- The same PNG is used for RU and EN in both the ability list and the add-ability suggestions.
- No invented translations: an EN name missing from the bilingual catalog cannot be matched automatically.
- Existing rotations with either language name use the same icon when the pair is present.

## 2.10 bilingual mappings
Added 30 EN aliases for RU abilities with icons. English names are linked to the same PNG through the catalog. Some labels are provisional and should be verified against WoW Forever.


---

### Источник: `README_2_11.md`

# LazyG 2.11 — иконки специализаций (27)

Основа: исходники LazyG 2.10 с иконками паладина на RU/EN.

Из пользовательского архива BUIKD.7z взяты все 27 BMP. Они преобразованы в PNG и встроены в приложение.

Для каждого из 9 классов сопоставлены 3 специализации. Значок определяется **классом и сохранённым полем Specialization**, а не пользовательским названием ротации. Например: Маг → Frost → `spell_frost_frostbolt02.png`, даже если пользователь назвал ротацию «Frost Fire».

Значки отображаются:
- в раскрывающемся списке выбора специализации при создании ротации;
- в списке сохранённых ротаций слева;
- рядом с заголовком выбранной ротации в центральной области.

Привязка не зависит от языка интерфейса. Существующие профили используют сохранённую специализацию, иконки у них тоже должны появиться. Данные профилей не изменяются.

Сборка на Windows из корня проекта:
`dotnet publish -c Release -r win-x64 --self-contained true /p:PublishSingleFile=true`

EXE: `bin\Release\net10.0-windows\win-x64\publish\LazyG.exe`

Сборка и запуск в Windows не проверены: в среде отсутствует .NET SDK.


---

### Источник: `README_2_12_FIX.md`

LazyG 2.12: исправлено включение 27 иконок специализаций в WPF Resource при сборке. Иконки привязаны к классу и Specialization, а не к пользовательскому имени. Сборка: dotnet publish -c Release -r win-x64 --self-contained true /p:PublishSingleFile=true. На Windows сборка не проверена.


---

### Источник: `README_2_14.md`

# LazyG 2.14 — WoW Forever spell catalog and icons

- Replaced the previous built-in spell list with all 438 entries from `spell_icon_map.csv` (9 classes).
- Imported all 347 unique WEBP images from `icons.7z` and converted them to PNG resources for WPF. Every CSV row maps to an available icon.
- Ability names are kept exactly as supplied in CSV (English) for both UI language modes. The CSV contains no Russian translations; UI controls can still switch languages.
- Existing saved rotations are not deleted, but any abilities with names absent from the new catalog will display a fallback icon until reassigned.
- Healbot, hotkeys, traffic logic and localization UI were not modified.

Build: `dotnet run -c Release` from the project directory (Windows, .NET 10 SDK). This archive is source code; compilation on Windows is not verified here.


---

### Источник: `README_2_15.md`

# LazyG 2.15 — двуязычный каталог способностей

- 438 записей из пользовательского `spell_icon_map.csv` сопоставлены с русскими вариантами названий; SpellID и иконки не изменены.
- При выборе RU в подсказках и списке ротации показываются русские названия, при EN — английские.
- Поиск подсказок работает по русским и английским названиям.
- В профилях сохраняется исходное английское название, чтобы переключение языка не нарушало связи с иконками.
- Исправлено включение ресурсов PNG всех классов в WPF-проекте.

**Ограничение:** перевод выполнен вручную; русские названия уникальных способностей WoW Forever и отдельных заклинаний могут отличаться от официальной локализации клиента. Для точного соответствия требуется русскоязычная база Forever со SpellID. Существующие произвольные названия сохраняются без перевода.

Сборка: `dotnet run -c Release` из папки с `LazyG.csproj` (Windows, .NET 10 SDK).

---

## Журнал консолидации — 2026-11-20

**Запрос пользователя:** собрать историю README в один файл и удалить лишние README, не затрагивая системные файлы приложения.

**Решение:** все десять README перенесены в этот документ дословно и в хронологическом порядке версий; исходные десять README удаляются из корня. История доступна также через Git-историю коммита.

**Проверка:** содержимое десяти файлов прочитано через GitHub; новая запись содержит каждый исходный текст. **Изменения исходников C#, XAML, изображений и конфигурации сборки не производились.**

**Сборка/тест пользователя:** не проводились. **Следующий шаг:** отдельно проверить актуальный проект и настроить DEV-сборку по прямому запросу пользователя.

---

## LP-0001 — 2026-11-20 15:42 (+07:00) — Введение обязательного подробного журнала изменений

**Статус:** документационное правило введено; тестирование Windows не проводилось.

**Период:** начало 2026-11-20 15:42 (+07:00); точное время завершения фиксируется коммитом GitHub.

**Запрос пользователя:** установить обязательное правило для каждого изменения записывать в `HISTORY.md` дату и время, название работы, причину и подробности реализации, затронутые части программы, результаты пользовательских тестов, найденные ошибки и способы предотвращения их повторения. Объяснить, почему ранние записи имеют другой формат.

**Цель и причина:** при переходе в новый чат сохранять полный контекст, включая неудачные решения, фактическую диагностику и проверенные результаты; предотвратить повторение ошибок из-за потери истории.

**Исходное состояние:** проверен `main`: единственный Markdown-файл `HISTORY.md` после консолидации десяти README. Историческая часть содержит записи версий 2.2–2.15 и консолидации, но не требует точного времени и унифицированных полей.

**Диагностика:** до 2026-11-20 15:42 (+07:00) записи велись в исторических README с разной полнотой. Это **особенность старого процесса документирования**, не ошибка программного кода. Не проставлять вымышленные исторические часы и не объявлять неподтверждённые причины установленными.

**План и решение:** в новом `PROJECT_CONTEXT.md` закрепить обязательный порядок чтения документов, единый журнал `HISTORY.md`, перечень полей, правила работы до и после теста, формат связки ошибок с работами и шаблон. Сохранить оригинальные архивные записи без переписывания.

**Затронутые файлы:** новый `PROJECT_CONTEXT.md`; дополнен `HISTORY.md`. Файлы `.cs`, `.xaml`, `.csproj`, иконки и другие ресурсы не изменялись.

**Как реализовано:** прочитаны текущая история и состав `main`; создан контекстный файл с обязательным стандартом и датой его введения; в историю добавлена эта работа как первая запись нового формата.

**Проверки:** актуальные файлы прочитаны через GitHub. Проверка целостности записи и наличия файлов после коммита — через GitHub. Сборка Windows: **НЕ ПРОВЕРЕНО**, поскольку код не изменялся.

**GitHub:** ветка `main`; ссылка на коммит определяется операцией публикации.

**Передача пользователю на тест:** проверка приложения не требуется; пользователь может проверить содержание документов GitHub.

**Обратная связь пользователя:** ожидается, если потребуется корректировка правил.

**Ошибки и предотвращение повторения:** не создавать параллельные журналы, не переписывать историю задним числом и не выдавать отсутствие тестов за успешный результат. Следующие работы должны фиксировать конкретную причину, затронутые файлы, диагностику, тесты и ссылки.

**Следующий шаг:** применять этот формат ко **всем** последующим изменениям LazyPix.

---

# Архив истории Lua-аддона LazyPix — версии 0.7.7–0.8.30

> Источник: оригинальные `LazyPix_Addon/README_*.txt` из GitHub. Перенос выполнен 2026-11-20; **тексты сохранены дословно**, включая историческое название LazyG, различия методов работы и предупреждения о непроверенных функциях. Даты создания каждой старой версии не известны, поэтому время задним числом не выдумывается. Для поиска конкретного изменения используйте номер версии ниже; начиная с 2026-11-20 15:42 +07:00 для новых работ обязателен журнал с точным временем в этом же файле.

## Реальное состояние аддона в репозитории на момент переноса

- Код расположен в `LazyPix_Addon/Setup.lua` и `LazyPix_Addon/HealthWidget.lua`; TOC: `LazyPix_Addon/LazyG.toc`; графические ресурсы: `Circle.tga`, `CircleGreen.tga`, `CircleOrange.tga`, `CircleRed.tga`.
- `LazyG.toc`: `Interface: 16001`, `Version: 0.8.30`, `OptionalDeps: Sonah, MaxDps, Hekili, JustAssistedCombat, RotationMaster`, `SavedVariablesPerCharacter: SonahRotationSetupDB`.
- В текущих исходниках ещё употребляются прежние технические имена `LazyG`, `/lazyg`, `SonahRotationSetupDB`. **Не переименовывать их автоматически**: это может повлиять на загрузку аддона, привычные команды и сохранённые настройки.
- Текущая версия **0.8.30 TEST**; её README отдельно заявляет отсутствие тестирования в WoW Forever. Ни одно описание ниже не является доказательством успешной проверки в клиенте.
- История демонстрирует эволюцию от Sonah-режима к пяти источникам, отдельному предпросмотру книги заклинаний, индикаторам здоровья/предметов, GCD, cooldown/range/cast и косметической рамке. Не смешивать эти алгоритмы с Windows-распознаванием RGB.

## Оригинальные записи аддона по версиям


### LazyPix_Addon/README_0.7.7.txt

LazyG 0.7.7
Shift + right-click the circular traffic light to toggle settings (outside combat).
Regular left click: green; regular right click: orange.
No other behavior changed from 0.7.6.


### LazyPix_Addon/README_0.7.8.txt

LazyG 0.7.8
- Combat movement: PLAYER_STARTED_MOVING / PLAYER_STOPPED_MOVING events, no secret GetUnitSpeed comparison.
- Secret health: native StatusBar dark overlay, proportional to health; NOT an exact 10% binary cutoff in combat.
- Outside combat with readable health: exact configured HP cutoff.
- Existing click, traffic modes and Shift+Right Click retained.
- If status bar cannot accept secret values, fallback remains grey.


### LazyPix_Addon/README_0.7.9.txt

LazyG 0.7.9: status now reports actual standing state used by the circle, event counter, safe speed and HP availability. Ensures health overlay is above icon. No guarantee of exact 10% cutoff with secret HP.


### LazyPix_Addon/README_0.8.0.txt

LazyG 0.8.0: HP threshold uses native Step ColorCurve and two icon layers. Gray base above threshold, bright color at/below threshold; secret HP is never compared in Lua. Traffic light unchanged from 0.7.9. If client lacks Step curves, icon stays gray and /lazyg status reports curve=unsupported.


### LazyPix_Addon/README_0.8.1.txt

LazyG 0.8.1: Health frame preview in Sonah setup mode.
When setup mode starts via minimap launcher, the health frame shows a bright red border and full-color selected consumable. Right click on the health frame cycles forward through healthstones and health potions in bags; left click cycles backward. The number in the bottom shows the selected entry. Preview ends with setup mode or on combat start. Normal HP threshold, traffic light and secure item clicks remain unchanged.


### LazyPix_Addon/README_0.8.2.txt

LazyG 0.8.2 TEST
Removed hard dependency on Sonah; Sonah is now an optional load-order dependency.
Standalone traffic light and health widget remain unchanged.
Sonah preview mode requires Sonah to be enabled.
MaxDps integration is NOT implemented yet; requires testing with exact Forever build files.

### LazyPix_Addon/README_0.8.3.txt

LazyG 0.8.3 TEST - MaxDPS mode

- Sonah remains optional. LazyG traffic light and health potion widget work independently.
- /lazyg maxdps selects MaxDPS native MaxDpsSpellFrame as the rotation indicator.
- /lazyg on uses Sonah preview if available; when Sonah is absent and MaxDPS is loaded, it selects MaxDPS.
- /lazyg off leaves MaxDPS running; restores its spellFrame.enabled setting if LazyG changed it.
- No changes to MaxDps or MaxDps_Hunter are required.
- MaxDPS owns its frame visibility and its actual recommended spell; it will not display an icon if MaxDPS rotation is inactive.
- No in-game test performed. Test outside combat; then confirm abilities update in combat.


### LazyPix_Addon/README_0.8.4.txt

LazyG 0.8.4 TEST (unverified in game)
Automatic selection: Sonah if ready, otherwise MaxDPS. When both are ready, Sonah priority.
/lazyg source auto | sonah | maxdps ; /lazyg on/off.
Editor overlay exactly matches the native source icon (Sonah/MaxDPS). Left previous, right next.
MaxDPS preview pool comes from its currently registered action-bar spells, not its exact priority list.
No addon files modified outside LazyG. Healbot and traffic light unchanged.
In combat preview closes automatically. No spell casting.


### LazyPix_Addon/README_0.8.5.txt

LazyG 0.8.5 TEST

Single 52x52 LazyG rotation display. Sonah RECOMMENDATION, Hekili Primary passive subscription, MaxDPS 0.2s cached spell read. Preview cycles same frame, out of combat only. No changes to HealthWidget.lua or rotation addons.

Minimap LazyG: left start calibration; right stop. Preview: left previous, right next. Drag live LazyG frame by left mouse to move (out of combat).
Commands: /lazyg source auto|sonah|maxdps|hekili, /lazyg on, /lazyg off.
If multiple rotation addons are active, auto order: Sonah, MaxDPS, Hekili. Select manually with /lazyg source ... and reload/save preference.

Test with a single rotation addon enabled first, verify preview and real combat recommendations. Secret Values / protected combat rendering must be tested in WoW Forever. Restore prior 0.8.4 archive for rollback.


### LazyPix_Addon/README_0.8.6.txt

LazyG 0.8.6 TEST

Changes from 0.8.5:
- One startup notice (about 2 seconds after PLAYER_LOGIN) lists detected ready rotation engines and identifies which engine LazyG uses.
- If multiple engines are detected, shows a source command example and options.
- /lazyg help (and /lazyg without arguments) shows all existing commands.
- Existing source precedence and manual source preference remain unchanged.

No changes to HealthWidget.lua, MaxDPS, Sonah or Hekili. Other display logic unchanged.

Test with Sonah and MaxDPS together, with Sonah+Hekili, individually, and no rotation addons. Test /lazyg help and /lazyg source maxdps. In-game confirmation required. Roll back to 0.8.5 if necessary.


### LazyPix_Addon/README_0.8.7.txt

LazyG 0.8.7 TEST
Единый фрейм: Shift+ЛКМ — перетаскивание, Shift+ПКМ — настройки ширины/высоты (32–160 UI-единиц). Значения сохраняются для персонажа. В бою изменение положения и размера запрещено. Светофор, хилпот и адаптеры ротаций не изменены.


### LazyPix_Addon/README_0.8.8.txt

LazyG 0.8.8 TEST — idle-frame visibility fix

- Outside preview mode, the rotation frame is hidden when the selected engine has no recommended icon.
- The frame appears when a recommendation arrives.
- In preview/setup mode, the same frame is always shown with the selected spell.
- Exiting setup restores the live recommendation or hides the frame if none exists.
- Sonah, MaxDPS, Hekili adapters and HealthWidget.lua are unchanged.

TEST build: verify in WoW Forever, including combat and secret texture values.

### LazyPix_Addon/README_0.8.9.txt

LazyG 0.8.9 TEST — Hekili display synchronization fix

- Read the currently shown Hekili Primary/AOE first icon from its original UI, including overrides.
- Fallback to already published output when no visible Hekili icon is available.
- Listen for both Primary and AOE output changes.
- Refresh Hekili every 0.2 s from existing UI/output, without asking Hekili to calculate a rotation.
- Sonah, MaxDPS, Healbot and traffic light logic remain unchanged.

TEST in WoW Forever: verify displayed icons change in combat and when switching between Primary/AOE.


### LazyPix_Addon/README_0.8.10.txt

LazyG 0.8.10 TEST - independent saved positions

Fixed Setup.lua rotation frame using the same SavedVariables position key as HealthWidget.lua.
Rotation frame now uses SonahRotationSetupDB.rotationPosition. Health widget and traffic light keep existing SonahRotationSetupDB.position unchanged.
The rotation frame may return to its default position once after upgrading; move it with Shift + left drag to save a separate location.
Rotation sources, traffic light behavior, potion indicator and settings are unchanged.
Test in WoW Forever required; not a stable release.


### LazyPix_Addon/README_0.8.11.txt

LazyG 0.8.11 TEST — preview overlay fix

В режиме настройки больше не показывается декоративная золотистая рамка UI-ActionButton-Border поверх иконки ротации.
Иконка отображается без этой перекрывающей текстуры, чтобы выбирать RGB-пиксели.
Остальная функциональность сохранена из 0.8.10.

Проверить в WoW Forever: войти в режим настройки, перебрать иконки, убедиться в отсутствии наложения, выйти и проверить обычную ротацию.


### LazyPix_Addon/README_0.8.12.txt

LazyG 0.8.12 TEST — visual cooldown and range indicators

Based on LazyG 0.8.11 TEST.

- Recommended spell icon greys out for a readable global cooldown, independent spell cooldown, or out-of-range result.
- A bright short segment travels around the frame perimeter during a readable global cooldown.
- For secret GCD timings, the standard WoW cooldown edge is used where possible, without manipulating protected numbers in Lua.
- No effect is applied in icon-preview/editing mode; existing saved positions, sizes, source adapters, health widget and traffic light are retained.
- When the source does not supply a public numeric SpellID or combat API values are secret, spell-specific CD/range state may be unavailable. Unavailable range (nil) does not mean out of range.

IMPORTANT: Desaturation changes the actual onscreen RGB colors. Existing Windows LazyG ability-pixel samples may no longer match during GCD, cooldown, or out-of-range. Verify pixel detection before normal use.

Tests: Lua syntax verified with texlua. Gameplay behavior and Secret Values handling require testing in WoW Forever.


### LazyPix_Addon/README_0.8.13.txt

LazyG 0.8.13 TEST — minimap button positioning

- Minimap icon is anchored to the minimap rim (not a fixed top-left offset).
- Hold left mouse button and drag around the minimap rim to reposition.
- Short left/right clicks retain their original editor actions.
- Saved position: SonahRotationSetupDB.minimapAngle (separate from rotationPosition and position).
- Rotation frame, adapters, traffic light and health potion code unchanged.

Testing: drag icon, /reload, relog; check left/right click, and minimap position.
Game testing is required before marking the release stable.


### LazyPix_Addon/README_0.8.14.txt

LazyG 0.8.14 TEST
Fix: forward declare minimapAngle and PlaceMinimapButton so PLAYER_LOGIN correctly restores minimap placement and continues creating the rotation frame.
No changes to rotation adapters, HealthWidget, or GCD visuals.
Test in WoW Forever: frame in preview, live recommendations, minimap dragging, /reload persistence.

### LazyPix_Addon/README_0.8.15.txt

LazyG 0.8.15 TEST — ordinary cooldown detection

Fixed: if C_Spell.GetSpellCooldown returns protected startTime/duration, use its non-secret isActive flag to dim the recommended spell while cooldown is active. Existing public-time GCD/normal-CD distinction stays unchanged.

When times are protected, isActive can also represent GCD; the frame is dimmed but the source of cooldown cannot be distinguished by this fallback.

No changes to adapters, minimap, frame settings, HealthWidget, or existing GCD border indicator.

Test in WoW Forever: ordinary cooldown (especially while in combat), GCD, editor icon brightness, hiding frame without recommendation, and Lua errors.


### LazyPix_Addon/README_0.8.16.txt

LazyG 0.8.16 TEST — GCD border and Blizzard duration support

Based on 0.8.15. Changes confined to Setup.lua and TOC.
- Persistent gold hollow border and subtle outer glow around the rotation frame.
- For public GCD timing: gold moving segment along the exterior perimeter.
- For secret GCD timing: native Blizzard Cooldown with DurationObject.
  This native fallback is a radial cooldown, NOT a square perimeter snake.
- When editor is active no GCD graphics are drawn; icon is color-correct.
- Existing CD/range dimming, Sonah, MaxDPS, Hekili, HP and traffic light untouched.

Test in WoW Forever especially combat/Secret Values and RGB recognition.


### LazyPix_Addon/README_0.8.17.txt

LazyG 0.8.17 TEST — GCD display correction

Based on 0.8.16, modifies only Setup.lua and TOC.
- Blizzard Cooldown from GetSpellCooldownDuration(61304) is the primary GCD animation.
- Listens to SPELL_UPDATE_COOLDOWN; avoids resetting the animation every 0.1 seconds.
- Perimeter segment remains available only if GCD timing is not secret.
- No GCD animation in icon setup mode.
- Original border and all rotation adapters, traffic light and healbot unchanged.

In WoW Forever test GCD during combat, out of combat, after /reload,
then check that no Blizzard Lua error appears and RGB sampling remains usable.


### LazyPix_Addon/README_0.8.18.txt

LazyG 0.8.18 TEST — GCD border progress

Changes in Setup.lua only:
- Rotation icon rim is green when GCD is not active.
- When GCD has readable timestamps, the rim becomes dark and red fills its
  perimeter clockwise: top, right, bottom, left. Completion returns it to green.
- If WoW Forever protects GCD timing, a solid red border indicates active GCD;
  the existing native Blizzard cooldown frame remains responsible for exact timing.
  No fake progress or arithmetic on secret values is attempted.
- Red progress is outside the icon, avoiding extra overlays on RGB sampling area.
- In icon calibration mode, the rim is green and progress disabled.

Not changed: Sonah / MaxDPS / Hekili adapters, traffic light, healpot, minimap,
keyboard controls, frame sizing and position.

Testing in WoW Forever required. Lua parse check only; no live game test.
Previous archive 0.8.17 can be used for rollback.


### LazyPix_Addon/README_0.8.19.txt

LazyG 0.8.19 TEST — GCD red rim progress detection fix

Исправлено: красное заполнение рамки теперь запускается по реальным
доступным startTime/duration GCD 61304 независимо от isActive.
При защищённом времени используется только индикатор активности
и штатный Cooldown Blizzard (если доступны).

Остальные функции, адаптеры, светофор и хилпот не изменены.

Проверка в игре: при активной рекомендации применить способность
с GCD; увидеть заполнение рамки красным и возврат к зелёному.
Тестировать вне боя и в бою, с /reload.


### LazyPix_Addon/README_0.8.20.txt

LazyG 0.8.20 TEST — Healbot cooldown detection

Исправлена проверка готовности Health Potion/Healthstone в HealthWidget.lua:
сначала C_Spell.GetItemCooldown(id).isActive (NeverSecret), затем резервная
проверка числовых времён C_Container.GetItemCooldown.
Если оба способа недоступны, предмет остаётся серым во избежание
ложной индикации доступности.

/lazyg status показывает ID предмета, видимость HP, готовность и API-источник
проверки кулдауна. Светофор, аддоны ротаций и GCD не изменены.

Проверить в WoW Forever при здоровье выше и ниже порога, когда предмет
готов и когда находится на кулдауне; затем /lazyg status.

### LazyPix_Addon/README_0.8.21.txt

LazyG 0.8.21 TEST — cosmetic GCD frame progress

- GCD frame visual uses a fixed 1.5-second timer, started by UNIT_SPELLCAST_SUCCEEDED for the player.
- Red border fills clockwise; returns to green after 1.5 seconds.
- Removed GCD 61304 polling, duration objects, and Blizzard cooldown overlay.
- This is a visual approximation, not an accurate GCD measure. Off-GCD casts may also trigger it.
- Existing ordinary cooldown, range, adapters, and health widget unchanged.
- In editor mode GCD animation is disabled.


### LazyPix_Addon/README_0.8.22.txt

LazyG 0.8.22 TEST — Casting/Channeling dimming

- Recommended ability icon dims while the player casts a non-instant spell or channels.
- Uses player-only UNIT_SPELLCAST_START/STOP/FAILED/FAILED_QUIET/INTERRUPTED and CHANNEL_START/STOP events, no protected cast-time arithmetic.
- Existing 1.5-second cosmetic red GCD perimeter, regular CD and range checks unchanged.
- Setup/preview stays bright.
- HealthWidget.lua unchanged.
- Game test required: normal cast, interrupted cast, canceled cast, channeled spell, editor preview.


### LazyPix_Addon/README_0.8.23.txt

LazyG 0.8.23 TEST — Player spellbook editor

- Editor spell list now comes from C_SpellBook (player bank) rather than Sonah, MaxDPS, or Hekili.
- Includes active learned spells from general/class/spec pages (including racial actives).
- Excludes passives, future spells, pet spells, profession pages, off-spec entries, and duplicate SpellIDs.
- The editor can now open with no rotation addon active.
- A saved editor index is shared across rotation sources; previous source-specific saved indices are left untouched.
- Live recommendations still use the existing Sonah, MaxDPS and Hekili adapters.
- Setup.lua is the only Lua file changed. HealthWidget.lua is unchanged.
- Learned active spells inside flyout groups are included when the flyout APIs are available.
- Requires in-game testing on WoW Forever.


### LazyPix_Addon/README_0.8.24.txt

LazyG 0.8.24 TEST — Sonah recommendation synchronization

- Sonah is now included in the existing 0.2-second refresh of the current live recommendation, as MaxDPS and Hekili already were.
- This reads Sonah.Engine:Current() only; it does not recalculate or change Sonah rotations.
- Existing RECOMMENDATION listener remains unchanged.
- Fix targets a stale icon in LazyG after changing a Sonah profile without /reload.
- HealthWidget.lua, spellbook preview, visuals, minimap and other adapters were not modified.
- Requires in-game verification.


### LazyPix_Addon/README_0.8.25.txt

LazyG 0.8.25 TEST — JustAC integration

Added JustAC / JustAssistedCombat as a fourth rotation recommendation source.
The adapter reads the actual displayed first action from JustAC.spellIcons[1]
without invoking JustAC SpellQueue or recalculating rotations.

Selection: /lazyg source justac
Automatic selection: /lazyg source auto
Priority (when multiple addons are active): Sonah, MaxDPS, Hekili, JustAC.

JustAC support in this test uses its standard visible queue display.
If its main queue is hidden or using another display mode, LazyG hides its
recommendation; alternative nameplate-overlay-only display is not yet supported.
WAIT placeholders are ignored. Macro images can be shown without a SpellID.

The preview still reads active non-passive spells from the player spellbook.
HealthWidget.lua and the other adapters are unchanged.

Static source review only. Requires in-game validation on WoW Forever.


### LazyPix_Addon/README_0.8.26.txt

LazyG 0.8.26 TEST — RotationMaster adapter

Added RotationMaster 2.1.1 as a fifth passive recommendation source.
The adapter reads the first live recommendation from
RotationMaster.nextWindow.icons[1], without evaluating its rotation.
Requires Rotation Master's "Preview Spells" display to be enabled.
Sample/empty recommendations are ignored. Item icons are forwarded, but
item IDs are not treated as spell IDs for cooldown or range checks.
Some gated overlay effects in RotationMaster may render separately from
its base texture and are not replicated by this adapter.

Commands: /lazyg source rotationmaster ; /lazyg source auto ; /lazyg help
Automatic priority: Sonah > MaxDPS > Hekili > JustAC > RotationMaster.

Editor still reads the player's spellbook; HealthWidget.lua unchanged.
Static source verification only. Test in WoW Forever before approving.

### LazyPix_Addon/README_0.8.27.txt

LazyG 0.8.27 TEST — один ранг способности в режиме настройки

В режиме настройки чтение книги заклинаний группирует известные активные
способности по локализованному названию и показывает только один ранг.
При наличии subName выбирается ранг с наибольшим номером; если номер не
определяется — используется последняя подходящая запись книги.
Рекомендуемый ранг определяется исключительно при построении списка.
Все источники рекомендаций, светофор, хилпот и GCD не изменены.

Проверить: /lazyg on, перелистывание способностей, отсутствие повторов
рангов (например, Укус змеи). В самой игре пока не проверено.


### LazyPix_Addon/README_0.8.28.txt

LazyG 0.8.28 TEST — MaxDPS/Hunter visual timing correction

- Auto Shot (75), Shoot (5019) and Auto Attack (6603) do not restart the decorative 1.5-second rim animation.
- Removed false cooldown dimming from isActive when start/duration are secret or unavailable; this cannot reliably distinguish the shared GCD from a longer ability cooldown.
- Verified standard, readable long cooldowns, range and cast/channel dimming logic is unchanged.
- Other adapters, spellbook preview, minimap, and HealthWidget.lua unchanged.

Test in-game: Hunter MaxDPS Auto Shot over 5+ seconds, cast an ability, confirm one completed rim cycle and icon undims after genuine cooldowns/casts; test a long ordinary cooldown and out-of-range grey state.


### LazyPix_Addon/README_0.8.29.txt

LazyG 0.8.29 TEST

Косметическая рамка отделена от логики доступности способностей.
Красная рамка запускается от успешного применения заклинания персонажем на 1,5 секунды, Auto Shot/Shoot/Auto Attack исключены для предотвращения постоянного перезапуска.
Она не влияет на затемнение, ротации, CD, range и каст.
Таймер не сбрасывается при исчезновении рекомендации; при скрытом фрейме или предпросмотре эффекты не отображаются.
Проверить отдельно в WoW Forever.


### LazyPix_Addon/README_0.8.30.txt

LazyG 0.8.30 TEST — независимое затемнение GCD

Исправлено: после успешного применения способности игроком иконка
затемняется на ориентировочные 1,5 секунды (кроме Auto Shot, Shoot, Auto Attack).

Это отдельный таймер gcdDimUntil, не связанный с косметической
анимацией рамки cosmeticStart. Рамка не влияет на затемнение,
а затемнение не управляет рамкой.

Условия обычного CD, дальности, каста и channeling не изменены.
Важно: таймер приблизительный и не определяет реальный GCD по API.
Изменения только Setup.lua, LazyG.toc и этот README.
Версия не тестировалась в WoW Forever.

## Итоги чтения исходников и архивной истории аддона — 2026-11-20 16:19 (+07:00)

**Охват:** 34 README, версии `0.7.7–0.8.30`; актуальные `LazyG.toc`, `Setup.lua`, `HealthWidget.lua`. Все 34 исходных README перенесены выше **дословно**, в исходном хронологическом порядке. Их исторические даты/часы не установлены.

**Эволюция функций:**
- `0.7.7–0.8.1`: светофор, управление режимами, обход защищённых значений движения/здоровья, условие HP через WoW ColorCurve, предпросмотр лечебных предметов.
- `0.8.2–0.8.6`: снята жёсткая зависимость от Sonah, интегрированы MaxDPS и Hekili; единый фрейм и автоматический приоритет; добавлены команды выбора источников и сообщение о готовых источниках.
- `0.8.7–0.8.14`: перетаскивание/размер фрейма, отсутствие пустой иконки без рекомендации, синхронизация Hekili, разделение ключей сохранения координат, устранение накладывающейся на RGB предпросмотр рамки, визуальная индикация CD/range/GCD, перемещение кнопки миникарты и исправление порядка объявления переменных.
- `0.8.15–0.8.22`: несколько итераций обработки обычных CD, Secret Values и GCD; затем переход к косметической рамке фиксированной длительности; доработка готовности лечебных предметов и затемнения во время каста/channeling.
- `0.8.23–0.8.26`: настройка через изученные активные способности из книги заклинаний, синхронизация Sonah, адаптеры JustAC и RotationMaster (всего пять источников).
- `0.8.27–0.8.30`: удаление дублей рангов при предпросмотре; предотвращение непрерывного перезапуска рамки Auto Shot/Shoot/Auto Attack; исправление ложного затемнения CD; независимая косметическая рамка и приблизительное затемнение GCD.

**Ошибки, которые нельзя повторять:** общий ключ положения фрейма ротации и HealthWidget приводил к конфликту; таймер косметической рамки не должен управлять фактической доступностью спелла; `isActive` при защищённых значениях может отражать общий GCD, а не долгий CD; затемнение меняет RGB-пиксели, которые распознаёт Windows-программа; при защищённых HP/GCD нельзя делать числовые сравнения; после релога положение миникарты зависит от корректного порядка объявления функции.

**Статусы:** большинство последних README прямо помечены `TEST`, для `0.8.30` указано «не тестировалась в WoW Forever». Парсинг Lua и исторические проверки в отдельных записях **не равны игровому тесту**. Сборка Windows в этой работе не выполнялась.

**Обсуждённое, но не реализованное данным изменением требование:** при нескольких загруженных основных ротационных аддонах предупреждать о конфликте, не учитывать классовые модули отдельно, не выбирать источник автоматически. В текущем Lua всё ещё присутствуют `/lazyg source ...` и приоритет автоматического выбора. Менять это только отдельной задачей.

---

## LP-0002 — 2026-11-20 16:19 (+07:00) — Объединение истории Lua-аддона и единого контекста двух компонентов

**Компонент:** Windows + Addon (только документация, исходный код не изменён).
**Версии компонентов:** Windows — без изменений; Addon `0.8.30 TEST` — без изменений.
**Статус:** документация обновлена; поведение приложения и аддона не проверялось.
**Время:** начало 2026-11-20 16:00 (+07:00), запись оформлена 2026-11-20 16:19 (+07:00); время завершения определяется коммитом GitHub.
**Запрос пользователя:** прочитать добавленную папку аддона и все её README; объединить историю; зафиксировать совместную разработку Windows-программы и Lua-аддона в одном чате/репозитории, ввести общий подробный журнал изменений для обоих.
**Причина и цель:** до этой работы контекст охватывал преимущественно Windows-часть, отдельные старые README аддона дробили историю между файлами и чатами; это повышало риск повторения ошибок и потери решений.
**Проверено до изменения:** GitHub `main`, `LazyPix_Addon/LazyG.toc`, части `Setup.lua` и `HealthWidget.lua`, 34 README с версий `0.7.7–0.8.30`, `PROJECT_CONTEXT.md` и `HISTORY.md`.
**Решение:** добавить в `HISTORY.md` оригинальные тексты всех старых README и обзор технических решений, в `PROJECT_CONTEXT.md` закрепить два компонента, обязательную маркировку `Windows`/`Addon`/`Windows + Addon` и единый журнал. После сверки полного переноса удалить только дублирующие README из `LazyPix_Addon/`.
**Затронутые файлы:** `HISTORY.md`, `PROJECT_CONTEXT.md`; удалены исключительно `LazyPix_Addon/README_*.txt` (34 файла). **Не тронуты:** `.toc`, `.lua`, `.tga`, C#, XAML, .csproj, каталоги и изображения.
**Диагностика:** фактическая версия TOC `0.8.30`, исторические наименования `LazyG` не равны текущему имени репозитория; эти идентификаторы оставлены для совместимости. Исторические README указывают несколько важных регрессий в визуальных индикаторах и сохранениях.
**Проверка:** до коммита подтверждено наличие всех 34 исходных текстов в `HISTORY.md`; после коммита требуется сверить дерево GitHub. Запуск WoW и компиляция Windows: **НЕ ПРОВЕРЕНО** (код не изменён).
**GitHub:** `main`; точная ссылка на коммит доступна в истории GitHub.
**Передача на тест:** не требуется для правки документации; пользовательские игровые тесты `0.8.30` отсутствуют в доступном README.
**Обратная связь пользователя:** ожидается.
**Как не повторить ошибки:** всегда сверять две части системы и реальные версии; не считать косметическое отображение реальным GCD и не путать статус в README с проверкой; протоколировать точные файлы, причину, тест и пользовательский фидбэк.
**Следующий шаг:** проверить совместимость текущих исходников обеих частей в игре на соответствующих клиентах по будущему запросу; не менять архитектуру без разрешения.


---

## LP-0003 — 2026-11-20 16:27–16:29 (+07:00) — Полное переименование Windows и Lua в LazyPix

**Компонент:** Windows + Addon.
**Статус:** DEV, готово к проверке сборки/игровому тесту.
**Запрос пользователя:** заменить во всём актуальном исходном коде Windows-программы и Lua-аддона все упоминания старого названия LazyG на LazyPix, включая названия проекта, ресурсов, интерфейса, команд и аддона.
**Причина:** единое название двух компонентов и отсутствие старого бренда в исполняемом коде.
**Исходная проверка:** GitHub `main`, исходные файлы .cs/.xaml/.csproj/.json/.lua/.toc, имена изображений и история проекта. Перед работой: Windows `LazyG.csproj` (AssemblyName LazyG); Lua `LazyPix_Addon/LazyG.toc`, Version 0.8.30 TEST; 2 Lua-модуля.
**Диагностика и связанные риски:** в Windows старое имя встречалось в заголовках, локализации, настройке языка и путях значка; в Lua — в slash-команде, именованных фреймах, глобальной таблице связи с HealthWidget, путях текстур и TOC. Простая замена без согласования имени папки WoW и TOC могла бы оставить аддон незагружаемым/без иконок.
**Техническое решение и затронутые файлы:**
- `LazyG.csproj` → `LazyPix.csproj`, `AssemblyName=LazyPix`; `Assets/LazyG.ico` и `Assets/LazyG.png` → `Assets/LazyPix.ico` / `Assets/LazyPix.png` без изменения бинарного изображения; пути обновлены в XAML и .csproj.
- Заголовки и сообщения: `MainWindow.xaml`, `MainWindow.xaml.cs`, `EditorDialogs.cs`, `GlobalHotkeys.cs`, `Localization.cs`, `Localization/en-US.json`, `Localization/ru-RU.json`.
- `LazyPix_Addon/Setup.lua`, `LazyPix_Addon/HealthWidget.lua`: надписи, имена глобальных объектов фреймов, API-связка `LazyPixHealthWidget`, slash-команда `/lazypix`, текстуры из папки `LazyPix_Addon`.
- `LazyPix_Addon/LazyG.toc` → `LazyPix_Addon/LazyPix_Addon.toc` (в WoW имя TOC должно совпадать с именем каталога), заголовок LazyPix; версия 0.8.30 сохранена.
- `PROJECT_CONTEXT.md` актуализирован; исторические исходные записи `HISTORY.md` **не переписаны задним числом**.
**Совместимость:** переменная сохранений WoW `SonahRotationSetupDB`, имена C# пространств `WoWForeverAssistant`, пути профилей Windows `%LOCALAPPDATA%\WoWForeverAssistant` и JSON-ключи сериализации сохранены: они не содержат старый бренд и изменение их могло бы нарушить совместимость. Язык Windows теперь сохраняется в `%APPDATA%\LazyPix\language.txt`: прежний выбор языка из старого каталога автоматически не переносится; по умолчанию RU, язык можно выбрать снова.
**Проверки:** сверка текстовых вхождений и целостности GitHub-дерева после коммита. Windows dotnet publish и игровой тест Lua **НЕ ПРОВЕРЕНЫ** на момент записи. Следует проверять загрузку TOC, текстуры, команду `/lazypix`, фрейм рекомендаций, HealthWidget, переменные профиля и публикацию одного EXE. Не объявлять релиз.
**Ошибка, которую нельзя повторять:** не переименовывать только TOC без каталога или пути текстур; не менять SavedVariables `SonahRotationSetupDB` без миграции; не утверждать, что успешная текстовая замена означает успешную сборку/игровую работу.
**Обратная связь пользователя:** ожидается.
**Следующее действие:** проверка Windows Actions и игровая проверка Lua; исправления фиксировать в новом ID с диагностикой и ссылкой на этот пункт.


**Дополнение LP-0003 — 2026-11-20 16:32 (+07:00), результаты GitHub Actions:** коммит переименования [2afec9293174ec4e1b057433380eab185f2bcd51](https://github.com/Vi22Rus/LazyPix/commit/2afec9293174ec4e1b057433380eab185f2bcd51). Windows-сборка [Actions #44711416326](https://github.com/Vi22Rus/LazyPix/actions/runs/44711416326) завершилась **success**. Шаги `dotnet publish` для `LazyPix.csproj` и `upload-artifact` завершились **success**. Артефакт `LazyPix-Windows-DEV`, ID `14617128624` (архив примерно 75,4 МБ). Проверена корректность имён файлов и отсутствие `LazyG` в актуальных текстовых исходниках программы и аддона. **НЕ ПРОВЕРЕНО:** запуск Windows EXE пользователем, загрузка WoW аддона, сохранение настроек и реальное распознавание RGB; статус версии остаётся DEV.


## LP-0004 — 2026-11-23 (точное время не зафиксировано) — индекс CHANGELOG и проектный AGENTS на согласовании
**Компонент:** Windows + Addon (только документация).
**Версии:** Windows без изменения; Lua 0.8.30 TEST без изменения.
**Статус:** CHANGELOG.md создан в main; AGENTS.md подготовлен только локально для просмотра пользователя, в GitHub НЕ опубликован.
**Запрос:** изучить репозиторий и подготовить инструкции AGENTS.md, не публикуя их без просмотра; создать CHANGELOG.md.
**Причина и решение:** существующий PROJECT_CONTEXT.md запрещал параллельные журналы. Новый CHANGELOG.md оформлен только кратким индексом, с явной ссылкой на HISTORY.md как единственный подробный источник истины; архив истории не переписывался.
**Проверены файлы:** PROJECT_CONTEXT.md, HISTORY.md, LazyPix.csproj, LazyPix_Addon/LazyPix_Addon.toc, Setup.lua, HealthWidget.lua и структура .github/workflows.
**Изменения:** новый CHANGELOG.md; эта запись HISTORY.md. Ни один файл исходного кода, Lua, ресурсов, workflow не изменён.
**GitHub:** [создание CHANGELOG.md](https://github.com/Vi22Rus/LazyPix/commit/062cda48ecd54a49f09eb5a1ea70ca01dd438a7d); коммит настоящей записи фиксируется отдельно. Ветка main.
**Проверки:** GitHub подтвердил создание CHANGELOG.md; проверки сборки Windows и загрузки в WoW НЕ ТРЕБУЮТСЯ для docs-only, НЕ ПРОВОДИЛИСЬ.
**Обратная связь:** ожидается согласование AGENTS.md пользователем.
**Следующий шаг:** по разрешению пользователя опубликовать отредактированный AGENTS.md; текущий черновик в GitHub отсутствует.


## LP-0005 — 2026-11-23 (время не зафиксировано) — полное документирование каждого нового коммита
**Компонент:** Windows + Addon (документационные правила).
**Версии:** Windows без изменения; Lua 0.8.30 TEST без изменения.
**Статус:** DOCS ONLY; код и workflow не менялись.
**Запрос пользователя:** отныне полностью отражать все коммиты в CHANGELOG.md: что сделано, где сделано и зачем сделано.
**Причина:** краткий индекс не фиксировал отдельные изменения и их технические причины, что мешало восстановлению истории разработки.
**Решение и файлы:** CHANGELOG.md — правило и запись с 2026-11-23; PROJECT_CONTEXT.md — согласование исключения из прежнего запрета на параллельный CHANGELOG; HISTORY.md — эта подробная запись. AGENTS.md отредактирован только в локальном черновике и в GitHub не опубликован.
**Проверки:** содержание документов проверено; игровой тест и dotnet publish НЕ ПРОВЕРЕНЫ (docs-only). Исходная ветка main; точный SHA итогового коммита доступен через историю GitHub.
**Обратная связь:** ожидается утверждение черновика AGENTS.md.
**Следующая задача:** применять правило для каждого следующего коммита независимо от ветки и версии.


## LP-0006 — 2026-11-23 — публикация согласованного AGENTS.md
**Компонент:** Windows + Addon, документация; версии кода без изменения, Addon 0.8.30 TEST.
**Статус:** DOCS-ONLY. **Запрос:** пользователь утвердил AGENTS.md и разрешил публикацию в main.
**Что/где/зачем:** новый корневой AGENTS.md с правилами по актуальным источникам, git-веткам, совместимости, 5 адаптерам исходного 0.8.30, GCD/рамке, проверкам Windows и Lua; детализация коммита в CHANGELOG.md. Нужен единый стандарт для всех следующих чатов.
**Проверки:** GitHub commit и наличие файла; CI и игровой тест НЕ ПРОВЕРЕНЫ (нет изменений кода).
**Откат:** возврат к родительскому main commit. **Следующий шаг:** экспериментальную разработку вести только в отдельной ветке.


## LP-0007 — 2026-11-23 — isolated Auto Connect branch, removal of old rotation adapters
**Компонент:** Lua Addon; версия 0.8.30 TEST (main) → 0.8.31-dev (experiment).
**Запрос:** создать отдельную ветку аддона для Auto Connect, удалить все пять адаптеров без изменений main.
**Зачем:** независимое экспериментальное основание для нового механизма обнаружения, подключения и fallback-адаптеров; исключить использование старой жёсткой интеграции.
**Изменения:** LazyPix_Addon/Setup.lua — удалены Sonah/MaxDPS/Hekili/JustAC/RotationMaster и относящиеся к ним обнаружение, подписки, команды выбора и опрос; при отсутствии провайдера live-иконка скрывается. LazyPix_Addon/LazyPix_Addon.toc — удалены OptionalDeps пяти источников, версия 0.8.31-dev. HealthWidget.lua и Windows-программа без изменений.
**Что сохранено:** фрейм, предпросмотр из spellbook, позиционирование, настройки, миникарта, GCD и косметика, светофор и хилбот.
**Результат:** исходники подготовлены в experimental/addon-auto-connect; Auto Connect ещё НЕ РЕАЛИЗОВАН, боевые рекомендации в этой ветке пока отсутствуют.
**Проверки:** статическая проверка ссылок/структуры; игровой тест и проверка Lua runtime НЕ ПРОВЕРЕНЫ. MAIN и 0.8.30 TEST — точка отката.
**Следующий шаг:** отдельная реализация универсального контракта подключения и discovery со строгими ограничениями WoW API.


## LP-0008 — 2026-11-23 — исправлена склейка обработчика slash-команды в Auto Connect experiment
**Компонент:** Addon 0.8.31-dev, только экспериментальная ветка.
**Причина:** после автоматического удаления блоков адаптеров в Setup.lua появилась некорректная строка SLASH_LAZYPIX1end), из-за которой Lua не загрузится.
**Исправление:** LazyPix_Addon/Setup.lua — удалить ошибочный фрагмент, оставить единственное присваивание SLASH_LAZYPIX1 и существующий SlashCmdList.LAZYPIX.
**Проверка:** статическая проверка структуры и отсутствия adapter references; реальный lua interpreter/игровой тест НЕ ПРОВЕРЕНЫ.
**Предыдущий коммит:** 3047ac7c7e595c7793681eb8b3bf249e1ffd5b59. **Откат:** main 0.8.30 TEST. **Следующий шаг:** тест загрузки аддона в игре до начала реализации Auto Connect.

## LP-0009 — 2026-11-23 — Auto Connect: discovery, provider contract and generic adapter
**Компонент/версия:** Addon 0.8.31-dev → 0.8.32-dev, только experimental/addon-auto-connect. Windows без изменений.
**Запрос:** реализовать три согласованных уровня подключения без восстановления пяти исходных жёстких адаптеров.
**Исходное состояние:** ветка после LP-0008, нет источников рекомендаций; сохранены собственный фрейм, миникарта, предпросмотр, HealthWidget.
**Реализация:** новый AutoConnect.lua с регистрацией провайдера, обнаружением загруженных аддонов и TOC X-LazyPix-Provider, универсальным адаптером по опубликованному пути; Setup.lua считывает рекомендацию через Auto.Read, обрабатывает ADDON_LOADED, PLAYER_LOGIN и OnUpdate, предоставляет /lazypix sources и /lazypix source <id>. TOC грузит новый модуль перед Setup. AUTOCONNECT.md документирует интерфейс; tests/autoconnect_test.lua задаёт mock-сценарий.
**Безопасность и границы:** API `secret values` при проверке числа SpellID; protected текстуру не сравнивать. Никакого вызова чужих вычислителей ротаций и поиска произвольных текстур. Сторонним аддонам без публичного результата требуется внешний мост. При двух провайдерах выбор по priority и id. Сохранён HealthWidget.lua и SavedVariables.
**Проверки:** статические проверки структуры; тест написан, но Lua интерпретатор и WoW Forever не запускались. Пользовательское тестирование ОЖИДАЕТСЯ. 
**Риски:** совместимость C_AddOns/TOC API WoW Forever, фактические публикуемые источниками значения, секретные текстуры; при несовместимости источник отсутствует, а иконка скрыта.
**Rollback:** предыдущий коммит d96f8d5d167556222b6c9ebeebaff1e1cea5c1c7; стабильная точка старой линейки — main 0.8.30 TEST.
**Следующий шаг:** запустить Lua 5.1 тест, проверить /reload, /lazypix sources, подключить один конкретный живой источник в отдельном минимальном мосте.


## LP-0010 — 2026-11-23 — Lua 5.1 CI и совместимость имён источников
**Компонент:** Lua Addon 0.8.32-dev, experiment-only.
**Проблема:** slash-команда нижнего регистра могла не выбрать провайдер с именем TestRot. Отсутствовал CI для Lua Auto Connect.
**Изменения:** Auto.SetPreferred сравнивает зарегистрированные имена без учёта регистра и отказывает при неоднозначном совпадении; Lua mock test проверяет ввод в нижнем регистре; AUTOCONNECT.md уточняет поведение; отдельный GitHub Actions workflow проверяет luac5.1 и запускает Lua mock.
**Зачем:** надёжная диагностика до WoW Forever.
**Проверки:** CI ожидает запуска после commit, игровой тест и полная совместимость WoW API НЕ ПРОВЕРЕНЫ.
**Предыдущий коммит:** ef02e5c98fe7b28850d88ce33cac7637048a332f.
**Откат:** main 0.8.30 TEST, для экспериментальных тестов — предыдущий SHA.
**Следующий шаг:** проверить результаты Actions и живое подключение совместимого источника.


## LP-0011 — 2026-11-23 — зафиксирован фактический PASS GitHub Actions Auto Connect
**Компонент:** Lua Addon 0.8.32-dev, experimental/addon-auto-connect, документация.
**Событие:** workflow https://github.com/Vi22Rus/LazyPix/actions/runs/45097646800 завершился SUCCESS для исходного SHA f8df11d6c98675115892f1e51f63022c872180a6.
**Проверки:** все файлы AutoConnect.lua, Setup.lua, HealthWidget.lua и mock-тест проверены luac5.1; mock autoconnect_test.lua исполнен под Lua 5.1 (PASS). Наличие шага CI не доказывает корректную работу WoW protected/secret API.
**Файлы:** CHANGELOG.md, HISTORY.md (docs-only). Цель — сохранить фактическое подтверждение CI с отчётливой оговоркой о границах.
**Результат:** GitHub Actions PASS; WoW Forever — НЕ ПРОВЕРЕНО; Windows — не затронут.
**Откат:** f8df11d6c98675115892f1e51f63022c872180a6. **Следующая задача:** проверить реального совместимого провайдера в WoW, с /lazypix sources и тестом смены target/rotation recommendation.

## LP-0012 — 2026-11-23 — P01–P05 anonymous protocol discovery
**Компонент:** Lua Addon 0.8.32-dev → 0.8.33-dev, experimental/addon-auto-connect, Windows без изменений.
**Запрос пользователя:** сохранить пять алгоритмов чтения сторонних готовых ротационных рекомендаций без названий продуктов в исполняемом модуле; подтвердить протокол несколькими независимыми признаками. Новые аддоны в дальнейшем добавлять как новые протоколы.
**Тест пользователя и причина:** 0.8.32-dev в WoW Forever обнаружил 8 загруженных аддонов, зарегистрировал 0 совместимых источников. При неизвестном стороннем аддоне это соответствует ограничению прежнего механизма. Прямой автоматический универсальный доступ к рекомендациям любого аддона невозможен без доступного интерфейса.
**Источники:** актуальные Setup.lua из main, AutoConnect.lua экспериментальной ветки, Sonah.zip, Hekili_Forever.zip и JustAC.zip. Исходники 3.3.5 не использованы для функций WoW Forever.
**Решение:** ProtocolDiscovery.lua с пятью анонимными стратегиями и независимыми структурными доказательствами; обнаружение по экспортированным таблицам и AceAddon, блокировка ambiguous и source changed; не вызывать чужой ротационный evaluator; считывать только готовый результат. Старые RegisterProvider и RegisterAdapter сохраняются, как и фрейм/предпросмотр/мини-карта/светофор/GCD.
**Изменённые файлы:** LazyPix_Addon/ProtocolDiscovery.lua (новый модуль), AutoConnect.lua (вызов Scanner), Setup.lua (slash диагностика), LazyPix_Addon.toc, AUTOCONNECT.md, tests/autoconnect_test.lua, CHANGELOG.md, HISTORY.md. HealthWidget.lua, Windows и main не затронуты.
**Проверки:** Lua mock test и luac через CI должны быть проверены после push. В игре P01–P05 НЕ ПРОВЕРЕНЫ, взаимодействие с секретными полями/защитой WoW и с RGB Windows НЕ ПРОВЕРЕНО. Приоритет: тест /reload, /lazypix protocols, /lazypix sources, появление рекомендации, смена цели, режим настройки и UI.
**Статус:** DEV, передача пользователю на тест после CI. **Rollback:** 548d01dc386a7d4a1830e6bb003e522f8b372195; main отдельно сохраняет 0.8.30 TEST.
**Следующий шаг:** выполнить тест в WoW Forever, исправлять только подтверждённые отказы; затем подключать новые источники как новые структурные протоколы.

## LP-0013 — 2026-11-23 — отдельная Lua 5.1 CI-проверка ProtocolDiscovery.lua
**Причина:** новый модуль создан в LP-0012, а workflow до этого не включал его в самостоятельную проверку `luac5.1 -p`.
**Файлы:** .github/workflows/lazypix-addon-autoconnect-dev.yml, CHANGELOG.md, HISTORY.md.
**Изменение:** добавлена строка проверки ProtocolDiscovery.lua в существующий job до исполнения mock-теста.
**Проверки:** GitHub Actions после push; фактический результат вне этого commit. Игровые интеграции не проверены.
**Ветка:** experimental/addon-auto-connect, addon 0.8.33-dev; код Lua и Windows не изменён.
**Rollback:** c425c075af864b575a1aed6edca8d35258ef6653.

## LP-0014 — 2026-11-23 — зафиксирован успех CI 0.8.33-dev
**Компонент:** Lua Addon, documentation-only, версия остаётся 0.8.33-dev.
**Событие:** GitHub Actions #45099960062 для c0942c1732ecd340d8502dafbd3b489859b62dca завершился SUCCESS: luac5.1 -p AutoConnect, ProtocolDiscovery, Setup, HealthWidget, test; затем lua5.1 autoconnect_test.lua PASS. Предыдущий #45099908592 для c425c075af864b575a1aed6edca8d35258ef6653 тоже SUCCESS.
**Причина/изменения:** зафиксировать достоверный результат в CHANGELOG.md и HISTORY.md, не приписывая Lua CI полноценный игровой тест. Исходники и CI workflow не менялись.
**Границы:** интеграция с настоящими источниками WoW Forever, secret values и Windows RGB НЕ ПРОВЕРЕНА.
**Ветка и откат:** experimental/addon-auto-connect; откат на c0942c1732ecd340d8502dafbd3b489859b62dca; main без изменений.
**Дальше:** пользовательский /reload, /lazypix protocols, /lazypix sources и сравнение иконки в бою с источником.

## LP-0015 — 2026-11-23 — 0.8.34-dev: диагностика и исправление обнаружения P01–P05
**Компонент:** Lua Addon 0.8.33-dev → 0.8.34-dev, experimental/addon-auto-connect; Windows без изменений.
**Запрос:** пользователь обнаружил отказ подключения к работающему ротационному источнику и статус not-found для всех пяти протоколов. Попросил исправить и максимально подробно объяснить причину в CHANGELOG.md.
**Проверенные источники:** GitHub ProtocolDiscovery.lua, AutoConnect.lua, Setup.lua, tests/autoconnect_test.lua на экспериментальной ветке; исходники из приложенного Sonah.zip — Core/Init.lua (Listen), Core/Organisms/Engine.lua (Current), Core/Organisms/Registry.lua (ActiveSpec); старый Setup.lua из main. В референсе P01 действительно есть 3 структурных поля. Прямая причина отказа именно в клиенте пользователя пока не доказана.
**Диагностика:** обнаружен объективный дефект в enumerate(): неупорядоченный pairs(_G) останавливался после 12000 записей, мог пропустить источник; field() отсеивал userdata фреймы. Один глобальный список без подробных счётчиков не позволял локализовать отказ. Для устранения ложных выводов диагностика теперь показывает 3–4 признака по лучшему одному объекту, а также суммарные количества. Совпадения полей у разных объектов не суммируются в готовый протокол.
**Решение и файлы:** ProtocolDiscovery.lua — полный обход, userdata field, диагностические probes/report/Diagnostics; Setup.lua — slash /lazypix protocol debug; tests/autoconnect_test.lua — mock P01+счётчики; toc — 0.8.34-dev; AUTOCONNECT.md — описание. HealthWidget.lua и Windows не изменены.
**Риски:** полный обход _G может затрачивать CPU, особенно при /lazypix protocol debug; доступность отдельных структур зависит от экспорта и фактической загрузки; UI-иконки могут появляться только позже. Protected/secret значения не вычисляются или сравниваются; выводимые debug показатели не содержат имён сторонних продуктов.
**Проверки:** GitHub Actions Lua 5.1 запланирован по push; реальный тест в игре 0.8.34-dev НЕ ПРОВЕРЕН. Тест 0.8.33-dev с P01 — FAIL со слов пользователя. Откат: 0bf9045794502c341bc3f82e3f190862d44634aa. main без изменений.
**Следующий шаг:** /reload, /lazypix protocols, /lazypix protocol debug, /lazypix sources. По P01 исследовать реальную цепочку отсутствующего признака и уже затем коррекцию, если не заработает.

## LP-0016 — 2026-11-23 — зафиксирован PASS CI для P01–P05 0.8.34-dev
**Причина:** завершился запуск тестов LP-0015, необходимо записать реальный результат для отслеживания регрессий.
**Изменение:** только CHANGELOG.md и HISTORY.md. Код, версия Lua-аддона и Windows не изменены.
**Проверено:** https://github.com/Vi22Rus/LazyPix/actions/runs/45100816270 — SUCCESS для eb31e97082cad6c1135df902480439b67717ce90; luac5.1 -p для всего Lua ядра, включая ProtocolDiscovery.lua, и integration mock PASS с регрессией P01.
**Не проверено:** WoW Forever реальное подключение, стабильность frame/secret API, RGB Windows. Предыдущий пользовательский результат 0.8.33-dev — все not-found — остаётся фактическим.
**Ветка:** experimental/addon-auto-connect; 0.8.34-dev; откат eb31e97082cad6c1135df902480439b67717ce90.
**Дальше:** пользовательский тест /lazypix protocols и /lazypix protocol debug.

## LP-0017 — 2026-11-23 — устранение регулярных зависаний Auto Connect
**Компонент/версия:** Addon 0.8.34-dev → 0.8.35-dev, experimental/addon-auto-connect, Windows и main неизменны.
**Сообщение пользователя:** P01 registered со всеми 4 признаками YES, остальные P02–P05 not-found; ~92% CPU у модификаций, сильные фризы, WoW Lua timeout 2026-11-23 09:36:47 (+07:00), stack [CAMERAORSELECTORMOVE]. Это подтверждает живое обнаружение P01, но не подтверждает успешную передачу рекомендации.
**Кодовая первопричина ресурсоёмкости:** Auto.Tick в каждом кадре, каждые 2 с Auto.Scan→Protocol.Scan с полным обходом _G и диагностическими переборами для каждой стратегии; стоимость выросла после удаления лимита 12000 в LP-0015. Оценка доли CPU требует отдельного профилирования.
**Решение:** Auto.Tick только проверяет флаг pending нового ADDON_LOADED; сканирование по событию с двухсекундной задержкой, не периодическое. Подробный report только по ручной команде protocol debug; protocols читает состояния из памяти. Переключение стратегии и существующее считывание 0.2 с оставлены.
**Изменены:** AutoConnect.lua, ProtocolDiscovery.lua, Setup.lua, LazyPix_Addon.toc, tests/autoconnect_test.lua, AUTOCONNECT.md, CHANGELOG.md, HISTORY.md. HealthWidget.lua и Windows не менялись.
**Проверки:** добавлен Lua 5.1 mock на отсутствие повторного idle scan, CI по push ожидается; реальный WoW-тест 0.8.35-dev НЕ ПРОВЕРЕН. Приоритет: загрузка без фриза, отсутствие фризов в течение нескольких минут, /lazypix protocols, рекомендация P01.
**Rollback:** 797609222569e0a6ee9486cd82307f3d6f40a9aa только для Git-отката, не для игрового использования из-за фризов.

## LP-0018 — 2026-11-23 — исправлен устаревший mock-тест тяжёлой диагностики
**Отказ CI:** run #45101538694 (commit c3872a0c45d6aff8bbb3ded13e341b4f013b6062) — Lua 5.1 compile check PASS, integration mock FAIL, tests/autoconnect_test.lua:80 ожидал Registry.ActiveSpec=yes после обычного Scan().
**Первопричина:** LP-0017 умышленно отключил вызов report() в обычном Scan() для снижения CPU, но проверка диагностического содержимого не была обновлена. Это ошибка теста, не доказанный дефект P01.
**Исправление:** в тесте P01 вызвать Protocol.Scan(true), поскольку диагностика должна запрашиваться явно; не включать отчёты обратно в обычный цикл. Исходники аддона и Windows не изменяются; только test, CHANGELOG, HISTORY.
**Статус:** 0.8.35-dev, experimental/addon-auto-connect; повторная проверка CI ожидается, WoW Forever НЕ ПРОВЕРЕНО.
**Откат:** c3872a0c45d6aff8bbb3ded13e341b4f013b6062.

## LP-0019 — 2026-11-23 — CI PASS после оптимизации 0.8.35-dev
**Результат:** https://github.com/Vi22Rus/LazyPix/actions/runs/45101617271 SUCCESS для cc60599096ec2256e2cab1ed17b9232b4d442bdd, Lua 5.1 compile check и Auto Connect integration mock. В том числе тесты на отсутствие фонового сканирования и коалесцирование загрузок. Прошлый FAIL run 45101538694 сохранён в LP-0018.
**Файлы:** CHANGELOG.md, HISTORY.md (только документы). Версия 0.8.35-dev, experimental/addon-auto-connect.
**Статус:** CI PASS; реальный FPS/CPU и отсутствие timeout в WoW Forever НЕ ПРОВЕРЕНЫ.
**Откат:** cc60599096ec2256e2cab1ed17b9232b4d442bdd.

## LP-0020 — 2026-11-23 — убрано собственное GCD-затемнение, состояние от источника
**Компонент:** Lua Addon 0.8.35-dev → 0.8.36-dev, experimental/addon-auto-connect, Windows/main не изменены.
**Пользовательский тест:** подключение известных источников работает, однако LazyPix запускает свою GCD-затемнённость и на способностях без GCD. Просьба отключить локальную GCD-логику и брать доступность из материнского фрейма.
**Диагностика:** Setup.lua устанавливал gcdDimUntil+1.5с при UNIT_SPELLCAST_SUCCEEDED и RefreshVisuals учитывал свои cooldown, range и playerCasting/Channeling. Изучен Sonah.zip/UI/Display.lua: основная иконка сереет по rec.waiting/rec.noPower и rec.outOfRange с showRangeTint. Другие источники не обязаны публиковать такое состояние единообразно.
**Решение:** Source-controlled third boolean dimmed в API; отсутствие третьего состояния — нейтральное отображение, не выдумывать GCD. P01 по опубликованным полям, P04/P05 — уже применённая десатурация UI-текстуры. P02/P03 не добавляют непроверенное состояние. Собственный GCD и таймер декоративной рамки по CAST остановлены.
**Файлы:** Setup.lua, AutoConnect.lua, ProtocolDiscovery.lua, LazyPix_Addon.toc, tests/autoconnect_test.lua, AUTOCONNECT.md, CHANGELOG.md, HISTORY.md. Остальная функциональность сохраняется.
**Проверки:** GitHub Actions ожидается, Lua 5.1 mock; в WoW Forever и с Windows RGB НЕ ПРОВЕРЕНО. Риски: оттенок RGB изменён; P01 secret/unpublished состояния; источники P02/P03 не публикуют визуальную затемнённость.
**Откат:** 2670cf5459b7ee1b346fcfc3e0862a3e62f462e0. DEV, не релиз.

## LP-0021 — 2026-11-23 — CI PASS для изменения затемнения 0.8.36-dev
**Причина:** завершилось тестирование коммита LP-0020.
**Результат:** https://github.com/Vi22Rus/LazyPix/actions/runs/45102575958 — SUCCESS для 3e33da27fe017acd6ac3dc84f1ff87a7155f2a55. Lua 5.1 compile check и mock integration test PASS.
**Файлы:** CHANGELOG.md, HISTORY.md; код не менялся. Аддон 0.8.36-dev, experimental/addon-auto-connect.
**Границы:** в WoW Forever GCD/без-GCD, CPU, визуальное совпадение с родительской иконкой, Windows RGB НЕ ПРОВЕРЕНЫ. Откат: 3e33da27fe017acd6ac3dc84f1ff87a7155f2a55.

## LP-0022 — 2026-11-23 — Исправление распознавания P03/P04/P05 без возврата тяжёлого сканирования

**Компонент:** Lua-аддон LazyPix, версия 0.8.36-dev → 0.8.37-dev; Windows-программа и ветка main без изменений.
**Запрос/инициатор:** пользователь подтвердил обнаружение P01/P02 в реальной игре и сообщил о failure P03/P04/P05. Просьба внести исправления и сохранить подробную историю причин и реализации.
**Цель и симптомы:** новые обезличенные протоколы должны уверенно находить совместимые источники готовых рекомендаций и сохранять их алгоритмы чтения. В 0.8.36-dev не обнаруживались Hekili Forever, JustAC и Rotation Master, несмотря на подключение двух других источников. Статус конкретных кодов диагностики P03/P04/P05 в этом тесте не предоставлен.
**Исходные проверенные файлы:** экспериментальная ветка `experimental/addon-auto-connect`, последняя исходная версия `8ef6ddfa16d4609915516ff97200773f7847cc99`; `ProtocolDiscovery.lua`, `AutoConnect.lua`, `Setup.lua`, `tests/autoconnect_test.lua`, TOC, CI workflow, PROJECT_CONTEXT и CHANGELOG/HISTORY. Источники WoW Forever: локальные `Hekili_Forever.zip`, `JustAC.zip`; для P05 дополнительно текущий открытый GitHub `corporategoth/rotationmaster` (`main.lua`, `UI/preview.lua`). Сторонние исходники не копировались в LazyPix; API WoW 3.3.5 не использовались.
**Диагностика:** P03 `match` проверял `tableField(t,"settings")`, но в Hekili его `Engine.settings` находится в `Engine/Settings.lua`; метод Subscribe и структура Output доступны на Engine. P04 прежний `enumerate` вызывал AceAddon лишь при `type(LibStub)=="function"`, но JustAC поставляет вызываемую таблицу с метаметодом `__call`, поэтому объект AceAddon не попадал в список. Кроме того `spellIcons[1]` создаётся после основного фрейма; ранний обязательный поиск первой иконки блокировал распознавание. P05 требовал уже созданную первую рекомендацию, а актуальный Rotation Master создаёт окно `nextWindow` и кнопки динамически, включая случаи пустой очереди. Это объективные дефекты исходных условий; окончательное подтверждение конкретной причины игрового отказа возможно только после нового теста.
**Выбор решения:** исправить структуру P03, разрешить callable-table LibStub, разделить поиск сигнатуры и получение первой иконки. Для позднего создания UI не возвращать дорогостоящие `Auto.Scan()->Protocol.Scan()->enumerate(_G)` каждые две секунды, которые ранее привели к Lua timeout: сохранять небольшую группу подходящих публичных корневых таблиц во время единственного полного поиска и проверять только их раз в 3 секунды. P05 не включать без фактически существующего окна и трёх подтверждающих методов; не подбирать произвольные UI-фреймы.
**Изменённые файлы и функции:**
- `LazyPix_Addon/ProtocolDiscovery.lua`: P03 match/ready исправлены на `Engine.settings`; P04 match проверяет `mainFrame/spellIcons/GetProfile/UpdateFrameSize`; P05 match проверяет `nextWindow.frame/icons/AddRecommendation/ReleaseChildren/Valid` и не требует `icons[1]` в discovery; `enumerate` поддерживает table/function LibStub; `prepareLate`, `RefreshLate` — кэширование и лёгкая проверка поздно созданных UI, без полного скана; диагностические пробы обновлены.
- `LazyPix_Addon/AutoConnect.lua`: `Auto.Tick` запускает лишь лёгкий `RefreshLate` раз в 3 с; глобальный Auto.Scan по-прежнему событийный и по явной команде.
- `LazyPix_Addon/tests/protocol_recovery_test.lua` (новый): P03, P04 через AceAddon, P05 с поздним окном, чтение текстуры/SpellID и отсутствие полного сканирования в idle.
- `.github/workflows/lazypix-addon-autoconnect-dev.yml`: syntax/run для нового теста.
- `LazyPix_Addon/LazyPix_Addon.toc`: версия 0.8.37-dev.
- `LazyPix_Addon/AUTOCONNECT.md`, `CHANGELOG.md`, `HISTORY.md`: подробная документация и обратная связь.
**Что не менялось:** исполняемые P01 и P02; собственный фрейм/редактор, HealthWidget и светофор, сохранения SonahRotationSetupDB, Windows RGB, клавиатура/G Hub, ветка main.
**Проверки:** Lua 5.1 compile и автоматические mock-тесты запланированы GitHub Actions после публикации. Результаты ещё неизвестны, поэтому статус CI — ожидается. Повторное тестирование пользователем в WoW Forever — ожидается; нельзя заявлять, что P03/P04/P05 уже работают в игре. Тест FPS/Lua CPU, визуального совпадения/затемнения и Windows RGB также ещё НЕ ПРОВЕРЕН.
**Граница безопасной нагрузки:** лёгкий RefreshLate читает только ранее сохранённые таблицы, глобальный обход не запускается периодически; при отсутствии публичного интерфейса протокол может остаться не найденным, даже с новой логикой.
**GitHub:** ветка experimental/addon-auto-connect; SHA этого коммита доступен в истории, код публикуется вместе с документацией.
**Откат:** `8ef6ddfa16d4609915516ff97200773f7847cc99` (0.8.36-dev). Не откатываться на 0.8.34-dev как на игровую сборку — там был подтверждён timeout.
**Следующая задача:** проверить CI; затем в WoW Forever выполнить `/reload`, `/lazypix protocols`, `/lazypix sources`, сравнить первую рекомендацию P03/P04/P05 и CPU. Для P05 включить Preview Spells; учесть, что отсутствие первой рекомендации при пустой очереди — не отсутствие структурного соединения.

## LP-0023 — 2026-11-23 — зафиксирован успешный Lua CI для P03/P04/P05 0.8.37-dev
**Компонент:** Addon, документация, `experimental/addon-auto-connect`; версия не изменялась.
**Реальный результат:** GitHub Actions https://github.com/Vi22Rus/LazyPix/actions/runs/45103333906 SUCCESS для commit 5999059c6d50744fe50f10d2ce76baa152e98e05: compile check Lua 5.1, `autoconnect_test.lua` и `protocol_recovery_test.lua` PASS.
**Что/где/почему:** уточнены статусы CHANGELOG.md и HISTORY.md после LP-0022, без исходного кода и конфигурации; подтвердить синтаксис и mock-сценарии позднего создания UI без утверждения реальной игровой совместимости.
**Непроверено:** WoW Forever P03/P04/P05, нагрузка Lua после лёгкого RefreshLate, доступность рекомендаций и Windows RGB.
**Откат:** 5999059c6d50744fe50f10d2ce76baa152e98e05. **Следующий шаг:** пользовательский тест, при выявлении ошибок — отдельный LP-0024.

## LP-0024 — 2026-11-23 — Серый слой от cooldown родительской иконки
**Компонент:** Lua Addon 0.8.37-dev → 0.8.38-dev. Windows/main без изменений. Ветка experimental/addon-auto-connect.
**Обратная связь пользователя:** после того как все пять источников стали обнаруживаться, родительский фрейм показывает затемнённую круговую анимацию восстановления, а LazyPix показывает яркую иконку, создавая ошибочное впечатление готовности. Просьба передавать именно состояние «кулдаун идёт», без круга, серым слоем на время восстановления.
**Диагностика и источник:** Setup.lua ранее получал иконку, SpellID и dimmed, отдельного сигнала cooldown не было. Не возвращать искусственный GCD 1.5 секунды, удалённый в LP-0020. В Sonah.zip/UI/Display.lua опубликован Display:Frames().icon.cooldown; в JustAC.zip/UI/UIFrameFactory.lua у первой кнопки есть .cooldown с анимацией. В Hekili_Forever.zip/UI/Styles/Classic.lua cooldown тоже существует, но P03 не имеет подтверждённого безопасного пути к конкретному родительскому UI-объекту; RotationMaster UI/preview.lua не гарантирует виджет cooldown; P02 также не имеет унифицированного опубликованного cooldown фрейма. Не объявлять поддержку непроверенной.
**Решение:** опциональный четвёртый boolean cooldownActive через ProtocolDiscovery/AutoConnect, безопасное чтение IsShown/GetCooldownTimes и проверка только публичных start/duration (миллисекунды; GetTime секунды), неизвестные/секретные значения — nil. P01 резервно использует rec.waiting только если parent cooldown нечитаем. P04 использует опубликованную первую кнопку. На стороне Setup создаётся отдельная тёмно-серая полупрозрачная текстура поверх иконки, показываемая только при cooldownActive==true. По false/nil/смене иконки/входе в preview она скрывается; нельзя выдавать nil за подтверждённую доступность.
**Изменённые файлы:** LazyPix_Addon/ProtocolDiscovery.lua (parentCooldown, primaryFrameCooldown, P01, P04); AutoConnect.lua (Auto.Read fourth result); Setup.lua (greyOverlay, Draw/RefreshVisuals/ReadCurrent, отключение слоя в preview); LazyPix_Addon.toc (0.8.38-dev); tests/protocol_recovery_test.lua (cooldown active→expired); AUTOCONNECT.md, CHANGELOG.md, HISTORY.md. Собственный GCD и глобальное сканирование каждые 2 секунды не возвращены.
**Проверки:** после push Lua 5.1 синтаксис и mock-тесты в GitHub Actions; игровой тест FPS/CPU, корректности серого слоя P01/P04, передачи secret values, off-GCD, RGB Windows пока НЕ ПРОВЕРЕН. Статус DEV.
**Риски:** виджет родителя может пользоваться duration-objects с ограниченным API или скрывать свои cooldown поля; тогда статус unknown (не рисуем ложное затемнение). Для P02/P03/P05 до подключения проверенного источника cooldown-сигнала серый слой не гарантируется. Серый оттенок меняет пиксели RGB, проверить связь с Windows.
**Откат:** 7478c7d8d889ba4cd66a8ec81a0e43be5cfd39a3. **Следующая задача:** игровой тест длительного cooldown: серый слой активен при восстановлении и полностью исчезает по окончании; затем исследовать отдельный безопасный UI-канал P02/P03/P05 без жёстких имён аддонов.

## LP-0025 — 2026-11-23 — зафиксирован успешный CI после серого cooldown-слоя
**Компонент:** Lua Addon 0.8.38-dev, документация (CHANGELOG.md, HISTORY.md), experimental/addon-auto-connect.
**Результат:** https://github.com/Vi22Rus/LazyPix/actions/runs/45104530544 — SUCCESS для d7d5ac927895d2018809cc0ff3d565970c663b69: Lua 5.1 compile check, Auto Connect integration mock, protocol_recovery_test с P04 cooldown active→expired — PASS.
**Ограничение:** реальное отображение и снятие серого слоя в WoW Forever не подтверждено пользователем; P02/P03/P05 ещё не дают достоверный parent cooldown signal. Отдельно проверить RGB Windows и производительность.
**Изменения:** только журналирование факта CI; исходный код, TOC, Windows/main без изменений.
**Откат:** d7d5ac927895d2018809cc0ff3d565970c663b69. **Следующая задача:** пользовательский тест P01/P04 в игре, затем доступные UI-источники P02/P03/P05.

## LP-0026 — 2026-11-23 — Рекомендации из опубликованного результата при скрытом UI
**Компонент и ветка:** Lua-аддон 0.8.38-dev → 0.8.39-dev, `experimental/addon-auto-connect`; Windows/main не изменены. Время начала/окончания работы точно не установлено, дата 23.11.2026.
**Запрос пользователя:** источники теперь регистрируются, но при переключении родительского ротационного аддона с отдельного фрейма на подсветку кнопок исчезает собственная рекомендация LazyPix. Реальная рекомендация у родительского движка продолжает существовать. Нужна работа с режимом без фрейма, а не чтение факта физического нажатия клавиши.
**Цель:** отделить вычисленный выбор способности от видимого UI; не ломать подтверждённое обнаружение P01–P05, подсветку/серый cooldown-слой 0.8.38-dev, UI настройки, Windows RGB; не выполнять чужой evaluator и не возвращать длительные периодические сканы.
**Проверенные источники:** репозиторий Vi22Rus/LazyPix, экспериментальная ветка, ProtocolDiscovery.lua, AutoConnect.lua, Setup.lua, TOC, существующие Lua mock-тесты; архив JustAC.zip, файлы JustAC/JustAC.lua, SpellQueue.lua, UI/UIRenderer.lua; открытый GitHub corporategoth/rotationmaster, файлы main.lua и UI/preview.lua. P01/P02 не требуют видимого фрейма и не изменены.
**Подтверждённая проблема:** P04 для готовности требовал видимости mainFrame и принимал только уже показанную texture первой кнопки; P05 требовал активный nextWindow, хотя подсветка в Rotation Master питается из поля self.currentSpell, а preview создаётся отдельно. P03 actionID может существовать без готовой texture. Отдельная ловушка: RefreshLate ранее регистрировал P04, но не вызывал его connect, поэтому возможный пассивный перехват на позднем пути не устанавливался.
**Решение / альтернатива:** не читать клавиши или глобальную подсветку «наугад» и не запускать GetCurrentSpellQueue из JustAC (этот метод самостоятельно пересчитывает очередь). Вместо этого P04 подключает один hooksecurefunc к уже существующему RenderSpellQueue, куда источник передаёт готовый список даже при скрытом окне, если двигатель активен. Регистрируется по трём техническим признакам библиотечного API, без имени стороннего продукта в исполняемом модуле. При вызове с владельцем конкретного подключённого объекта сохраняет первый публичный положительный SpellID или очищает устаревший. P05 использует опубликованный currentSpell как основной источник, а nextWindow только как вспомогательный визуальный источник, если окно есть. Для P03 fallback на C_Spell.GetSpellTexture(actionID) при отсутствии опубликованной текстуры. Это не требует запуска чужих evaluator.
**Затронутые файлы:** LazyPix_Addon/ProtocolDiscovery.lua (P03.read, P04.ready/read/connect, P05.match/ready/read, RefreshLate/connect, диагностические признаки); LazyPix_Addon/tests/protocol_recovery_test.lua (модели hidden renderer, absent preview/currentSpell, очищение рекомендации); LazyPix_Addon/Setup.lua (версия стартового сообщения); LazyPix_Addon/LazyPix_Addon.toc (0.8.39-dev); AUTOCONNECT.md, CHANGELOG.md и HISTORY.md. `AutoConnect.lua` остаётся без изменений, совместимый контракт read+texture/spell/dim/cooldown сохраняется. HealthWidget.lua и Windows не менялись.
**Проверки и ожидаемый результат:** GitHub Actions Lua 5.1 с luac5.1 и обоими mock-тестами запускается после push. Ожидается PASS, фактический результат пока НЕ ИЗВЕСТЕН. Подтверждения игрового перехода «фрейм→glow» в WoW Forever пока НЕТ, user test ожидается. Стабильность FPS/CPU и Windows RGB НЕ ПРОВЕРЕНЫ.
**Риски:** ротационный источник может перестать вычислять/публиковать очередь при полностью выключенном режиме, тогда невозможно считывать несуществующие рекомендации. Подписка hooksecurefunc может быть недоступной/запрещённой на определённой версии WoW; в этом случае нет выдуманного fallback. Published currentSpell может быть nil вне активной ротации, LazyPix не показывает старый выбор. В скрытом режиме визуальный цвет, cooldown или usable source frame могут отсутствовать; не возвращать искусственную 1.5-секундную тень и не объявлять свежую иконку доказательством готовности.
**Обратная связь и предотвращение регрессий:** начальный игровой тест: фрейм hidden — FAIL для части источников. В новом mock тестируется восстановление без source frame, очистка пустой очереди и отсутствие повторного полного _G скана. Не выполнять обработку внешних очередей в длительном per-frame Lua цикле, только короткий hook после публикации.
**Откат:** исходный 0.8.38-dev commit `e49d7d83610ee9e3c58aa03c864f71deb9add4a4`; не возвращать ошибочную 0.8.34-dev. **Следующая задача:** получить CI; после /reload проверить /lazypix protocols, /lazypix sources; режимы «фрейм показан»/«скрыт, glow кнопки» для P03/P04/P05, актуальность первого SpellID, очистку, отсутствие FPS лагов, серое затемнение и Windows RGB.

## LP-0027 — 2026-11-23 — подтверждён SUCCESS CI 0.8.39-dev hidden-frame bridge
**Компонент:** только документация Lua аддона, версия 0.8.39-dev, ветка experimental/addon-auto-connect.
**Результат:** https://github.com/Vi22Rus/LazyPix/actions/runs/45105786121 — SUCCESS для SHA 5ff088a9a692f54bf84c007b015c5263e219e895. Lua 5.1 compile PASS, автотесты autoconnect_test.lua и protocol_recovery_test.lua PASS (включая скрытый P04 и P05 без nextWindow).
**Причина изменения:** честно отделить уже проверенный CI от непроверенной работы в WoW Forever; закрепить статус после LP-0026.
**Файлы:** CHANGELOG.md, HISTORY.md (только документы). Код/TOC/Windows/CI не менялись.
**Границы:** нет пользовательского теста скрытия UI при активном glow, нельзя объявлять это игровым PASS; FPS, RGB, parent cooldown не проверены с этой версией.
**Откат:** 5ff088a9a692f54bf84c007b015c5263e219e895. **Следующее:** проверка в WoW Forever с видимым и скрытым родительским фреймом для P03/P04/P05, при смене и отмене рекомендации и проверка отсутствия фризов.

## LP-0028 — 2026-11-23 10:38 +07:00 — Сочетание клавиш на фрейме LazyPix
**Компонент:** Lua addon 0.8.39-dev → 0.8.40-dev. Windows .NET 10/G Hub и main неизменны. **Статус:** DEV, CI ожидается; пользовательский WoW Forever тест ожидается.
**Запрос / инициатор:** пользователь, после подтверждения подключений всех протоколов и разработки рекомендации без родительского фрейма, попросил «чтобы наш фрейм также транслировал сочетание клавиш». В контексте это означает визуальную подпись клавиши (например Shift+1, Ctrl+Q) над рекомендованной способностью, но не ввод нажатия.
**Исходный код:** экспериментальная ветка SHA `e2c24fe1c0c7578e8b4a2e44ecfe0fa0f34ceb41`; проверены PROJECT_CONTEXT.md, CHANGELOG.md, AGENTS.md, текущие Setup.lua, AutoConnect.lua, ProtocolDiscovery.lua, TOC, оба Lua mock теста и workflow. Фрейм рендерил texture/SpellID/dimmed/cooldown; в нём не существовало текста горячей клавиши. Исходники интерфейса WoW ActionButton и публичные API GetActionInfo/GetBindingKey проверены по документации; поведение в конкретном Forever-клиенте надо проверить в игре.
**Причина:** ротационный источник возвращает SpellID, но тот не содержит назначенной клавиши: заклинание может встречаться в нескольких action slots, иметь несколько биндов или не стоять на панели. Прямая попытка показать букву по SpellID была бы недостоверна; макросы с условиями нельзя считать простым заклинанием.
**Решение:** независимый модуль `KeybindDisplay.lua` выбирает клавишу по известным стандартным Blizzard action button именам и фактическим action slot этих кнопок. Получает `actionType/spellID=GetActionInfo(slot)`, сравнивает только открытый SpellID, читает фактически установленную кнопку `GetBindingKey(bindingID)` (резервно `CLICK button:LeftButton`). Поддерживает SHIFT/CTRL/ALT/META; при нескольких подходящих кнопках использует фиксированный порядок и первый известный keybind. По отсутствующему, защищённому, макросному или неоднозначному динамическому сопоставлению ничего не угадывает.
**Производительность:** только 96 стандартных именованных кнопок, нет перебора _G, нет вызовов ротационных вычислителей или повторных полных сканирований каждые 0.2 секунды. Lookup использует кеш; события UPDATE_BINDINGS/ACTIONBAR_SLOT_CHANGED/ACTIONBAR_PAGE_CHANGED/UPDATE_BONUS_ACTIONBAR/UPDATE_OVERRIDE_ACTIONBAR/UPDATE_VEHICLE_ACTIONBAR/PLAYER_ENTERING_WORLD/SPELLS_CHANGED помечают кеш на пересборку при следующем Lookup.
**UI и RGB:** `Setup.lua` добавляет `keybindText` над фреймом в верхнем правом углу, ВНЕ иконки, чтобы не портить используемые Windows пиксели; Text устанавливается через SetKeybind в Draw, очищается при пустом SpellID и предпросмотре. Размер подписи учитывает изменение размеров фрейма. Кулдаун, серый слой, источник выбора, здоровье/светофор и RGB не менялись.
**Изменённые файлы:** `LazyPix_Addon/KeybindDisplay.lua` (новый), `LazyPix_Addon/Setup.lua` (текст/события), `LazyPix_Addon/LazyPix_Addon.toc` (0.8.40-dev, загрузка модуля), `LazyPix_Addon/tests/keybind_display_test.lua` (новый), `.github/workflows/lazypix-addon-autoconnect-dev.yml` (новые Lua syntax/run), `LazyPix_Addon/AUTOCONNECT.md` (контракт), `CHANGELOG.md` и `HISTORY.md` (история). Протоколы P01–P05, Windows и AutoConnect не менялись.
**Тестирование:** GitHub Actions Lua 5.1 ожидается после push: новые тесты на обычные и дополнительные панели, SHIFT/CTRL/ALT, смену привязки и страницы, кеширование, protected/secret, macro и отсутствие бинда. Реальный визуальный тест, HUD/читаемость, WoW Forever API, взаимодействие с Windows RGB **НЕ ПРОВЕРЕНЫ**. Нестандартные actionbar-addon кнопки не гарантированы; макрос с условием не распознаётся как прямой spell binding.
**Риски и предотвращение ошибок:** запрет ложных подписи на непроверенном SpellID, не использовать текст внутри RGB области, при защищённых значениях оставлять подпись пустой; обновлять кеш только по событиям. При нескольких назначениях первая совпавшая кнопка, не вывод всех альтернатив. Не следует объявлять игровое поведение рабочим только по Lua CI.
**GitHub:** experimental/addon-auto-connect, SHA этого коммита в GitHub истории, откат `e2c24fe1c0c7578e8b4a2e44ecfe0fa0f34ceb41`. **Следующий шаг:** проверить CI, в WoW Forever клавиши основного/дополнительных баров, комбинации модификаторов, переназначение, перемещение способности, смену стойки, скрытый фрейм источника и отсутствие влияния на RGB.

## LP-0029 — 2026-11-23 — исправлена потеря второго результата GetActionInfo в Lua
**Версия:** Addon 0.8.40-dev → 0.8.40-dev (исправление тестовой ревизии), ветка experimental/addon-auto-connect. Windows/main не изменены.
**Источник:** GitHub Actions #45107463295 для ae871ca2ae3c845030cd62069ec91e0b3be4c26a — compile check Lua 5.1 PASS; autoconnect_test/protocol_recovery_test PASS; новый keybind_display_test.lua:27 FAIL. Предыдущая запись LP-0028 не обозначается PASS задним числом.
**Подтверждённая первопричина:** форма `local actionType,actionID = action and safeCall(...)` по правилам Lua сохраняет одно возвращаемое значение результата логического выражения; SpellID теряется. В тестовом наборе уже были GetActionInfo=("spell",101) и биндинг SHIFT-1, но map пустой.
**Исправление:** в KeybindDisplay.Refresh использовать `if action then actionType,actionID=safeCall(...) end`; никаких изменений ротаций/цвета/GCD/RGB или кеш-обновлений.
**Файлы:** LazyPix_Addon/KeybindDisplay.lua, CHANGELOG.md, HISTORY.md. Дата 23.11.2026; точное время операции отдельно не подтверждено.
**Проверки:** новый GitHub Actions Lua 5.1 по push; WoW Forever ещё НЕ ПРОВЕРЕНО. Статус DEV, не релиз. Следующий шаг — проверить CI и пользовательские клавиши в игре.
**Откат:** ae871ca2ae3c845030cd62069ec91e0b3be4c26a (с известным дефектом теста), для полной отмены функции — e2c24fe1c0c7578e8b4a2e44ecfe0fa0f34ceb41.

## LP-0030 — 2026-11-23 — подтверждён CI PASS для клавиатурной подписи 0.8.40-dev
**Компонент и версия:** документация Lua Addon 0.8.40-dev, experimental/addon-auto-connect, Windows не изменён.
**Цель:** после исправления LP-0029 записать фактический результат тестов, не заявляя игрового PASS.
**Проверено:** GitHub Actions https://github.com/Vi22Rus/LazyPix/actions/runs/45107579622 для SHA 1f0548113445fc75268fcfe18642059be68e250f — SUCCESS. Compile check Lua 5.1 и все 3 mock теста PASS. Первоначальная ревизия LP-0028 провалила keybind test, документирована в LP-0029 и CHANGELOG.
**Изменения:** только CHANGELOG.md и HISTORY.md; ни один исполняемый модуль или версия не изменены.
**Не проверено:** пользовательский WoW Forever тест, hotkeys на разных панелях/макросах и кастомных actionbar UI, реальный режим боя и secret значения, Windows RGB. **Статус:** DEV, передача на тест.
**Откат:** 1f0548113445fc75268fcfe18642059be68e250f (для docs-only); предшествующая версия без функции e2c24fe1c0c7578e8b4a2e44ecfe0fa0f34ceb41 (0.8.39-dev).
**Следующее:** пользователь проверяет текст Shift/Ctrl/Alt над фреймом при смене рекомендаций, перемещении спелла и переназначении клавиш, а также неизменность RGB пикселей и отсутствие фризов.

## LP-0031 — 2026-11-23 (время неизвестно, +07:00) — Совместимость keybind с C_ActionBar
**Компонент:** Addon; Windows без изменений.
**Версии:** 0.8.40-dev → 0.8.41-dev, DEV.
**Инициатор:** пользователь подтвердил в WoW Forever отсутствие биндов у иконки в 0.8.40-dev, несмотря на Lua CI PASS; просит исправить без диагностических модулей и без подписей названия способности.
**Причина:** код 0.8.40-dev использовал только глобальный GetActionInfo для проверки action slot. Совместимость с namespaced C_ActionBar.GetActionInfo не была реализована; точная причина игрового FAIL пока не подтверждена.
**Решение:** поддержать C_ActionBar.GetActionInfo с legacy fallback и опубликованный HotKey/action-кнопки там, где GetBindingKey не возвращает клавишу. Никакой расчёт ротации не добавляется.
**Файлы:** LazyPix_Addon/KeybindDisplay.lua, LazyPix_Addon/tests/keybind_display_test.lua, LazyPix_Addon/Setup.lua, LazyPix_Addon/LazyPix_Addon.toc, HISTORY.md, CHANGELOG.md.
**Не изменено:** Windows, RGB, P01–P05, cooldown, здоровье, G Hub.
**Проверки:** запуск Lua CI после push; реальный игровой тест 0.8.41-dev ожидается, статус НЕ ПРОВЕРЕНО.
**Откат:** 0.8.40-dev из истории experimental/addon-auto-connect.
**Следующая задача:** проверить отображение биндов в WoW Forever на стандартной панели и рядом с рекомендованной иконкой.


## LP-0032 — 2026-11-23 (время неизвестно, +07:00) — MaxDPS: сопоставление клавиш для P02
**Компонент:** Addon, 0.8.41-dev → 0.8.42-dev.
**Запрос:** пользователь подтвердил Sonah и JustAC бинды в 0.8.41-dev, MaxDPS без биндов, просит исправить.
**Анализ:** MaxDPS P02 публикует SpellID через поле Spell, но кэш биндов сопоставляет только идентичный ID в action slot; макросы не учитывались. Это подтверждённое ограничение кода, не доказанная первопричина на конкретном клиенте.
**Реализация:** дополнительное сопоставление по публичному игровому названию ID для P02, поддержка только однозначных макросных SpellID. P01 и P04 продолжают точное сопоставление. Секретные значения игнорируются. Названия способностей не выводятся.
**Файлы:** LazyPix_Addon/KeybindDisplay.lua; LazyPix_Addon/Setup.lua; LazyPix_Addon/tests/keybind_display_test.lua; LazyPix_Addon/LazyPix_Addon.toc; CHANGELOG.md; HISTORY.md.
**Не изменено:** Windows, P01–P05 расчет/подключение, RGB, cooldown, G Hub.
**Проверки:** новый CI после push; подтверждение отображения в WoW Forever для 0.8.42-dev ожидается.
**Откат:** на 0.8.41-dev по истории experimental/addon-auto-connect.
**Следующая задача:** проверить бинды MaxDPS в игре, сохранить подтверждённые Sonah/JustAC.


## LP-0033 — 2026-11-23 (время неизвестно, +07:00) — Локализованный старт и анонимный автовыбор
**Компонент:** Addon, 0.8.42-dev → 0.8.43-dev; Windows не меняется.
**Запрос:** скрыть имена и технические идентификаторы сторонних ротационных аддонов из интерфейса/команд; убрать диагностику и выбор источника, при запуске показать число найденных совместимых источников и факт подключения на RU/EN языке клиента.
**Исходное состояние и проверка пользователя:** 0.8.42-dev: бинды Sonah, JustAC и MaxDPS отображаются. Прочие тесты не подтверждены.
**Решение:** сохранить внутренний анонимный механизм определения, выбирать автоматически один готовый источник, не смешивать рекомендации; считать именно совместимые активные зарегистрированные источники, а не все загруженные WoW-аддоны. Восстановленный сохранённый ручной выбор игнорировать.
**Файлы:** LazyPix_Addon/Setup.lua, LazyPix_Addon/AutoConnect.lua, LazyPix_Addon/LazyPix_Addon.toc, LazyPix_Addon/tests/autoconnect_test.lua, CHANGELOG.md, HISTORY.md.
**В интерфейсе:** запуск сообщает «Обнаружено ротационных аддонов: N. Подключено к ротационному аддону: да/нет.» либо английский вариант; tooltip и slash-команды не показывают P01–P05/названия источников.
**Границы:** P01–P05, keybinds, RGB, Windows, G Hub, визуальные эффекты без изменений.
**Проверки:** GitHub Actions и тест WoW Forever ещё НЕ ПОДТВЕРЖДЕНЫ; результат пользователя ожидается.
**Откат:** состояние 0.8.42-dev в истории experimental/addon-auto-connect.
**Следующая задача:** проверить 0, 1 и несколько одновременно работающих источников, правильность RU/EN вывода и бинды.


## LP-0045 — 2026-11-30 — визуальная интеграция опубликованных рекомендаций
**База:** экспериментальная ветка после отката коммитов 30 ноября, SHA 4f9e67d53aa5, аддон 0.8.43-dev. Прошлые механизмы P06/P07 не возвращались.

**Первоисточник:** оригинальный файл ForeCast.zip (v1.3.1; ForeCast/ForeCast.lua). Создаёт 44 full HUD icon slots с `f.spellID` и ARTWORK-текстурой в регионах; Compact публикует `m.spellID`, `m.tex`, `m.keyFS`; Halo публикует иконки `b.id`, `b.tex`, кольцевая подсказка получает frame level +6. Дополнительная подсветка своей панели создаётся поверх action buttons без идентификатора; повторно вычислять ротацию нельзя, fallback — уже обновляемый, возможно невидимый full HUD.

**Реализация:** отдельный анонимный `VisualCueBridge.lua` регистрирует один источник P07 по визуальным сигнатурам. Не зависит от имён чужих аддонов/фреймов и не трогает приватный движок. Предпочтение опубликованным текущим рекомендациям Compact / Halo / Full HUD; механика выбора готового P07 и fallback к P01–P05 сохранена без возврата P06 из 30 ноября. AutoConnect возвращает опубликованную клавишу пятым полем, Setup приоритетно показывает её, иначе использует KeybindDisplay по SpellID. Адаптированы боевые secret textures без сравнения в Lua. Версия 0.8.44-dev.

**Файлы:** LazyPix_Addon/VisualCueBridge.lua (новый), LazyPix_Addon/AutoConnect.lua, LazyPix_Addon/Setup.lua, LazyPix_Addon/LazyPix_Addon.toc, LazyPix_Addon/tests/visual_cue_bridge_test.lua (новый), .github/workflows/lazypix-addon-autoconnect-dev.yml, PROJECT_CONTEXT.md, CHANGELOG.md, HISTORY.md.

**Моки/CI:** run #46355336873, completed/SUCCESS, Lua 5.1 синтаксис и интеграционные тесты PASS; mock моделирует 44 slot frames, Mini, Halo ring/main, скрытый HUD, кнопку WAIT и клавиши. **Игра:** пока не тестировалась. GREEN-only в Full HUD без дополнительной визуальной подсказки потенциально неоднозначен (выбранный и upcoming подсвечиваются одинаково). Бинды нестандартных панелей без showKeys могут отсутствовать.

**Откат:** к `4f9e67d53aa5533c629af96b7d06f12c25b66cb7` (последняя версия до 30 ноября); сохранение резервной ветки `backup/pre-rollback-2026-11-30`.

**GREEN дополнение:** 30 ноября код мостика сопоставляет опубликованный текст cue с именем способности через C_Spell.GetSpellName/GetSpellInfo, если HUD содержит выводимое название. Исправление для одновременного GREEN и upcoming в full bar, тест без предыдущего RED. Не используется текст/название ротационного аддона для определения источника.

**LP-0045 завершение DEV реализации:** к ключевому `keyFS` добавлен резервный поиск клавиши по 180 уже опубликованным action slots, в том числе bindings дополнительных панелей. Первая версия теста обнаружила конфликт с paging (клавиша старого слота относилась к новому действию); устранено проверкой `buttonActionSlot(btn)==slot` до fallback. Переиспользованы старые тесты KeybindDisplay, расширены сценариями 145-го слота и custom bar. GitHub Actions https://github.com/Vi22Rus/LazyPix/actions/runs/46355704132 — completed/SUCCESS, job lua-validation PASS. Новое игровое тестирование **отсутствует**. Версия 0.8.44-dev, НЕ релиз.

**Контрольная проверка:** GitHub Actions #46355789575 SHA 5dc19430 — completed/SUCCESS. TOC, VisualCueBridge, AutoConnect, Setup, KeybindDisplay и все Lua mock tests проверены. WoW Forever in-game confirmation ещё нет.

## LP-0046 — 2026-11-30 — зеркальное затемнение иконки по countdown
Источником является `ForeCast.zip` / `ForeCast/ForeCast.lua`: `slotCooldown()` применяет GetSpellCooldownDuration + SetCooldownFromDurationObject к 44 Full HUD слотов, Compact `m.cd`, Halo `b.cd`. Читаем только опубликованный CooldownFrame:GetCooldownTimes(), видимый WAIT и отображаемую привязанную GET READY подсказку. В LazyPix существующий четвертый return Auto.Read() => inheritedCooldown => greyOverlay:SetShown(), без повторных стрелок, цифр или таймеров. Поддержка полной панели, Compact, Halo, скрытого HUD; игровое поведение при secret combat timings ещё не проверено. Тест VisualCueBridge дополнен активным/законченным таймером, protected-value, WAIT, READY. Версия 0.8.45-dev. Откат к f99548ab87ad79eb62dd7bcb2627f012f6a61dc2.

**Результат GitHub Actions LP-0046:** https://github.com/Vi22Rus/LazyPix/actions/runs/46364356155 (0bba6367), завершён SUCCESS. Покрытие включает доп. 0.0s GREEN test. После проверки изменена только документация; в игре новая функция не подтверждена.

## LP-0047 — 2026-11-30 — countdown dimming не работал, Forever nonsecret isActive
**Пользователь подтвердил:** LP-0045 иконки/кейбинды передаются; LP-0046 0.8.45-dev затемнение не работает. **Нельзя считать 0.8.45-dev игровым PASS**.
**Источники:** оригинальный ForeCast/ForeCast.lua, readyNow: в бою значения времени закрыты, поля C_Spell.GetSpellCooldown.isActive/isOnGCD доступны. Lua Bridge ранее читал только Cooldown:GetCooldownTimes, поэтому визуально анимированный таймер мог давать no-data и тёмная плёнка оставалась скрытой.
**Исправление:** VisualCueBridge.activeSpellCooldown() читает только публичный isActive выбранного SpellID, исключает GCD-only флаг, не трогает startTime/duration. Прежние UI WAIT и GREEN fallback сохраняются. Setup greyOverlay использует тот же четвертый return без изменения окон.
**Тест:** новый mock с SECRET таймерами, true/false isActive и isOnGCD; Actions #46366648725 успешен (SHA baf5a5d6). Реальный WoW Forever на версии 0.8.46-dev пока не проверен. **Откат:** f4a1c27555dbc18a95dad98772f629e62fe51cec.

## LP-0048 — 2026-12-02 — локализованный чат светофора и устранение двойного OnClick
**Компонент:** LazyPix Lua addon, HealthWidget.lua. Пользователь обнаружил два одинаковых сообщения на один клик и технический текст «circle click -> green/orange». **Причина:** кнопка светофора принимала и Down, и Up. **Решение:** регистрировать только Up; сообщения для зелёного `|cff22e34dКаст на ходу выкл.|r` (en: `Cast while moving OFF.`), для оранжевого `|cffffa020Каст на ходу вкл.|r` (en: `Cast while moving ON.`). Текст рус/англ выбирается только по `GetLocale()`. Ввод slash green/orange унифицирован; Shift+ПКМ по-прежнему открывает настройки. Изменены `HealthWidget.lua`, `LazyPix_Addon.toc`, тест `tests/traffic_messages_test.lua` и workflow. Версия 0.8.47-dev, не релиз.
**CI:** GitHub Actions run 46809513467 completed/SUCCESS, Lua 5.1 syntax и integration mock PASS. Игровое подтверждение пока отсутствует. Другие функции не менялись.

## LP-0049 — 2026-12-02 — Shift+drag traffic circle and stable settings
**Запрос:** Свободное перемещение светофора без хилпота/камня в сумке. Shift+ЛКМ по кругу должен тянуть весь фрейм; Shift+ПКМ по кругу и по фрейму хилпота должен открывать настройки и не закрывать их повторным событием/отпусканием Shift.
**Первопричина:** circle не имел RegisterForDrag/OnDragStart/OnDragStop, а старый OnClick переключал settings:Hide/Show. `itemButton` поддерживал drag, но при отсутствии расходников не имел удобной видимой области для захвата.
**Код:** `HealthWidget.lua` shared startRootDrag/stopRootDrag + сохраняет db.position после остановки; `circle:RegisterForDrag("LeftButton")`; Shift+ЛКМ больше не переключает цвет. Shift+ПКМ открывает окно через idempotent openHealthSettings(), а не переключает; `itemButton:HookScript("OnMouseUp")` обрабатывает Shift+ПКМ, не меняя защищённую логику использования предметов. Штатный X закрывает окно, `/lazypix settings` остаётся toggle. В бою движение/настройки запрещены.
**Тест:** новый tests/traffic_drag_settings_test.lua; протестированы координаты, пустой item, shift release, повторный open, combat guard. CI workflow дополнен тестом, успешный запуск https://github.com/Vi22Rus/LazyPix/actions/runs/46810291114 SHA 19bfbf3f.
**Версия:** 0.8.48-dev, НЕ релиз. **In-game:** новое поведение пока не подтверждено; нужен тест пользователя. **Откат:** 7bbb1d938e51c8c04085c707d15ea89496f2eedb (0.8.47-dev).

## LP-0050 — 2026-12-04 — анонимный мост seal-twist очереди (0.8.49-dev)
Исходник: пользовательский `TBC_RetPal_SealTwist_Rotations.zip`, версия 2.8.7. В WoW Forever файл `ST_Forever.lua` публикует `STF.lastQueue` с первым `spellId` и рисует шесть фреймов под очередью с `.tex/.time/.tag/.count/.glow`. `RenderIcons` использует desaturate/vertex tint, не публикует keyFS; красный out-of-range рисуется на melee swing bar, **не** на иконке конкретной способности. Файл ST_RetQueue.lua относится к другому TBC-клиенту — не интегрирован. LazyPix добавляет `SealQueueBridge.lua` отдельным P08, находящим owner и UI структурно по UIParent (без названий) и читающим только опубликованную очередь + первую реально нарисованную иконку. Возвращает art,spellID,dim, без вызова чужих расчётов. Setup разрешает fallback по SpellID через KeybindDisplay.Lookup(...,true). Приоритет P08=11 уступает работающему P07 (12); P01–P05 без изменений. Новый тест `seal_queue_bridge_test.lua` покрывает waiting/blue/red tint/normal, пустую и скрытую очередь, смену кадра и неоднозначный источник. Workflow дополнен. **Игровой тест и CI LP-0050 не подтверждены — на 4 декабря новый run не появлялся.** Откат: 2d2aae20a09631be5cc0a4957a4e56da62b16faf, 0.8.48-dev.

---

# Архив записей, созданных только в main после разделения веток

---

## LP-0007 — 2026-12-01 21:23 (+07:00) — Разрешение использования отдельных способностей вне боя

**Компонент:** Windows LazyPix. Lua-аддон не менялся; текущая версия аддона 0.8.30 TEST.

**Версия и статус:** Windows `1.0.0` по `.csproj` без переименования в релиз; реализация **DEV, ожидает GitHub Actions и тестирования пользователя**.

**Запрос пользователя:** в редакторе способности добавить галочку «Использовать вне боя»; на каждой полосе способности добавить красную кнопку «БОЙ» / зелёную «ВСЕГДА», переключающую это же свойство. Выполнять выбранные способности при появлении соответствующей экранной рекомендации даже без красного боевого сигнала светофора. Примеры: Power Word: Fortitude, способности лечения. Работу выполнять напрямую в `main`.

**Причина и диагностика:** исходный `MainWindow.Scan()` выполнял `ResetRecognition(); return;` сразу при отсутствии сигнала `HostileTarget`. Это исключало все обычные способности из проверки на совпадение пикселей вне боя независимо от их назначения. `StartAsync()` и `UpdateState()` также запрещали старт без настроенного индикатора.

**Решение и реализация:**
1. `Core/Models.cs`: новое поле `Ability.UseOutOfCombat` с умолчанием `false`. JSON-профили, сохранённые до обновления, получают `false`; имена, клавиши, образцы пикселей, OneShot и задержки не изменяются.
2. `EditorDialogs.cs`: чекбокс в окне добавления/редактирования способности, значение сохраняется только после нажатия «Сохранить». Высота окна увеличена для нового элемента.
3. `MainWindow.xaml.cs`, `RenderAbilities()`: в каждой строке новая кнопка с красным фоном/«БОЙ» или зелёным/«ВСЕГДА», рядом с прежним режимом `①/⟳`; нажатие переключает поле и сохраняет профиль. Пока ротация запущена, редактирование заблокировано так же, как старый переключатель.
4. `MainWindow.xaml.cs`, `Scan()`: проверка боевого сигнала остаётся частью чтения экранного пикселя `HostileTarget`, но больше не останавливает все способности. Без сигнала рассматриваются только способности с `UseOutOfCombat == true`; при сигнале — все. Независимо от режима остаются проверки совпадения пикселей, неоднозначности, клавиш, однократности и задержек.
5. Healbot сохраняет прежний приоритет и **обязательно** требует положительного сигнала светофора; его поведение не расширялось.
6. `StartAsync()`/`UpdateState()`: старт разрешён без назначенного индикатора **только** при наличии хотя бы одной способности с включённым внебоевым режимом; пользователь по-прежнему должен выбрать область для распознавания способностей.
7. `Localization/en-US.json`, `Localization/ru-RU.json`: локализация чекбокса, кнопок и подсказок.

**Важно о термине «бой»:** исходная Windows-программа не читает реальный внутриигровой флаг `UnitAffectingCombat`. «Бой» здесь означает **сработавший визуальный индикатор (его экранный пиксель)**, который передаёт аддон; режим «ВСЕГДА» обходит только этот сигнал. Настоящая доступность заклинания решается игрой и текущей рекомендацией аддона, не новым флагом Windows.

**Сохраняемые инварианты:** адаптеры и Lua не тронуты; Healbot, G Hub, горячие клавиши, сопоставление образцов экранных пикселей, пользовательские профили, интервалы ожидания, режим `OneShot`, обработка неоднозначных рекомендаций сохранены.

**Нерешённые риски:** пользователь должен проверить, что аддон показывает рекомендуемый баф или лечение вне боя; иначе Windows не получит подходящий образец для нажатия. При переключении сигналов необходимо проверить, что однократная способность не повторяется до смены иконки. Если две способности сопоставлены с одинаковой пиксельной подписью, прежняя защита от неоднозначности остаётся.

**Проверки:** исходники изучены в GitHub `main`. Результат Windows Actions, ссылка на коммит и артефакт фиксируются дополнением после публикации. Проверка игры: **НЕ ПРОВЕРЕНО**, ожидается пользовательский тест.

**План теста:** создать баф Power Word: Fortitude, включить зелёный «ВСЕГДА», запустить LazyPix при отсутствии красного сигнала, проверить одно нажатие при появлении рекомендованной иконки. Для обычной атакующей способности оставить красный «БОЙ» и проверить отсутствие нажатий без красного сигнала. Затем проверить бой, приоритет Healbot, сохранение/загрузку профиля, повтор/однократность, паузу и G Hub.

**Откат:** вернуться к родительскому `main` коммиту перед LP-0007. Новое поле в профилях старой версии игнорируется системной JSON-десериализацией; перед тестами рекомендуется резервная копия `%LOCALAPPDATA%\\WoWForeverAssistant\\profiles.json`.

**Обратная связь:** ожидается. **Следующая задача:** отработать результат пользовательского теста, не объявляя DEV релизом.


**Дополнение LP-0007 — 2026-12-01 21:25 (+07:00), результат CI и передача на тест:** основной коммит функциональности: [94467a18164933254f7fab7ee66c14a35197cca9](https://github.com/Vi22Rus/LazyPix/commit/94467a18164933254f7fab7ee66c14a35197cca9), ветка `main`. GitHub Actions [run #46666979428](https://github.com/Vi22Rus/LazyPix/actions/runs/46666979428) завершился **success**: Windows .NET 10 self-contained single EXE опубликован, шаг `upload-artifact` успешно выполнен. Артефакт: `LazyPix-Windows-DEV` (ID `15499016085`, ZIP ≈75,4 МБ). **Не проверено:** запуск EXE на Windows пользователя, совместимость с его профилем, реальные нажатия вне боя, работа с аддоном WoW Forever. Последующая запись только документационная и не меняет скомпилированный код.

**Проверка результата в GitHub:** `Core/Models.cs` содержит поле `UseOutOfCombat`; файлы GUI/локализации записаны в том же коммите. Для теста: backup `profiles.json`, затем красный «БОЙ» без сигнала не нажимает; зелёный «ВСЕГДА» с подходящей иконкой нажимает; при положительном сигнале оба режима возможны; Healbot остаётся приоритетным и только с боевым сигналом. Результат теста пользователя ожидается.


---

## LP-0008 — 2026-12-04 08:15 (+07:00) — Динамический заголовок окна по имени запущенного EXE

**Компонент:** Windows LazyPix. Lua Addon без изменений (последняя документированная версия 0.8.30 TEST).
**Статус:** DEV; Windows CI и пользовательский тест ожидаются.
**Начало:** 2026-12-04 08:15 (+07:00). Окончание — время коммита GitHub.
**Запрос:** убрать жёстко прописанный заголовок «LazyPix — Rotation Studio» и отображать в заголовке окна имя запущенного EXE (без расширения) после ручного переименования файла.
**Цель:** согласовать подпись окна с именем файла, используемым для запуска приложения. Это **только изменение представления окна**: не меняет имя процесса Windows, исполняемую сборку, метаданные продукта, механизмы проверки программ или обнаружения программ третьими сторонами.
**Исходные файлы и диагностика:** в `MainWindow.xaml` было `Title="LazyPix — Rotation Studio"` независимо от имени файла. `MainWindow.xaml.cs` не переопределял `Title` после `InitializeComponent()`. `LazyPix.csproj` использует `AssemblyName=LazyPix`; это поле намеренно не тронуто.
**Решение / файлы:** `MainWindow.xaml` — заменить фиксированный заголовок на резервный `LazyPix`; `MainWindow.xaml.cs`, конструктор `MainWindow()` — после инициализации присвоить `Title = Path.GetFileNameWithoutExtension(Environment.ProcessPath ?? "LazyPix.exe")`. Для стандартного имени будет `LazyPix`, для пользовательского имени — имя файла без расширения.
**Что не менялось:** название сборки и EXE при публикации, ресурсы, иконки, данные профилей, API аддона, Lua, G Hub, ротация, клавиатурный ввод, механизм сопоставления пикселей. Структура профилей не менялась.
**Проверки:** исходники и проект прочитаны из актуального GitHub `main`, целевые замены сверяются в новом коммите; проверка WPF через GitHub Actions после коммита. На момент записи локальный запуск Windows и проверка отображения в диспетчере задач **НЕ ПРОВЕРЕНЫ**.
**Риски и ограничения:** вкладка «Подробности» в диспетчере задач обычно показывает фактическое имя EXE; вкладка «Процессы» может использовать заголовок окна или внутреннее описание исполняемого файла. Динамический `Title` не гарантирует единое имя во всех представлениях. Если файл переименован во время работы приложения, заголовок обновится только при новом запуске.
**Откат:** откат коммита LP-0008 к родителю в `main` возвращает исходный заголовок.
**Передача на тест:** проверить заголовок окна при запуске обычного `LazyPix.exe` и копии с другим пользовательским именем. Игровое тестирование не требуется для изменения подписи, но полноценная работа программы не проверялась.
**Обратная связь:** ожидается.
**Следующая задача:** записать результаты CI и отзыв пользователя, при необходимости уточнить поведение только UI.


---

## LP-0009 — 2026-12-04 (точное время не зафиксировано) — Явное описание Windows EXE

**Компонент:** Windows LazyPix. Lua-аддон без изменений, 0.8.30 TEST.
**Версии:** `LazyPix.csproj` сохраняет `1.0.0` (DEV; не релиз).
**Запрос:** внести изменение в описание файла EXE после обнаружения старой подписи «LazyPix Rotation Studio» в диспетчере задач Windows.
**Диагностика:** ранее изменённый `MainWindow.Title` относится только к заголовку окна. В актуальном `LazyPix.csproj` не были явно заданы `AssemblyTitle`, `Description` и `Product`; описание файла формируется во время компиляции и не обновляется простым переименованием EXE.
**Решение / что сделано:** в `LazyPix.csproj` добавить явные метаданные `AssemblyTitle=LazyPix`, `Description=LazyPix`, `Product=LazyPix`. Это сохраняет настоящее название продукта; никакой динамической имитации метаданных других программ не вводится.
**Что не менялось:** `AssemblyName=LazyPix`, выходной EXE, версия, логика программного окна из LP-0008, пиксельные ротации, драйвер G Hub, Lua, профили, локализация.
**Проверки:** сверка исходного `.csproj` в GitHub; сборка Windows GitHub Actions — зафиксировать после коммита. Проверка свойств EXE и отображения в диспетчере задач на ПК пользователя — **НЕ ПРОВЕРЕНО**.
**Ожидаемое поведение / ограничение:** свойства Windows `FileDescription` и `ProductName` после нового publish должны содержать `LazyPix`, однако вкладка «Процессы» может выбирать другие поля, поэтому не обещать отображение произвольного имени после переименования файла.
**GitHub:** ветка `main`, коммит и Actions — зафиксировать после публикации.
**Откат:** возврат коммита LP-0009 к родительскому `main`.
**Обратная связь:** ожидается.
**Следующая задача:** проверить скомпилированный DEV EXE и сообщить точное поле, показываемое диспетчером задач.


---

## LP-0010 — 2026-12-04 18:20 (+07:00) — Общее окно настроек аддона и скрытие фрейма на маунте

**Компонент:** Lua Addon LazyPix (WoW Forever). Windows без изменений.
**Версии:** Addon 0.8.30 TEST → **0.8.31 TEST**; Windows .NET 10 DEV без изменений.
**Статус:** реализация подготовлена в main, ожидает проверки в WoW Forever. Не релиз.
**Период:** начало 2026-12-04 18:20 (+07:00); момент коммита — GitHub.
**Запрос пользователя:** Shift + правая кнопка по основному фрейму должны открывать единое окно всех настроек: размеры основного фрейма, светофора и фрейма хилпота, существующий порог здоровья; добавить сохраняемую галочку скрытия основного фрейма рекомендаций при нахождении на маунте или в полёте. При отключении галочки фрейм должен показываться и на маунте.
**Исходные файлы и диагностика:** `LazyPix_Addon/Setup.lua`: `CreateSizePanel()` обслуживал отдельное окно 270×170 с шириной/высотой основного фрейма, Shift+ПКМ по фрейму. `LazyPix_Addon/HealthWidget.lua`: собственное окно 340×355 с порогом HP, размерами хилпота и диаметром светофора, открывавшееся Shift+ПКМ по светофору или через `/lazypix settings`. `Draw()` всегда вызывал `indicator:Show()` при появлении текстуры. Сохранения обоих компонентов были в единой `SonahRotationSetupDB`.
**Причина:** настройки разнесены по разным окнам, отсутствовало индивидуальное скрытие рекомендации при верховой езде и полёте.
**Решение / изменённые файлы:**
1. `LazyPix_Addon/Setup.lua`: единая панель `LazyPixUnifiedSettings` с двумя ползунками основного фрейма, группой параметров `HealthWidget` и чекбоксом `hideOnMount`. Открывается Shift+ПКМ по основному фрейму; `/lazypix settings` открывает то же окно, даже если основной фрейм сейчас не виден. Shift+ЛКМ для перемещения и ПКМ/ЛКМ в режиме редактора оставлены.
2. `LazyPix_Addon/HealthWidget.lua`: собственное окно удалено; все четыре существующих регулятора (`hpThreshold`, `width`, `height`, `diameter`) встроены в общую панель через `LazyPixHealthWidget.AddSettingsControls(panel)`. Значения, допустимые диапазоны и место сохранения не меняются. Shift+ПКМ по светофору более не открывает отдельное окно и не меняет цвет светофора.
3. `LazyPix_Addon/Setup.lua`: `HideOnMount()` проверяет доступные `IsMounted`, `IsFlying`, `UnitOnTaxi("player")`; проверка `issecretvalue` препятствует ветвлению по защищённому значению. `RefreshMountVisibility()` учитывает режим редактора, наличие рекомендации и галочку `hideOnMount`. Текстура рекомендации по-прежнему обновляется, даже когда фрейм скрыт; после спешивания отображение должно восстановиться автоматически. Учитываются события, а также проверка каждые ~0.15 с. Скрывается **только основной фрейм рекомендации**; светофор/хилпот остаются отдельными элементами, их поведение не менялось.
4. `LazyPix_Addon/LazyPix_Addon.toc`: номер версии **0.8.31**, статус TEST задан в документации/комментарии. Существующее имя аддона и SavedVariables не менялись.
5. `PROJECT_CONTEXT.md`, `HISTORY.md`, `CHANGELOG.md` уточнены. Вся реализация относится только к Lua-аддону; Windows C# не менялся.
**Совместимость:** настройка `hideOnMount` по умолчанию `false`; старые профили сохраняются. Ранее сохранённые `frameWidth/frameHeight`, `hpThreshold/width/height/diameter`, `trafficMode`, позиции фреймов и источники рекомендаций остаются в том же DB. Никаких изменений механизма чтения рекомендации, приоритета исцеления, иконки миникарты и самого GCD не требуется.
**Ограничения / риски:** если игра не сообщает публичный статус маунта ни одним API, скрытие не включится (безопасная обработка неизвестного значения). Из-за отсутствия рекомендации основной фрейм уже может быть скрыт, поэтому предусмотрена команда `/lazypix settings`. При нахождении в бою окно настроек и изменение размеров не открываются, по аналогии с прежним поведением. Lua и WoW Forever 1.60.1 не тестировались в игре на момент записи; требуется проверить видимость после спешивания и режимы полёта/формы.
**Проверки:** сверка исходного GitHub `main`, проверка внедрения одного окна и ссылок между Lua-модулями. Проверка синтаксиса внешним интерпретатором и игра: **НЕ ПРОВЕРЕНО**. Windows Actions компилирует Windows-компонент, **не подтверждает работу Lua**.
**План ручного теста:** /reload → Shift+ПКМ по видимому основному фрейму (или `/lazypix settings` при скрытом) → проверить все шесть размеров/порогов, закрытие/открытие и сохранение после /reload → проверить галочку на маунте, спешивание, полёт/такси и случай снятой галочки → проверить Shift+ЛКМ, preview, обычные клики по светофору, индикацию хилпота и рекомендации, GCD/затемнение.
**GitHub:** ветка `main`; ссылка на коммит следует из фактической Git-истории этой работы. Сборка Windows EXE не требуется для распространения Lua, однако workflow в main может запуститься автоматически.
**Откат:** к родительскому `main` коммиту до LP-0010, без удаления SavedVariables.
**Обратная связь:** ожидается.
**Следующая задача:** устранить ошибки по пользовательскому тесту WoW Forever и при необходимости уточнить, какие именно индикаторы скрывать на маунте.


**Дополнение LP-0010 — 2026-12-04, проверка GitHub после публикации:** основной коммит [75d2f6157ea99e7140d464adaf63148d57f7f0aa](https://github.com/Vi22Rus/LazyPix/commit/75d2f6157ea99e7140d464adaf63148d57f7f0aa) опубликован в `main`. Проверены опубликованные `LazyPix_Addon/Setup.lua`, `LazyPix_Addon/HealthWidget.lua`, `LazyPix_Addon/LazyPix_Addon.toc`: присутствуют объединённая панель `LazyPixUnifiedSettings`, сохранение `hideOnMount`, общий API `AddSettingsControls`, версия 0.8.31; старый самостоятельный `LazyPixHealthSettings` отсутствует. Windows GitHub Actions [#47324838983](https://github.com/Vi22Rus/LazyPix/actions/runs/47324838983) завершился **success** для этого коммита, шаги `dotnet publish` и `upload-artifact` успешны; артефакт `LazyPix-Windows-DEV` ID `15837272765`. **Не является проверкой Lua!** Компиляция Lua и запуск в WoW Forever, монтирование/спешивание/такси и визуальное поведение новых ползунков **НЕ ПРОВЕРЕНЫ**. Пользовательский тест ожидается; версия остаётся `0.8.31 TEST`.


---

## LP-0051 — 2026-12-04 — Полное объединение экспериментальной ветки с main и едиными настройками

**Компоненты:** Lua аддон + Windows (сохранены ранее сделанные Windows изменения); версия аддона 0.8.49-dev (experimental) + 0.8.31 TEST (настройки main) → **0.8.50-dev**. Windows 1.0.0 DEV (номер не менялся). **Статус:** DEV, не пользовательский релиз.
**Запрос:** полностью перенести experimental/addon-auto-connect в main, сохранив последние настройки аддона из main (единая панель, hideOnMount) и изменения Windows main; после проверки удалить экспериментальную ветку.
**Диагностика:** с общего предка 96f94e25 experimental имела 109 собственных коммитов и 7 main-only коммитов. Старый Setup.lua в main использовал собственные 1,5-секундные GCD-затемнение и красную рамку; experimental в LP-0020 отключила искусственное затемнение и передаёт визуальную яркость/серый cooldown от опубликованного источника. Main LP-0010, напротив, имела последнее единое окно настроек и скрытие рекомендации на маунте, но не экспериментальные AutoConnect/ProtocolDiscovery/VisualCueBridge/SealQueueBridge/KeybindDisplay.
**Решение / файлы:** использовано полное дерево experimental, дополненное main-only Core/Models.cs, EditorDialogs.cs, Localization/en-US.json, Localization/ru-RU.json, MainWindow.xaml, MainWindow.xaml.cs, LazyPix.csproj и всеми их сохранёнными функциями. Три конфликтных файла аддона объединены по назначению: `LazyPix_Addon/Setup.lua` сохраняет весь Auto Connect, прямую передачу `dimmed/cooldown/publishedKey` и отсутствие самодельного GCD, а из main перенесены `LazyPixUnifiedSettings`, `hideOnMount`, `RefreshMountVisibility`, Shift+ПКМ, /lazypix settings; `HealthWidget.lua` сохраняет исправления LP-0048/49 (движение светофора Shift+ЛКМ, сообщения и защита secure item button), передавая 4 ползунка в общее окно без отдельного `LazyPixHealthSettings`; TOC версия 0.8.50-dev с полным набором модулей P01–P08.
**Проверка / автоматизация:** workflow `.github/workflows/lazypix-addon-autoconnect-dev.yml` переведён на `main`, проверяет Lua 5.1 синтаксис модулей, протокольные и UI mock-тесты; обновлён `traffic_drag_settings_test.lua` под единое окно и добавлен `mount_settings_test.lua` для маунта/полёта/спешивания/секретных API. Реальные результаты CI добавить после запуска. **Реальный WoW Forever:** НЕ ПРОВЕРЕНО; состояние RGB в Windows после изменения яркости требует игрового теста.
**Сохранения:** `SonahRotationSetupDB` сохраняется, прежние размеры/позиции/HP/цвет светофора остаются; `hideOnMount` по умолчанию false. GUI-кнопки, настройки Windows и профили не менялись при самом объединении.
**Ветки и откат:** коммит с двумя родителями (main и experimental) в `main`; история обеих веток сохранена. Исходная точка отката `main` до объединения: `4c39caa1f8091031695c40b06bf34c3742fa8cbb`; экспериментальная основа: `0b3da0bcdfaad9b63e58cf6b9a4e32e9dbf5f170`. Не удалять экспериментальную ветку до проверки CI и убедительного подтверждения объединения. Если подключённый GitHub инструмент не поддерживает удаление refs, отдельно отметить ограничение и не заявлять удаление.
**Тест пользователя:** ожидается; проверить отсутствие ложной красной змейки и принудительного GCD-затемнения с Sonah, корректное наследование источника, единые настройки, маунт, светофор, ключи и Windows RGB.
**Следующая задача:** устранить результаты Lua CI и игрового тестирования; затем убрать лишнюю экспериментальную ветку, оставив доступный откат по SHA.


**Дополнение LP-0051 — результат GitHub после merge:** основной двухродительский коммит [90c74dbe54c7d6283f006c351299200e118b1dca](https://github.com/Vi22Rus/LazyPix/commit/90c74dbe54c7d6283f006c351299200e118b1dca) (родители `4c39caa1f8091031695c40b06bf34c3742fa8cbb` и `0b3da0bcdfaad9b63e58cf6b9a4e32e9dbf5f170`). Сравнение experimental → main: **ahead 8 / behind 0** (экспериментальная история сохранена в main). GitHub Actions для этого же SHA: [Lua #47329494141](https://github.com/Vi22Rus/LazyPix/actions/runs/47329494141) — **success**, `luac5.1 -p` и все 8 mock-тестов (включая обновлённый `traffic_drag_settings_test.lua` и новый `mount_settings_test.lua`) успешно завершены; [Windows #47329494276](https://github.com/Vi22Rus/LazyPix/actions/runs/47329494276) — **success**, `dotnet publish` и `upload-artifact` успешно завершены; артефакт `LazyPix-Windows-DEV` ID `15839630784` (≈75.4 MB). **Не проверено:** реальные Lua UI и поведение Sonah в WoW Forever, маунт/спешивание/полёт и Windows RGB после изменения оттенков. Статус **0.8.50-dev**.
**Удаление ветки:** GitHub-коннектор предоставляет `update_ref`, но не действие `delete_ref` / `delete_branch`. Ветка `experimental/addon-auto-connect` **пока существует**; её удаление необходимо выполнить вручную через GitHub Branches после сверки результата, либо другим инструментом с разрешением на удаление refs. Не заявлять, что удалена. До удаления коммиты доступны по сохранённому SHA, откат к прежнему main возможен.
