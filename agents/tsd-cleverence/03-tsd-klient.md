# 03. Клиент на ТСД: установка, подключение, настройки, обновление, логи

## Установка на Android (https://www.cleverence.ru/kb/rtl15/how-to-install-retail-15-on-android/)
Способы: Google Play; .apk со страницы продукта («Загрузить .APK», раздел «Загрузки») через браузер на ТСД; .apk на ПК → USB (режим «Передача файлов») → «Отправить» на устройство; QR-код со страницы продукта; из облака (для облачной базы).
- Разрешить установку из неизвестных источников, выдать приложению **все** запрошенные разрешения.
- Для теста без ТСД — клиент для ПК (менеджер баз → «Открыть клиент для ПК»).
- Смартфон: https://www.cleverence.ru/kb/rtl15/how-to-install-retail-15-on-smartphone-with-android/

## Установка на Windows CE / Mobile (https://www.cleverence.ru/kb/rtl15/how-to-install-retail-15-on-windows/)
- Менеджер баз → база → «Установить на мобильное устройство» → Client Installer. ТСД подключён к ПК (Windows Mobile Device Center / ActiveSync; на Windows 10 бывают проблемы с запуском ЦМУ, на Windows Server ЦМУ ставится через компоненты).
- Если модель не определилась — выбрать её в списке. Обязательно выбрать базу (конфигурацию).
- Большие справочники → **базу** ставить на SD («Другое место хранения», напр. `\SD Card\MS_Documents`), но **саму программу на SD не ставить** (зависания после сна).
- Адрес сервера в WinCE-клиенте: `Program Files/MobileSMARTS/MobileSMARTS.exe.config`, ключ `webService`, напр. `zhttp://192.168.2.2:9500/DataStorage.asmx` (`z` = сжатие). https://www.cleverence.ru/kb/no-wi-fi-connection-between-the-server-and-the-mobile-device/
- Настройки Windows-клиента: https://www.cleverence.ru/kb/settings-for-the-windows-mobile-device-client/ ; особенности: https://www.cleverence.ru/kb/features-of-working-with-windows/

## Подключение ТСД к базе (https://www.cleverence.ru/kb/rtl15/how-to-connect-mobile-device-with-retail-15-to-pc/, https://www.cleverence.ru/kb/connecting-android-mobile-device-to-the-cleverence-database/)
1. **QR-код**: менеджер баз → клик по базе → QR внизу (также QR есть на главной форме обработки 1С) → отсканировать на ТСД.
2. **Выбрать базу на сервере**: ввести IP ПК с сервером (`ipconfig` → IPv4) → «Найти сервер» → выбрать базу (напр. «Магазин 15, Мегамаркет»).
3. **Выбрать базу на ТСД** — из ранее подключённых (не для первого запуска).
- Сменить базу: бургер-меню → «Сменить базу».
- К одной базе можно подключить неограниченное число ТСД (каждому нужна своя лицензия).
- Нет QR в менеджере баз → «Настройки локального сервера» → перезапустить службу.
- ТСД просит логин/пароль → в базе заведены пользователи; узнать у администратора (пользователи и группы: https://www.cleverence.ru/kb/creating-new-users-and-user-groups/).
- По статье Клеверенс для подключения нужен Интернет и на ПК, и на ТСД (для локальной сети достаточно общей сети, но мобильный интернет для локальной базы не подходит).

### Через Интернет (база в другой сети)
Мастер настройки базы → включить «Обмен через Интернет» → войти в ЛК Клеверенс → перезапустить менеджер баз (QR обновится) → на ТСД удалить старую базу и подключиться, выбрав «Интернет» → в почте (из ЛК) письмо от noreply@cleverence.ru → «Открыть доступ» → «Подтвердить регистрацию». Каждому ТСД — лицензия; нужна активная подписка. https://www.cleverence.ru/kb/rtl15/how-to-connect-mobile-device-to-a-database-with-internet-exchange/

## Настройки «Магазина 15» на ТСД (https://www.cleverence.ru/kb/rtl15/settings-on-the-mobile-device-retail-15/)
Главное меню → «Настройки»:
- **Видимость операций** — скрыть лишние операции.
- **Настройки документов** → Общие: «Валюта цен» (по умолчанию «р.» — для РК поменять), «Режим ввода с/н», «Разрешить отмену документа» (появляется «Выход с отменой»), «Выбирать бизнес-процесс».
  - Сбор штрихкодов: «Ввод количества» (ручной/авто), «Неизвестные ШК» (запрос / разрешены с описанием / без описания / запрещены).
  - Поступление (аналогично подбор, инвентаризация, возврат, списание, перемещение): «Неизвестные ШК», «Выбор первого товара», «Запрет ввода количества», «Ввод цены товара», «Ввод номера строки», «Использовать серии», «Использовать серийные номера», «Работа со сроками годности», «Скрыть настройки в документе», «Звук ошибки», «Пересчитывать единицы» (не пересчитывать / в базовую единицу …).
- **Магазин / Торговый объект** — выбор торгового объекта (для централизованных баз, см. 04).
- **EAN-128** — распознавание GS1.
- **Восстановить настройки по умолчанию** (только на устройстве).
Старый Win CE-вариант: https://www.cleverence.ru/kb/rtl15/main-settings-on-mobile-device-retail-15-win-ce/

Операции на ТСД (пошагово, по статьям): поступление, простая приёмка, подбор заказа, перемещение, инвентаризация, переоценка, списание, возврат, сбор ШК, просмотр справочников — файлы `kb-raw/rtl15__<операция>-retail-15.txt` (receiving-products, simple-receiving-products, pick-and-ship, move-to, stock-taking, price-changes, write-off, return-products, collect-barcodes, browse-directories). Неизвестные ШК: https://www.cleverence.ru/kb/rtl15/what-to-do-with-unknown-barcodes-retail-15/ ; коллективная работа с документом: https://www.cleverence.ru/kb/rtl15/teamwork-with-document-in-retail-15/

## Обновление клиента
- Android: клиент сам проверяет наличие версии на сайте / «Проверить обновления» в меню / Google Play. https://www.cleverence.ru/kb/update-of-clients-on-mobile-devices/
- Массовое обновление Android-ТСД через папку базы на ПК (`versions.xml` + подпапки версий с `.apk` и `update.xml`, тег `<forced>true</forced>` — принудительно; можно откатить версию): https://www.cleverence.ru/kb/mass-update-of-clients-on-mobile-devices/
- WinCE: при серверной базе клиент предлагает обновиться после обновления платформы; в батч-режиме — вручную поверх старого (данные сохраняются).
- Обновление без подписки → демо-режим. Версии клиента/сервера — см. 01 (совместимость).

## Логи (https://www.cleverence.ru/kb/viewing-logs-on-a-mobile-device/, https://www.cleverence.ru/kb/viewing-logs-on-a-pc/)
- ТСД Android: «Файлы» → `MobileSMARTSv3` → `errors.log`; на Android 11/12+: `Внутренний общий накопитель\Android\data\com.cleverence.android.MobileSMARTS.v3\files`.
- ТСД WinCE: папка программы (`Program Files\MobileSMARTS` и т. п.) → `errors.log`.
- ПК: логи базы — `C:\ProgramData\Cleverence\Databases\<база>\Logs` (3.x: `…\Базы Mobile SMARTS\<база>\Logs`); общие — `C:\ProgramData\Cleverence\Logs`. Смотреть строку `MESSAGE:`.
- Отправить лог в Клеверенс: на ТСД «О приложении» → «Отправить лог-файл ошибок»; или мастер техподдержки из менеджера баз (выдаёт код архива).
- Уровень журналирования сервера: https://www.cleverence.ru/kb/configuring-logging-on-the-server/

## Сканер и производительность
- Сканер «не интегрирован», ШК приходит как ввод с клавиатуры (нужно жать Enter) → интеграция модели не работает: проверить отчёт по интеграции модели (https://www.cleverence.ru/kb/ → отчёты по оборудованию), прошивку, перезагрузить; нет контрольной цифры EAN-13 / доп. части → включить в утилите настройки сканера на ТСД. https://www.cleverence.ru/kb/the-mobile-device-scanner-is-not-working-correctly/ ; https://www.cleverence.ru/kb/how-to-scan-scanner-is-not-integrated/
- Особенности Urovo / Newland / Mertech: `kb-raw/features-of-working-with-*.txt`.
- Зависает/вылетает/медленно: один ТСД или все, одна операция или все, после обновления ли, объём документа/справочников, только онлайн? Не чистить данные приложения без проверки незавершённых документов. Опция «Загружать свежие справочники перед открытием документа» замедляет открытие. https://www.cleverence.ru/kb/mobile-smarts-freezes-crashes-or-runs-slowly/
- Параметры опроса сервера клиентом (по умолчанию 7 с), сжатие, документов за обмен: https://www.cleverence.ru/kb/configuring-client-server-exchange/

## Работа без Wi-Fi: утилита RDP (https://www.cleverence.ru/kb/rdp-sync-utility/)
- Только Android. `C:\Program Files (x86)\Cleverence Soft\Mobile SMARTS\SyncUtil\Cleverence.Synchronizer.exe` → «Файл» → «Параметры обмена»: папка обмена (`C:\Obmen` или `\\SHARE\TSD`, права чтение/запись), при необходимости «Серверная база».
- ТСД по USB в режиме «Передача файлов» → синхронизация автоматически; «Синхронизация завершена» — можно отключать. При первой выгрузке документы/таблицы не уходят, пока на ТСД не залогинен пользователь.
- Ошибки красным — переподключить кабель / переключить режим USB.
- Подключение Android по USB / ADB: https://www.cleverence.ru/kb/how-to-connect-mobile-device-android-to-pc-via-usb/ , https://www.cleverence.ru/kb/android-device-connection-to-pc-via-adb/
