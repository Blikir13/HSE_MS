# Результаты выполнения заданий + пояснения

## Задание 1

Результат работы 1.sh:
1.1
Файл: 1.sh

1.2
'k' не существует

1.3
-rw-r--r--@ mac staff 1.sh

## Задание 2

sh 2.sh /Users/mac/Desktop/HSE/MS/practice4/dz4
Сейчас PATH содержит:
/Users/mac/.rvm/gems/ruby-3.0.0/bin:/Users/mac/.rvm/gems/ruby-3.0.0@global/bin:/Users/mac/.rvm/rubies/ruby-3.0.0/bin:/Applications/Docker.app/Contents/Resources/bin:/opt/homebrew/opt/openjdk@11/libexec/openjdk.jdk/Contents/Home/bin:/Users/mac/yandex-cloud/bin:/opt/local/bin:/opt/local/sbin:/opt/homebrew/bin:/opt/homebrew/sbin:/usr/local/bin:/System/Cryptexes/App/usr/bin:/usr/bin:/bin:/usr/sbin:/sbin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/local/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/appleinternal/bin:/opt/X11/bin:/Library/Apple/usr/bin:/usr/local/go/bin:/Library/Frameworks/Mono.framework/Versions/Current/Commands:/Users/mac/.rvm/gems/ruby-3.0.0/bin:/Users/mac/.rvm/gems/ruby-3.0.0@global/bin:/Users/mac/.rvm/rubies/ruby-3.0.0/bin:/Applications/Docker.app/Contents/Resources/bin:/opt/homebrew/opt/openjdk@11/libexec/openjdk.jdk/Contents/Home/bin:/Users/mac/yandex-cloud/bin:/opt/local/bin:/opt/local/sbin:/path/to/mongodb/bin:/Users/mac/.rvm/bin:/Users/mac/.cache/trunk/launcher:/path/to/mongodb/bin

Теперь PATH содержит:
/Users/mac/Desktop/HSE/MS/practice4/dz4:/Users/mac/.rvm/gems/ruby-3.0.0/bin:/Users/mac/.rvm/gems/ruby-3.0.0@global/bin:/Users/mac/.rvm/rubies/ruby-3.0.0/bin:/Applications/Docker.app/Contents/Resources/bin:/opt/homebrew/opt/openjdk@11/libexec/openjdk.jdk/Contents/Home/bin:/Users/mac/yandex-cloud/bin:/opt/local/bin:/opt/local/sbin:/opt/homebrew/bin:/opt/homebrew/sbin:/usr/local/bin:/System/Cryptexes/App/usr/bin:/usr/bin:/bin:/usr/sbin:/sbin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/local/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/bin:/var/run/com.apple.security.cryptexd/codex.system/bootstrap/usr/appleinternal/bin:/opt/X11/bin:/Library/Apple/usr/bin:/usr/local/go/bin:/Library/Frameworks/Mono.framework/Versions/Current/Commands:/Users/mac/.rvm/gems/ruby-3.0.0/bin:/Users/mac/.rvm/gems/ruby-3.0.0@global/bin:/Users/mac/.rvm/rubies/ruby-3.0.0/bin:/Applications/Docker.app/Contents/Resources/bin:/opt/homebrew/opt/openjdk@11/libexec/openjdk.jdk/Contents/Home/bin:/Users/mac/yandex-cloud/bin:/opt/local/bin:/opt/local/sbin:/path/to/mongodb/bin:/Users/mac/.rvm/bin:/Users/mac/.cache/trunk/launcher:/path/to/mongodb/bin

Команда export работает только для текущего окна терминала, а когда закрываешь терминал все сбивается
Поэтому чтобы сохранилось навсегда открываем nano ~/.zshrc
и добавляем тот же путь export PATH="/Users/mac/Desktop/HSE/MS/practice4/dz4:$PATH"

## Задание 3

3.1
Число 5 - положительное

3.2
1
2
3
4
5

## Задание 4

4.1
Hello, World!

4.2
334324 + 4393876 = 4728200

## Задание 5

При запуске скрипта создаются 3 фоновых процесса sleep с временами 30, 60 и 90 секунд

Команда jobs показывает все три задачи с состоянием Running и их номерами [1], [2], [3]

При выполнении fg %1 задача [1] переводится на передний план, терминал блокируется до её завершения

Если прервать sleep комбинацией Ctrl+Z, процесс останавливается и показывает состояние Stopped

Команда bg возобновляет остановленную задачу в фоновом режиме

После bg задача снова показывает состояние Running в выводе jobs

Фоновые задачи продолжают выполняться даже после завершения скрипта

## Задание 6

6.1 (input.txt)
Мох
Стать похожим меньше на цветок
Больше — на мох
Японский сад промок
Воду пьёт зелёный мох
Неприметным ковром стелется в тени цветов
Древней их пестиков, шипов
Мы все исчезнем
Но не мох
6.2 (output.txt)
       8 input.txt

6.3 (error.log)
ls: lalka.txt: No such file or directory

## Задание 7

alias ll='ls -la' - будет работать в одном терминале до закрытия

чтобы работало всегда:
echo "alias ll='ls -la'" >> ~/.zshrc (или вручную записать alias ll='ls -la' в .zshrc)
source ~/.zshrc

## Доп задание 1

bash dz4/dop_1.sh dz4 ~/backup/dz4
Резервное копирование завершено успешно!
Скопировано файлов: 12
Лог сохранен в: /Users/mac/backup/dz4/backup.log

cat ~/backup/dz4/backup.log
Ошибка: Директория dz4 не существует
Sat Oct 25 20:22:53 MSK 2025: Начало резервного копирования из dz4 в /Users/mac/backup/dz4
Sat Oct 25 20:22:53 MSK 2025: Скопирован dz4/1.sh -> /Users/mac/backup/dz4/1_2025-10-25.sh
Sat Oct 25 20:22:53 MSK 2025: Скопирован dz4/2.sh -> /Users/mac/backup/dz4/2_2025-10-25.sh
Sat Oct 25 20:22:53 MSK 2025: Скопирован dz4/3.sh -> /Users/mac/backup/dz4/3_2025-10-25.sh
Sat Oct 25 20:22:53 MSK 2025: Скопирован dz4/4.sh -> /Users/mac/backup/dz4/4_2025-10-25.sh
Sat Oct 25 20:22:53 MSK 2025: Скопирован dz4/5.sh -> /Users/mac/backup/dz4/5_2025-10-25.sh
Sat Oct 25 20:22:53 MSK 2025: Скопирован dz4/6.sh -> /Users/mac/backup/dz4/6_2025-10-25.sh
Sat Oct 25 20:22:53 MSK 2025: Скопирован dz4/7.sh -> /Users/mac/backup/dz4/7_2025-10-25.sh
Sat Oct 25 20:22:53 MSK 2025: Скопирован dz4/dop_1.sh -> /Users/mac/backup/dz4/dop_1_2025-10-25.sh
Sat Oct 25 20:22:53 MSK 2025: Скопирован dz4/error.log -> /Users/mac/backup/dz4/error_2025-10-25.log
Sat Oct 25 20:22:53 MSK 2025: Скопирован dz4/input.txt -> /Users/mac/backup/dz4/input_2025-10-25.txt
Sat Oct 25 20:22:53 MSK 2025: Скопирован dz4/output.txt -> /Users/mac/backup/dz4/output_2025-10-25.txt
Sat Oct 25 20:22:53 MSK 2025: Скопирован dz4/readme.md -> /Users/mac/backup/dz4/readme_2025-10-25.md
Sat Oct 25 20:22:53 MSK 2025: Резервное копирование завершено. Скопировано файлов: 12

## Доп задание 3

chmod +x dop_3.sh

crontab -e

0 2 * * * ~/Desktop/HSE/MS/practice4/dz4/dop_3.sh ~/Desktop/HSE/MS/practice4/dz4/test_dop_3
