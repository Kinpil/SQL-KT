# КТ по дисциплине "Администрирование баз данных в MS SQL"
**Студент:** Самойловский Андрей
**Сервер:** .\SQLEXPRESS

## КТ 1: Установка СУБД и создание БД
*Произведена установка SQL Server Express и SSMS. Создана база данных AutoSalon, включающая 10 таблиц (49 полей).*
*Написаны 7 аналитических запросов с использованием JOIN, AS, WHERE, GROUP BY, HAVING, ORDER BY.*

<img width="1186" height="729" alt="image" src="https://github.com/user-attachments/assets/014b5e1c-b8d3-4e79-b1ad-9f8dbb9f30ab" />
<img width="333" height="379" alt="image" src="https://github.com/user-attachments/assets/bdb691eb-bc8b-403c-98e9-4fd766e8fc4b" />
<img width="219" height="223" alt="image" src="https://github.com/user-attachments/assets/c911a05d-d0bc-4e59-95d6-abd6601dc546" />
<img width="349" height="651" alt="image" src="https://github.com/user-attachments/assets/7ceaba62-592f-4e9d-b823-bc2ccf5d9b31" />

## КТ 4: Пользователи и права
*Создано 5 пользователей с разным уровнем доступа. Мотивация:*
1. **UserManager:** Только чтение (SELECT) клиентов (менеджеру нужно видеть базу, но не менять её).
2. **UserSeller:** Чтение клиентов и добавление продаж (оформляет сделки, но не может удалять).
3. **UserHR:** Управление сотрудниками (принимает на работу).
4. **UserAuditor:** Чтение всей БД (аудитор проверяет отчеты, но не меняет данные).
5. **UserService:** Чтение авто и создание заказов (мастер сервиса).

<img width="895" height="607" alt="image" src="https://github.com/user-attachments/assets/be6b00b4-baac-4727-b452-59893fe7cef3" />
<img width="225" height="197" alt="image" src="https://github.com/user-attachments/assets/9e61ccb7-ebc5-4167-86a5-fb3ad64850f3" />

## КТ 5: Дамп базы данных
*Создана резервная копия базы данных (Backup_AutoSalon.bak) и успешно развернута в новую базу AutoSalon_Restored3.*

<img width="1043" height="314" alt="image" src="https://github.com/user-attachments/assets/4c1b1317-0a95-4324-8ba0-779470c407e3" />
