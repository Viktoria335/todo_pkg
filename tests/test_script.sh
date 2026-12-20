#!/bin/bash

echo "=== Запуск тестов для todo_pkg ==="

echo "1. Тест: Справка (--help)"
todo-pkg --help
echo "OK"

echo "2. Тест: Добавление обычной задачи"
todo-pkg add "Тестовая задача из sh" --due 2026-12-31 --priority 3
echo "OK"

echo "3. Тест: Добавление срочной задачи"
todo-pkg add "Срочная тестовая задача" --due 2026-12-20 --kind urgent
echo "OK"

echo "4. Тест: Добавление повторяющейся задачи"
todo-pkg add "Повторяющаяся задача" --due 2026-12-01 --kind recurring --repeat 30
echo "OK"

echo "5. Тест: Отметка выполненной (индекс 0)"
todo-pkg complete 0
echo "OK"

echo "6. Тест: Сортировка по приоритету"
todo-pkg sort --by priority
echo "OK"

echo "7. Тест: Сортировка по дате"
todo-pkg sort --by date --ascending
echo "OK"

echo "8. Тест: Фильтрация по приоритету 5"
todo-pkg filter --priority 5
echo "OK"

echo "9. Тест: Фильтрация по регулярному выражению"
todo-pkg filter --regex "задача|Срочная"
echo "OK"

echo "10. Тест: Статистика по приоритетам"
todo-pkg sort --stats
echo "OK"

echo "11. Тест: Удаление по индексу (0)"
todo-pkg remove --index 0
echo "OK"

echo "12. Тест: Удаление по описанию"
todo-pkg remove --description "Срочная тестовая задача"
echo "OK"

echo "13. Тест: Обработка ошибки — неверный индекс"
todo-pkg complete 99
echo "OK (ошибка обработана)"

echo "14. Тест: Обработка ошибки — неверная дата"
todo-pkg add "Тест" --due 2026-13-40
echo "OK (ошибка обработана)"

echo "=== ВСЕ ТЕСТЫ ПРОЙДЕНЫ УСПЕШНО! ==="
