@echo off
chcp 65001 >nul
:start
:: Проверяем существование config.ini и создаём, если его нет
if not exist "%appdata%\SessionTracker\config.ini" (
    echo Создаю файл config.ini с настройками по умолчанию...
    (
        echo [Settings]
        echo UpdateInterval=1
        echo LogPath=%APPDATA%\SessionTracker\Log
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
    echo ---Нажмите любую клавишу для перезапуска---
    pause >nul
    goto start
)
if not exist "%USERPROFILE%\Desktop\Изменить конфигурацию.bat" (
    echo Создаю программу для изменения конфигурации...
echo @echo off > "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo chcp 65001 >nul >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"

echo :: Проверяем наличие config.ini и создаём, если его нет >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo if not exist "config.ini" ( >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Создаю файл config.ini с настройками по умолчанию... >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo ( >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo [Settings] >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo UpdateInterval=1 >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo LogPath=%APPDATA%\SessionTracker >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo LogFirst=log_first.txt >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo LogLast=log_last.txt >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo LogPrevOpen=log_prev_open.txt >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo LogOpen=log_open.txt >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo TimeFormat=1 >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo TargetDuration=0 >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo EnableLogLogging=1 >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo EnableTracking=1 >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo ) > "%appdata%\SessionTracker\config.ini" >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Файл config.ini успешно создан в текущей папке. >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo ) >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"

echo :main_menu >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo cls >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo =============================================== >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo МЕНЮ ИЗМЕНЕНИЯ КОНФИГУРАЦИИ СКРИПТА >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo =============================================== >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo. >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"

echo :: Просто читаем все настройки подряд (порядок важен!) >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo for /f "tokens=1,2 delims==" %%A in ('findstr /b "UpdateInterval" config.ini') do set update_=%%B >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo for /f "tokens=1,2 delims==" %%A in ('findstr /b "TimeFormat" config.ini') do set time_=%%B >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo for /f "tokens=1,2 delims==" %%A in ('findstr /b "EnableLogLogging" config.ini') do set log_=%%B >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo for /f "tokens=1,2 delims==" %%A in ('findstr /b "EnableTracking" config.ini') do set enable_=%%B >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo for /f "tokens=1,2 delims==" %%A in ('findstr /b "LogPath" config.ini') do set path_=%%B >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Текущие настройки: >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Интервал обновления: %update_% секунд >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Формат времени: %time_% (0=00:00:00, 1=00 Часов 00 Минут 00 Секунд) >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Логирование: %log_% (0=нет, 1=да) >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Общее логирование: %enable_% (0=нет, 1=да) >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo. >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Выберите действие: >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo 1 - Изменить интервал обновления >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo 2 - Изменить формат времени >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo 3 - Включить/выключить логирование >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo 4 - Включить/выключить общее логирование >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo 5 - Показать ВЕСЬ лог >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo. >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo set /p choice="Введите номер действия (1-5): " >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"

echo if "%choice%"=="1" goto change_update >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo if "%choice%"=="2" goto change_time >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo if "%choice%"=="3" goto change_log >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo if "%choice%"=="4" goto change_tracking >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo if "%choice%"=="5" goto save_and_exit >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"

echo echo Неверный выбор! Нажмите любую клавишу для продолжения... >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo pause >nul >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo goto main_menu >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"

echo :: Функции изменения параметров >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo :change_update >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo cls >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Изменение интервала обновления (в секундах) >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Текущее значение: %update_% >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo set /p new_value="Введите новое значение: " >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"

echo :: Проверка на пустой ввод >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo if not defined new_value ( >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Ввод не может быть пустым! >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo pause >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo goto change_update >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo ) >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"

echo :: Числовая проверка: должно быть больше 0 >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo if %new_value% leq 0 ( >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Допустимы только числа больше 0! >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo pause >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo goto change_update >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo ) >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"

echo :: Заменяем строку в файле напрямую >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo powershell -Command "(Get-Content config.ini) -replace 'UpdateInterval=.*', 'UpdateInterval=%new_value%' | Set-Content config.ini" >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo if %errorlevel% neq 0 ( >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Ошибка при сохранении! Проверьте права доступа и наличие PowerShell. >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo pause >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo goto change_update >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo ) >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo set update_=%new_value% >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Значение обновлено! >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo pause >> "%USERPROFILE%\Desktop
echo goto main_menu >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"

echo :change_time >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo cls >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Изменение формата времени >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo 0 = 00:00:00 >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo 1 = 00 Часов 00 Минут 00 Секунд >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Текущее значение: %time_% >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo set /p new_value="Введите новое значение (0 или 1): " >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo if "%new_value%" neq "0" if "%new_value%" neq "1" ( >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Допустимы только 0 или 1! >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo pause >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo goto change_time >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo ) >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"

echo powershell -Command "(Get-Content config.ini) -replace 'TimeFormat=.*', 'TimeFormat=%new_value%' | Set-Content config.ini" >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo if %errorlevel% neq 0 ( >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Ошибка при сохранении! Проверьте права доступа и наличие PowerShell. >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo pause >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo goto change_time >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo ) >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo set time_=%new_value% >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Значение обновлено! >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo pause >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo goto main_menu >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"

echo :change_log >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo cls >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Включение/выключение логирования >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo 0 - нет >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo 1 - да >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Текущее значение: %log_% >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo set /p new_value="Введите новое значение (0 или 1): " >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo if "%new_value%" neq "0" if "%new_value%" neq "1" ( >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Допустимы только 0 или 1! >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo pause >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo goto change_log >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo ) >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"


echo powershell -Command "(Get-Content config.ini) -replace 'EnableLogLogging=.*', 'EnableLogLogging=%new_value%' | Set-Content config.ini" >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo if %errorlevel% neq 0 ( >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Ошибка при сохранении! Проверьте права доступа и наличие PowerShell. >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo pause >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo goto change_log >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo ) >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo set log_=%new_value% >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Значение обновлено! >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo pause >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo goto main_menu >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"


echo :change_tracking >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo cls >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Включение/выключение общего логирования >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo 0 - нет >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo 1 - да >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Текущее значение: %enable_% >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo set /p new_value="Введите новое значение (0 или 1): " >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo if "%new_value%" neq "0" if "%new_value%" neq "1" ( >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Допустимы только 0 или 1! >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo pause >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo goto change_tracking >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo ) >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"

echo powershell -Command "(Get-Content config.ini) -replace 'EnableTracking=.*', 'EnableTracking=%new_value%' | Set-Content config.ini" >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo if %errorlevel% neq 0 ( >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Ошибка при сохранении! Проверьте права доступа и наличие PowerShell. >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo pause >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo goto change_tracking >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo ) >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo set enable_=%new_value% >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo echo Значение обновлено! >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo pause >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo goto main_menu >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"

echo :save_and_exit >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo type %path_%\Log\session_history.log >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo pause >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"
echo goto main_menu >> "%USERPROFILE%\Desktop\Изменить конфигурацию.bat"

)
pause
:: Читаем настройки из config.ini
call :read_config UpdateInterval update_interval
call :read_config LogPath log_path_raw
call :read_config LogFirst log_first_name
call :read_config LogLast log_last_name
call :read_config LogPrevOpen log_prev_open_name
call :read_config LogOpen log_open_name
call :read_config TimeFormat time_format
call :read_config TargetDuration target_duration
call :read_config EnableLogLogging log_logging
call :read_config EnableTracking enable_tracking

:: Раскрываем переменные окружения в пути
call set "log_path=%log_path_raw%"

:: Устанавливаем значения по умолчанию, если не найдены в конфиге
if not defined update_interval set "update_interval=1"
if not defined log_path set "log_path=%appdata%\SessionTracker"
if not defined log_first_name set "log_first_name=log_first.txt"
if not defined log_last_name set "log_last_name=log_last.txt"
if not defined log_prev_open_name set "log_prev_open_name=log_prev_open.txt"
if not defined log_open_name set "log_open_name=log_open.txt"
if not defined time_format set "time_format=1"
if not defined target_duration set "target_duration=0"
if not defined log_logging set "log_logging=0"
if not defined enable_tracking set "enable_tracking=1"

:: Проверяем, включено ли отслеживание
if "%enable_tracking%"=="0" (
goto megaloop
)

:: Создаём папку для логов, если её нет
if not exist "%log_path%" mkdir "%log_path%" 2>nul
if errorlevel 1 (
    echo ОШИБКА: Не удалось создать папку для логов: %log_path%
    echo Проверьте права доступа или измените LogPath в config.ini.
    pause
    exit /b
)

:: Используем путь и имена файлов из конфига для лог‑файлов
set "log_first=%log_path%\%log_first_name%"
set "log_last=%log_path%\%log_last_name%"
set "log_prev_open=%log_path%\%log_prev_open_name%"
set "log_open=%log_path%\%log_open_name%"

:: Задаём путь для LOG‑лога, если включено логирование
if "%log_logging%"=="1" (
    set "log_file=%log_path_raw%\session_history.log"
)

:: Функция для получения времени без миллисекунд
call :get_clean_time

:: Инициализация: создаём файлы, если их нет
if not exist "%log_first%" (
    echo %date% %current_time% >"%log_first%"
    echo %date% %current_time% >"%log_prev_open%"
    echo 00:00:00 >"%log_path%\log_duration.txt"
    :: Создаём LOG‑файл с заголовком, если включено логирование
    if "%log_logging%"=="1" (
        echo "Дата запуска","Начало сеанса","Длительность предыдущего","Текущая длительность">"%log_file%"
    )
)
if not exist "%log_last%" (
    echo %date% %current_time% >"%log_last%"
)

:: Обновляем файл открытия
echo %date% %current_time% >"%log_open%"


:: Считываем данные
set /p vik=<"%log_first%" 2>nul
set /p vir=<"%log_last%" 2>nul
set /p prev_open=<"%log_prev_open%" 2>nul
set /p duration_prev=<"%log_path%\log_duration.txt%" 2>nul
set /p open=<"%log_open%" 2>nul

:: Если какие‑то данные не прочитались, устанавливаем значения по умолчанию
if "%vik%"=="" set "vik=N/A"
if "%vir%"=="" set "vir=N/A"
if "%prev_open%"=="" set "prev_open=N/A"
if "%open%"=="" set "open=N/A"


:: Обновляем файл предыдущего открытия
echo %date% %current_time% >"%log_prev_open%"

:: Рассчитываем время работы в предыдущий раз
call :calculate_duration

:: Фиксируем время начала текущего сеанса
set "session_start_date=%date%"
set "session_start_time=%current_time%"

:: Инициализируем current_duration перед первым использованием
set "current_duration=00 часов 00 минут 00 секунд"

:loop
cls
echo =====================================================
echo   ПЕРВОЕ ОТКРЫТИЕ: %vik%
echo ------------------------------------------------------
echo   ПРЕДЫДУЩЕЕ ОТКРЫТИЕ: %prev_open%
echo   ПОСЛЕДНЕЕ ЗАКРЫТИЕ: %vir%
echo   ВРЕМЯ РАБОТЫ В ПРОШЛЫЙ РАЗ: %duration_display%
echo ------------------------------------------------------
echo   ТЕКУЩЕЕ ОТКРЫТИЕ: %open%
echo   ПРОШЛО С МОМЕНТА ОТКРЫТИЯ: %current_duration%
echo ------------------------------------------------------
echo   ТЕКУЩЕЕ ВРЕМЯ: %date% %current_time%
echo =====================================================

:: Обновляем log_last текущей датой и временем (без миллисекунд)
echo %date% %current_time% >"%log_last%"

:: Логируем в LOG, если включено
if "%log_logging%"=="1" (
    call :write_to_log
)

timeout /t %update_interval% /nobreak >nul
cls

:: Получаем новое чистое время для следующей итерации
call :get_clean_time
call :calculate_current_duration
goto loop

:: Функция чтения значения из config.ini
:read_config
set "TARGET_SECTION=Settings"
set "TARGET_KEY=%~1"
set "inSection=0"

setlocal enabledelayedexpansion
for /f "usebackq delims=" %%L in ("%appdata%\SessionTracker\config.ini") do (
    set "line=%%L"
    rem Проверяем, является ли строка заголовком секции
    if "!line:~0,1!"=="[" if "!line:~-1!"=="]" (
        rem Извлекаем имя секции
        for /f "delims=[]" %%S in ("!line!") do (
            if /i "%%S"=="%TARGET_SECTION%" (
                set "inSection=1"
            ) else (
                set "inSection=0"
            )
        )
    )
    rem Если мы в нужной секции, ищем ключ
    if !inSection! equ 1 (
        for /f "tokens=1,* delims==" %%A in ("!line!") do (
            if /i "%%A"=="%TARGET_KEY%" (
                endlocal
                set "%~2=%%B"
                exit /b
            )
        )
    )
)
endlocal
set "%~2="
exit /b

:: Функция для получения времени без миллисекунд
:get_clean_time
for /f "delims=," %%a in ("%time%") do set current_time=%%a
exit /b

:: Функция расчёта длительности работы в предыдущий раз
:calculate_duration
:: Если это первый запуск, показываем 0
if "%vir%"=="N/A" (
    set "duration_display=00 часов 00 минут 00 секунд"
    exit /b
)

:: Извлекаем дату и время из prev_open (предыдущее открытие)
for /f "tokens=1-3 delims= " %%a in ("%prev_open%") do (
    set "open_date=%%a"
    set "open_time_str=%%b"
)

:: Извлекаем дату и время из vir (последнее закрытие)
for /f "tokens=1-3 delims= " %%a in ("%vir%") do (
    set "close_date=%%a"
    set "close_time_str=%%b"
)

:: Преобразуем время в секунды для расчёта
call :time_to_seconds "%open_time_str%" open_seconds
call :time_to_seconds "%close_time_str%" close_seconds

:: Рассчитываем разницу в секундах
set /a diff_seconds=close_seconds - open_seconds

:: Обрабатываем случай, когда закрытие было на следующий день
if %diff_seconds% lss 0 (
    :: Проверяем, что даты отличаются на 1 день
    if not "%open_date%"=="%close_date%" (
        set /a diff_seconds=diff_seconds + 86400
    ) else (
        :: Если даты одинаковые, но время закрытия раньше — используем длительность предыдущего сеанса
        if not "%duration_prev%"=="" (
            set "duration_display=%duration_prev%"
        ) else (
            :: Если нет предыдущего значения, показываем 0
            set "duration_display=00 часов 00 минут 00 секунд"
        )
        exit /b
    )
)

:: Конвертируем секунды в часы, минуты, секунды
set /a hours=diff_seconds / 3600
set /a minutes=(diff_seconds %% 3600) / 60
set /a seconds=diff_seconds %% 60

:: Форматируем с ведущими нулями
call :format_with_leading_zeros %hours% hours
call :format_with_leading_zeros %minutes% minutes
call :format_with_leading_zeros %seconds% seconds

:: Применяем формат времени из конфига
if "%time_format%"=="0" (
    set "duration_display=%hours%:%minutes%:%seconds%"
) else (
    set "duration_display=%hours% часов %minutes% минут %seconds% секунд"
)

:: Сохраняем длительность для следующего запуска
echo %hours%:%minutes%:%seconds% >"%log_path%\log_duration.txt"
exit /b

:: Функция расчёта длительности текущего сеанса
:calculate_current_duration
call :time_to_seconds "%session_start_time%" start_seconds
call :time_to_seconds "%current_time%" current_seconds
:: Рассчитываем разницу
set /a current_diff=current_seconds - start_seconds
:: Обрабатываем переход через полночь
if %current_diff% lss 0 (
    set /a current_diff=current_diff + 86400
)
:: Конвертируем в часы/минуты/секунды
set /a curr_hours=current_diff / 3600
set /a curr_minutes=(current_diff %% 3600) / 60
set /a curr_seconds=current_diff %% 60
:: Форматируем с ведущими нулями
call :format_with_leading_zeros %curr_hours% curr_hours
call :format_with_leading_zeros %curr_minutes% curr_minutes
call :format_with_leading_zeros %curr_seconds% curr_seconds
:: Применяем формат времени из конфига
if "%time_format%"=="0" (
    set "current_duration=%curr_hours%:%curr_minutes%:%curr_seconds%"
) else (
    set "current_duration=%curr_hours% часов %curr_minutes% минут %curr_seconds% секунд"
)
exit /b

:: Функция преобразования времени в секунды (удаляет ведущие нули)
:time_to_seconds
:: Входные параметры: время в формате ЧЧ:ММ:СС, имя переменной для результата
set "input_time=%~1"

:: Извлекаем часы, минуты, секунды (с обработкой одного символа)
for /f "tokens=1,2,3 delims=:" %%a in ("%input_time%") do (
    set "hh=%%a"
    set "mm=%%b"
    set "ss=%%c"
)

:: Убираем ведущие нули, если они есть
if "%hh:~0,1%"=="0" set "hh=%hh:~1%"
if "%mm:~0,1%"=="0" set "mm=%mm:~1%"
if "%ss:~0,1%"=="0" set "ss=%ss:~1%"

:: Если переменные пустые, устанавливаем 0
if "%hh%"=="" set "hh=0"
if "%mm%"=="" set "mm=0"
if "%ss%"=="" set "ss=0"

:: Вычисляем общее количество секунд
set /a total_seconds=%hh% * 3600 + %mm% * 60 + %ss%
set "%2=%total_seconds%"
exit /b

:: Функция форматирования с ведущими нулями
:format_with_leading_zeros
:: Входные параметры: число, имя переменной для результата
if %1 lss 10 (
    if %1 lss 1 (
        set "%2=00"
    ) else (
        set "%2=0%1"
    )
) else (
    set "%2=%1"
)
exit /b

:: Функция записи в LOG‑файл
:write_to_log
:: Проверяем существование файла
if not exist "%log_file%" (
    echo "Дата запуска","Начало сеанса","Длительность предыдущего","Текущая длительность">"%log_file%"
)
:: Форматируем текущую дату и время для LOG
set "log_date=%date%"
set "log_time=%current_time%"
:: Записываем строку в LOG
>>"%log_file%" echo "%log_date%","%session_start_date% %session_start_time%","%duration_display%","%current_duration%"
exit /b

:megaloop
call :get_clean_time
echo Сейчас %date% %current_time%
timeout /t 1 /nobreak >nul
cls
goto megaloop
