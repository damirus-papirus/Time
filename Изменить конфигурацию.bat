@echo off
chcp 65001 >nul

:: Проверяем наличие config.ini и создаём, если его нет
if not exist "config.ini" (
    echo Создаю файл config.ini с настройками по умолчанию...
    (
        echo [Settings]
        echo UpdateInterval=1
        echo LogPath=%APPDATA%\SessionTracker
        echo LogFirst=log_first.txt
        echo LogLast=log_last.txt
        echo LogPrevOpen=log_prev_open.txt
        echo LogOpen=log_open.txt
        echo TimeFormat=1
        echo TargetDuration=0
        echo EnableLogLogging=1
        echo EnableTracking=1
    ) > "%appdata%\SessionTracker\config.ini"
    echo Файл config.ini успешно создан в текущей папке.
)

:main_menu
cls
echo ===============================================
echo       МЕНЮ ИЗМЕНЕНИЯ КОНФИГУРАЦИИ СКРИПТА
echo ===============================================
echo.

:: Просто читаем все настройки подряд (порядок важен!)
for /f "tokens=1,2 delims==" %%A in ('findstr /b "UpdateInterval" config.ini') do set update_=%%B
for /f "tokens=1,2 delims==" %%A in ('findstr /b "TimeFormat" config.ini') do set time_=%%B
for /f "tokens=1,2 delims==" %%A in ('findstr /b "EnableLogLogging" config.ini') do set log_=%%B
for /f "tokens=1,2 delims==" %%A in ('findstr /b "EnableTracking" config.ini') do set enable_=%%B
for /f "tokens=1,2 delims==" %%A in ('findstr /b "LogPath" config.ini') do set path_=%%B
echo Текущие настройки:
echo Интервал обновления: %update_% секунд
echo Формат времени: %time_% (0=00:00:00, 1=00 Часов 00 Минут 00 Секунд)
echo Логирование: %log_% (0=нет, 1=да)
echo Общее логирование: %enable_% (0=нет, 1=да)
echo.
echo Выберите действие:
echo 1 - Изменить интервал обновления
echo 2 - Изменить формат времени
echo 3 - Включить/выключить логирование
echo 4 - Включить/выключить общее логирование
echo 5 - Показать ВЕСЬ лог
echo.
set /p choice="Введите номер действия (1-5): "

if "%choice%"=="1" goto change_update
if "%choice%"=="2" goto change_time
if "%choice%"=="3" goto change_log
if "%choice%"=="4" goto change_tracking
if "%choice%"=="5" goto save_and_exit


echo Неверный выбор! Нажмите любую клавишу для продолжения...
pause >nul
goto main_menu

:: Функции изменения параметров
:change_update
cls
echo Изменение интервала обновления (в секундах)
echo Текущее значение: %update_%
set /p new_value="Введите новое значение: "

:: Проверка на пустой ввод
if not defined new_value (
    echo Ввод не может быть пустым!
    pause
    goto change_update
)

:: Числовая проверка: должно быть больше 0
if %new_value% leq 0 (
    echo Допустимы только числа больше 0!
    pause
    goto change_update
)

:: Заменяем строку в файле напрямую
powershell -Command "(Get-Content config.ini) -replace 'UpdateInterval=.*', 'UpdateInterval=%new_value%' | Set-Content config.ini"
if %errorlevel% neq 0 (
    echo Ошибка при сохранении! Проверьте права доступа и наличие PowerShell.
    pause
    goto change_update
)
set update_=%new_value%
echo Значение обновлено!
pause
goto main_menu

:change_time
cls
echo Изменение формата времени
echo 0 = 00:00:00
echo 1 = 00 Часов 00 Минут 00 Секунд
echo Текущее значение: %time_%
set /p new_value="Введите новое значение (0 или 1): "
if "%new_value%" neq "0" if "%new_value%" neq "1" (
    echo Допустимы только 0 или 1!
    pause
    goto change_time
)

powershell -Command "(Get-Content config.ini) -replace 'TimeFormat=.*', 'TimeFormat=%new_value%' | Set-Content config.ini"
if %errorlevel% neq 0 (
    echo Ошибка при сохранении! Проверьте права доступа и наличие PowerShell.
    pause
    goto change_time
)
set time_=%new_value%
echo Значение обновлено!
pause
goto main_menu

:change_log
cls
echo Включение/выключение логирования
echo 0 - нет
echo 1 - да
echo Текущее значение: %log_%
set /p new_value="Введите новое значение (0 или 1): "
if "%new_value%" neq "0" if "%new_value%" neq "1" (
    echo Допустимы только 0 или 1!
    pause
    goto change_log
)

powershell -Command "(Get-Content config.ini) -replace 'EnableLogLogging=.*', 'EnableLogLogging=%new_value%' | Set-Content config.ini"
if %errorlevel% neq 0 (
    echo Ошибка при сохранении! Проверьте права доступа и наличие PowerShell.
    pause
    goto change_log
)
set log_=%new_value%
echo Значение обновлено!
pause
goto main_menu

:change_tracking
cls
echo Включение/выключение общего логирования
echo 0 - нет
echo 1 - да
echo Текущее значение: %enable_%
set /p new_value="Введите новое значение (0 или 1): "
if "%new_value%" neq "0" if "%new_value%" neq "1" (
    echo Допустимы только 0 или 1!
    pause
    goto change_tracking
)

powershell -Command "(Get-Content config.ini) -replace 'EnableTracking=.*', 'EnableTracking=%new_value%' | Set-Content config.ini"
if %errorlevel% neq 0 (
    echo Ошибка при сохранении! Проверьте права доступа и наличие PowerShell.
    pause
    goto change_tracking
)
set enable_=%new_value%
echo Значение обновлено!
pause
goto main_menu

:save_and_exit
type %path_%\Log\session_history.log
pause
goto main_menu
