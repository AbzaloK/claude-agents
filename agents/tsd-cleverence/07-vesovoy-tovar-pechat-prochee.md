# 07. Весовой товар, печать, Frontol, «Склад 15», прочее

## Весовой товар (https://www.cleverence.ru/kb/rtl15/working-with-weighed-goods-retail-15/)
- Весовой ШК EAN-13 по шаблону: `{Префикс:2}{КодТовара:5}{Вес:5}{Контрольная:1}`, префикс обычно 22/23 (должен совпадать с весами в магазине). EAN-128 разбирается по идентификаторам применения: (01) GTIN, (310X) вес кг, (392X) цена, (30) кол-во, (10) партия, (11)/(15)/(17) даты, (21) серийный номер.
- Шаблон в Mobile SMARTS: `число{ProductId:число}{Quantity:число}{checksum:1}` или `число{Barcode:число}{Quantity:число}{OneC:1}`; пример `22{Barcode:5}{Quantity:3.2}{checksum:1}` → `2212347001562` = код 12347, вес 1,56 кг. Настройка: панель управления Mobile SMARTS → «Структура номенклатуры» → «Шаблоны штрихкодов» (https://www.cleverence.ru/kb/barcode-templates/), или из 1С при выгрузке справочников.
- **Шаблон из 1С (обработка Клеверенс: галка «использовать шаблон», префикс, длина кода, знаков после запятой) работает только в онлайн-режиме; в офлайне шаблон настраивается в Mobile SMARTS.** В номенклатуре — признак «Весовой», затем выгрузить справочник на ТСД.
- Допустимая погрешность веса 5 % по умолчанию; изменить: менеджер баз → «Открыть» → «Редактор параметров» → «Добавить» `GlobalVars.КоэффициентПревышенияВеса` (дробное число).
- На ТСД каждое сканирование весового ШК — отдельная строка с весом.

## Печать ценников и этикеток
- С ТСД: в «Поступлении», «Инвентаризации» и др. операциях, в «Просмотре справочников», в «Переоценке» (ценники). https://www.cleverence.ru/kb/rtl15/printing-labels-and-price-tag-in-retail-15/ , https://www.cleverence.ru/kb/rtl15/printing-labels-and-price-tags-with-mobile-device-retail-15/
- Способы: **Bluetooth** и **Wi-Fi напрямую** с ТСД (RAW-шаблоны на языке принтера, драйвер Windows не нужен) или **через сервер печати Mobile SMARTS** (принтер на ПК по USB/сети, в т.ч. обычный Windows-принтер). https://www.cleverence.ru/kb/choosing-printing-method-mobile-smarts/
- «Серверу не удалось обработать запрос» при печати → не запущен сервер печати; CCT0205 — сервер печати недоступен. Принтер подключён, а не печатает: https://www.cleverence.ru/kb/printer-connected-but-label-not-printing/ ; печатается криво: https://www.cleverence.ru/kb/label-prints-incorrectly/
- Из обработки 1С по шаблонам: окно обмена справочников и печати → таблица → «Предпросмотр и печать» → отметить позиции → печать; «Настройка печати»: тип шаблона (встроенный макет Клеверенс: этикетка номенклатуры/серии/ячейки, ценник номенклатуры; или шаблон из справочника 1С), сопоставление полей (реквизит 1С / глобальный параметр / произвольный код). https://www.cleverence.ru/kb/rtl15/printing-labels-and-price-tags-by-templates-retail-15/
- Шаблоны и редакторы этикеток: https://www.cleverence.ru/kb/label-templates/ , https://www.cleverence.ru/kb/label-editors/ ; мастер добавления принтера: https://www.cleverence.ru/kb/add-printer-wizard/ ; печать чеков: https://www.cleverence.ru/kb/printing-receipts/

## Frontol
- У Клеверенс есть интеграция только с **Frontol Simple / Frontol Trade** — отдельное приложение **Frontol Simple Mobile** (обмен через облако Frontol и модуль Frontol Simple Connect, нужны лицензии Frontol Trade и Simple Connect от партнёров АТОЛ; своя лицензия Frontol Simple Mobile, демо-режим). Операции: приходная накладная, инвентаризация. https://www.cleverence.ru/kb/rtl15/integration-of-retail-15-with-frontol-simple-trade/
- **Frontol 6 (кассы пользователя) с Клеверенс напрямую не связан**: в схеме «1С УТ ↔ Frontol 6» и «1С УТ ↔ Магазин 15» ТСД работает с 1С, а касса — с 1С отдельно. Вопросы касс Frontol 6 и обмена 1С ↔ Frontol — к агенту `1c-ut`.

## «Склад 15» (кратко)
- Раздел https://www.cleverence.ru/kb/wh15/ (в архиве `kb-raw/wh15__*.txt`, ~250 стр. текущей версии + `wh15__1.6__*` для версии 1.6). Установка, подключение к 1С, обработка, торговые объекты (там — «склады»), ошибки ONLEX — аналогичны «Магазину 15».
- Уровни: Минимальный / Базовый / Расширенный / Омни. Поддерживает адресное хранение (ячейки), шаблоны ячеек, палеты/контейнеры.
- Переключение обработки 1С со «Склада 15» на «Магазин 15» — вставить строку подключения нужной базы в настройках подключения обработки.

## Прочее полезное
- HYDB™ (гибридный поиск: сервер / 1С / локальная копия): https://www.cleverence.ru/kb/what-is-hydb/ , https://www.cleverence.ru/kb/hydb-settings/
- Довыгрузка номенклатуры / частичная выгрузка / умная выгрузка: https://www.cleverence.ru/kb/settings-for-additional-unloading/ , https://www.cleverence.ru/kb/configuring-partial-unloading/ , https://www.cleverence.ru/kb/testing-smart-unloading/
- Интеграция без 1С: Excel/CSV (утилита), REST API, коннекторы, MSSQL: https://www.cleverence.ru/kb/integration-via-excel-csv/ , https://www.cleverence.ru/kb/integration-via-rest-api/ , https://www.cleverence.ru/kb/integration-via-connectors/
- Тестирование без ТСД (клиент для ПК): https://www.cleverence.ru/kb/how-to-test-cleverence-without-mobile-devices/
- Удалённое подключение ТП к ТСД (Vysor и др.): https://www.cleverence.ru/kb/remote-connection/ , https://www.cleverence.ru/kb/vysor-for-mobile-device/
- Демо-штрихкоды для проверки: https://www.cleverence.ru/kb/rtl15/demo-barcodes-for-retail-15/
- Сроки годности, серии, серийные номера, неизвестные ШК, просрочка: `kb-raw/rtl15__how-to-enter-the-expiration-date…`, `rtl15__accounting-by-series…`, `rtl15__accounting-by-serial-number…`, `rtl15__how-to-find-expired-goods…`.
- Разработка (конфигуратор, алгоритмы, верстка экранов): `kb-raw/algorithms-and-actions.txt`, `application-layout.txt`, `development-examples.txt`.
