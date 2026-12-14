#!/bin/bash
set -e

echo "=== Запуск тестов для todo_pkg ==="

chmod +x bin/todo_pkg

echo "1. Тест: Справка (--help)"
./bin/todo_pkg --help
echo "OK"

echo "2. Тест: Добавление задачи"
./bin/todo_pkg add "Тестовая задача из sh" --due 2026-12-31 --priority 3
echo "OK"

echo "3. Тест: Добавление срочной задачи"
./bin/todo_pkg add "Срочная тестовая задача" --due 2026-12-20 --kind urgent
echo "OK"

echo "4. Тест: Отметка выполненной (индекс 0)"
./bin/todo_pkg complete 0
echo "OK"

echo "5. Тест: Сортировка"
./bin/todo_pkg sort --by priority
echo "OK"

echo "6. Тест: Фильтрация (приоритет 5)"
./bin/todo_pkg filter --priority 5
echo "OK"

echo "7. Тест: Удаление (индекс 0)"
./bin/todo_pkg remove --index 0
echo "OK"

echo "8. Тест: Статистика по приоритетам"
./bin/todo_pkg sort --stats
echo "OK"

echo " ВСЕ ТЕСТЫ ПРОЙДЕНЫ УСПЕШНО "
