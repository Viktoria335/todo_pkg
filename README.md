# To-Do List Manager (todo_pkg)
Консольная утилита на Python для управления задачами (to-do list), управления приоритетами и сохранения данных в JSON. 
Проект оформлен как устанавливаемый пакет и использует CLI (интерфейс командной строки) на базе библиотеки argparse.

## Requirements:
- Python (версия 3.9 и выше)
- Встроенные библиотеки: argparse, json, re, datetime, functools

## Installation:
Для установки пакета выполните команду в корневой папке проекта:

```bash
pip install .
Usage
Чтобы запустить программу и посмотреть доступные команды, используйте:

bash
./bin/todo_pkg --help
Основные команды программы:

Показать все задачи и отсортировать их:

bash
./bin/todo_pkg sort
Добавить новую задачу:

bash
./bin/todo_pkg add "Купить хлеб" --due 2026-12-10 --priority 3
(Пример добавления срочной задачи: ./bin/todo_pkg add "Позвонить" --due 2026-12-07 --kind urgent)

Отметить задачу выполненной (по индексу):

bash
./bin/todo_pkg complete 0
Удалить задачу (по индексу или описанию):

bash
./bin/todo_pkg remove --index 1
Фильтрация задач по приоритету, дате или регулярному выражению:

bash
./bin/todo_pkg filter --priority 5
Tests
Для запуска интеграционных тестов (проверка всех функций программы) выполните:

bash
bash tests/test_script.sh
Release
Текущая версия: v0.0.2

Author
Думова Виктория
