Выполнение ДЗ оп занятию 8 Загрузка системы

Описание ДЗ

1. Включить отображение меню Grub.
2. Попасть в систему без пароля несколькими способами.
3. Установить систему с LVM, после чего переименовать VG.

ДЗ будет выполнятся на ВМ с Ubuntu 24.04 

1. Была обновлена конфигурация загрузчика
   
nano /etc/default/grub

#GRUB_TIMEOUT_STYLE=hidden

GRUB_TIMEOUT=10


2. Выполнена перезагрузка, получен доступ в меню загрузчика
<img width="1016" height="798" alt="image" src="https://github.com/user-attachments/assets/b9cf042b-2090-425c-ac45-46d69c6030ba" />

1) Выполняем получение доступа по варианту 1: Жмем E в меню выбрав единственное ядро и в конце строки  начинающейся с linux, добавляем init=/bin/bash, после нажатия ctrl+x получаем доступ к командной строке

<img width="1013" height="516" alt="image" src="https://github.com/user-attachments/assets/3c26b0a1-b4bc-40d9-a674-7e445a26d82c" />

2) После монтирования root в режиме RW создан и записан файл /etc/test

<img width="1034" height="873" alt="image" src="https://github.com/user-attachments/assets/f7ead77d-50f3-40f9-a194-15938fd83e4c" />

3) Выполняем получение доступа по варианту 2:

4) В меню загрузчика GRUB выбираем Advanced options, затем ядро в режиме recovery mode

<img width="1014" height="248" alt="image" src="https://github.com/user-attachments/assets/1bfbeb7f-ddcc-4568-84cc-27f243f86b0d" />

<img width="1019" height="223" alt="image" src="https://github.com/user-attachments/assets/bd735b80-0b58-46c5-a888-0549e2b505dd" />

5) Включаем сеть и потом загружаемся в режиме root

<img width="797" height="613" alt="image" src="https://github.com/user-attachments/assets/4f99e8de-6911-4cc5-a3e6-05949a940338" />

<img width="803" height="618" alt="image" src="https://github.com/user-attachments/assets/9cd53798-5eb9-42fd-b83d-649a4d77d55a" />

6) Для проверки создаем файл /etc/test2, записываем туда текст и читаем его

<img width="420" height="880" alt="image" src="https://github.com/user-attachments/assets/2679052a-96ca-4856-a573-b3d4ed8b2047" />

I. Выполняем переименовывание VG по задаче 3

II. Запрашиваем текущее имя VG

<img width="395" height="61" alt="image" src="https://github.com/user-attachments/assets/30efa399-d113-42e1-b887-2800f57c0501" />

III. Применяем новое имя VG 

<img width="526" height="46" alt="image" src="https://github.com/user-attachments/assets/7a9ce99c-307f-4523-ba11-ebcf724e8483" />

IV. Обновляем имя VG в конфигурации загрузчика GRUB

<img width="924" height="26" alt="image" src="https://github.com/user-attachments/assets/5330626c-402f-480c-aaa4-127ebfc012fe" />

<img width="658" height="47" alt="image" src="https://github.com/user-attachments/assets/acd3b181-b6dc-43f1-a347-6bf4f347348b" />

<img width="645" height="60" alt="image" src="https://github.com/user-attachments/assets/79cce275-ea17-45e9-832a-888aebac715a" />

V. Проверяем новое имя VG после перезагрузки:

<img width="399" height="55" alt="image" src="https://github.com/user-attachments/assets/4a6532ed-f438-4bc2-891a-e47941dff7a1" />

